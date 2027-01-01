type
  TFrontendStartupInfo = record
    Size: Cardinal;
    Fields: array[1..16] of Cardinal;
  end;
  TFrontendProcess = record
    ProcessHandle, ThreadHandle: THandle;
    ProcessId, ThreadId: Cardinal;
  end;
  TSetupIoCounters = record
    ReadOperations, WriteOperations, OtherOperations: Int64;
    ReadBytes, WriteBytes, OtherBytes: Int64;
  end;

var
  FrontendConfirmed: Boolean;
  FrontendFlags, FrontendError: String;
  FrontendPipe: THandle;
  FrontendProcess: TFrontendProcess;
  FrontendCompleted, FrontendRestart, WebViewWarning: Boolean;
  FileSizes: TStringList;
  InstallFileName: String;
  InstallFileSize, FileStartBytes, ProgressBytes: Int64;
  TotalProgress, FilePercent: Integer;

function SetupProcess: THandle;
  external 'GetCurrentProcess@kernel32.dll stdcall';
function SetupIoCounters(Process: THandle; var Counters: TSetupIoCounters): Integer;
  external 'GetProcessIoCounters@kernel32.dll stdcall';

function StartInterface(ApplicationName, CommandLine: String; ProcessAttributes, ThreadAttributes: THandle;
  InheritHandles: Integer; Flags: Cardinal; Environment: THandle; WorkingDirectory: String;
  var Startup: TFrontendStartupInfo; var Process: TFrontendProcess): Integer;
  external 'CreateProcessW@kernel32.dll stdcall';
function CurrentInstallerPid: Cardinal;
  external 'GetCurrentProcessId@kernel32.dll stdcall';
function WaitInterface(Handle: THandle; Milliseconds: Cardinal): Cardinal;
  external 'WaitForSingleObject@kernel32.dll stdcall';
function OpenFrontendPipe(Name: String; Access, Share: Cardinal; Security: THandle;
  Creation, Flags: Cardinal; Template: THandle): THandle;
  external 'CreateFileW@kernel32.dll stdcall';
function PipeOwner(Handle: THandle; var ProcessId: Cardinal): Integer;
  external 'GetNamedPipeServerProcessId@kernel32.dll stdcall';
function PeekFrontend(Handle: THandle; Buffer: THandle; Size: Cardinal; ReadCount: THandle;
  var Available: Cardinal; BytesLeft: THandle): Integer;
  external 'PeekNamedPipe@kernel32.dll stdcall';
function ReadFrontend(Handle: THandle; Buffer: String; Size: Cardinal; var Count: Cardinal; Overlapped: THandle): Integer;
  external 'ReadFile@kernel32.dll stdcall';
function WriteFrontend(Handle: THandle; Buffer: String; Size: Cardinal; var Count: Cardinal; Overlapped: THandle): Integer;
  external 'WriteFile@kernel32.dll stdcall';
function CloseFrontendHandle(Handle: THandle): Integer;
  external 'CloseHandle@kernel32.dll stdcall';
function NativeNotice(Parent: HWND; Text, Title: String; Options: Cardinal): Integer;
  external 'MessageBoxW@user32.dll stdcall';

function BootstrapText(const Key: String): String;
var
  Language: Integer;
  Tag: String;
begin
  Language := GetUILanguage;
  case (Language and $3FF) of
    $04:
      if (Language = $0C04) or (Language = $1404) then Tag := 'zhHK'
      else if (Language = $0404) or (Language = $7C04) then Tag := 'zhTW'
      else Tag := 'zhCN';
    $07: Tag := 'deDE';
    $0A:
      if (Language = $040A) or (Language = $0C0A) then Tag := 'esES'
      else Tag := 'esMX';
    $0C: Tag := 'frFR';
    $10: Tag := 'itIT';
    $11: Tag := 'jaJP';
    $12: Tag := 'koKR';
    $16: Tag := 'ptBR';
    $19: Tag := 'ruRU';
    $21: Tag := 'idID';
    $39: Tag := 'hiIN';
  else
    Tag := 'enUS';
  end;
  Result := CustomMessage(Tag + 'Bootstrap' + Key);
end;

function UninstallShortcut(Param: String): String;
begin
  Result := BootstrapText('UninstallShortcut');
end;

function HasSwitch(const Value: String): Boolean;
var
  I: Integer;
begin
  Result := True;
  for I := 1 to ParamCount do
    if CompareText(ParamStr(I), Value) = 0 then Exit;
  Result := False;
end;

function Interactive: Boolean;
begin
  Result := HasSwitch('/OSMIUMUI=1');
end;

function VerySilent: Boolean;
begin
  Result := HasSwitch('/VERYSILENT') and HasSwitch('/SUPPRESSMSGBOXES') and HasSwitch('/NORESTART');
end;

procedure DisconnectFrontend;
begin
  if FileSizes <> nil then
  begin
    FileSizes.Free;
    FileSizes := nil;
  end;
  if FrontendPipe <> 0 then CloseFrontendHandle(FrontendPipe);
  FrontendPipe := 0;
  if FrontendProcess.ProcessHandle <> 0 then CloseFrontendHandle(FrontendProcess.ProcessHandle);
  FrontendProcess.ProcessHandle := 0;
end;

procedure NotifyFrontend(const Value: String);
var
  Count: Cardinal;
begin
  if FrontendPipe = 0 then Exit;
  if WriteFrontend(FrontendPipe, Value, Length(Value) * 2, Count, 0) = 0 then
    DisconnectFrontend
  else
    ProgressBytes := ProgressBytes + Count;
end;

procedure FinishFrontend;
var
  State: String;
begin
  if FrontendPipe = 0 then Exit;
  if not FrontendCompleted then
  begin
    State := 'failed';
    if FrontendError <> '' then State := FrontendError;
  end
  else if FrontendRestart then State := 'restart'
  else if WebViewWarning then State := 'webviewWarning'
  else State := 'done';
  NotifyFrontend(State);
  if FrontendProcess.ProcessHandle <> 0 then
    WaitInterface(FrontendProcess.ProcessHandle, $FFFFFFFF);
  DisconnectFrontend;
end;

function UninstallKey: String;
begin
  Result := 'Software\Microsoft\Windows\CurrentVersion\Uninstall\' + ExpandConstant('{#AppId}') + '_is1';
end;

const
  ProfileSuffix = '\AppData\Local\Programs\{#AppName}';

procedure SelectInstallDirectory;
var
  I: Integer;
  Arg, Previous, LocalDir: String;
begin
  for I := 1 to ParamCount do
  begin
    Arg := Uppercase(ParamStr(I));
    if (Pos('/DIR=', Arg) = 1) or (Pos('/LOADINF=', Arg) = 1) then Exit;
  end;
  LocalDir := ExpandConstant('{param:OSMIUMLOCALAPPDATA|}');
  if LocalDir <> '' then
    WizardForm.DirEdit.Text := AddBackslash(LocalDir) + 'Programs\{#AppName}';
  if not RegQueryStringValue(HKLM64, UninstallKey, 'Inno Setup: App Path', Previous) then Exit;
  Previous := RemoveBackslashUnlessRoot(Previous);
  if (Length(Previous) < 4) or (Copy(Previous, 2, 2) <> ':\') then Exit;
  if Interactive and not HasSwitch('/OSMIUMUPDATE=1') then
  begin
    if (CompareText(Previous, ExpandConstant('{commonpf64}\{#AppName}')) = 0) or
       (CompareText(Previous, ExpandConstant('{commonpf32}\{#AppName}')) = 0) or
       (CompareText(Copy(Previous, Length(Previous) - Length(ProfileSuffix) + 1, Length(ProfileSuffix)), ProfileSuffix) = 0) then Exit;
  end;
  if FileExists(AddBackslash(Previous) + '{#AppExe}') then
    WizardForm.DirEdit.Text := Previous;
end;

procedure RegisterRemoval;
var
  Key, Command: String;
begin
  Key := UninstallKey;
  Command := '"' + ExpandConstant('{uninstallexe}') + '" /VERYSILENT /NORESTART /SUPPRESSMSGBOXES';
  if RegKeyExists(HKLM64, Key) then
  begin
    RegWriteStringValue(HKLM64, Key, 'UninstallString', Command + ' /OSMIUMUI=1');
    RegWriteStringValue(HKLM64, Key, 'QuietUninstallString', Command);
  end;
end;

function EncodeDirectory(const Value: String): String;
var
  I, C: Integer;
begin
  Result := '';
  for I := 1 to Length(Value) do
  begin
    C := Ord(Value[I]);
    Result := Result + Format('%.2x%.2x', [C and 255, C shr 8]);
  end;
end;

function DecodeDirectory(const Encoded: String): String;
var
  I, C: Integer;
begin
  Result := '';
  if (Length(Encoded) < 16) or (Length(Encoded) > 880) or (Length(Encoded) mod 4 <> 0) then Exit;
  for I := 1 to Length(Encoded) do
    if Pos(Encoded[I], '0123456789ABCDEF') = 0 then Exit;
  I := 1;
  while I <= Length(Encoded) do
  begin
    C := StrToInt('$' + Copy(Encoded, I + 2, 2) + Copy(Encoded, I, 2));
    if C < 32 then
    begin
      Result := '';
      Exit;
    end;
    Result := Result + Chr(C);
    I := I + 4;
  end;
  if (Pos(Uppercase(Result[1]), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 0) or
     (Copy(Result, 2, 2) <> ':\') or (Pos(':', Copy(Result, 3, Length(Result))) <> 0) then
    Result := '';
end;

function TaskFlag(const Task: String; DefaultValue: Boolean): String;
begin
  if WizardForm.TasksList.Items.Count > 0 then DefaultValue := WizardIsTaskSelected(Task);
  if DefaultValue then Result := '1' else Result := '0';
end;

function ReadSelection: String;
var
  Available, Count: Cardinal;
begin
  Result := '';
  while True do
  begin
    if PeekFrontend(FrontendPipe, 0, 0, 0, Available, 0) = 0 then Exit;
    if Available > 0 then
    begin
      if (Available > 2048) or (Available mod 2 <> 0) then Exit;
      SetLength(Result, Available div 2);
      if (ReadFrontend(FrontendPipe, Result, Available, Count, 0) = 0) or (Count <> Available) then
        Result := '';
      Exit;
    end;
    Sleep(40);
  end;
end;

function LaunchFrontend(const Dir, Mode, DirName, Flags: String): String;
var
  PipeName, ExeFile, Args: String;
  Info: TFrontendStartupInfo;
  I: Integer;
  Owner: Cardinal;
  Pipe: THandle;
begin
  Result := '';
  PipeName := 'OsmiumSetup-' + Copy(GetSHA256OfString(AnsiString(Dir + IntToStr(CurrentInstallerPid))), 1, 32);
  ExeFile := Dir + '\Osmium.Setup.UI.exe';
  Args := '"' + ExeFile + '" ' + ActiveLanguage + ' {#AppVersion} ' + Flags + ' ' +
    EncodeDirectory(DirName) + ' ' + Mode + ' ' + PipeName + ' ' + IntToStr(CurrentInstallerPid);
  Info.Size := SizeOf(Info);
  if StartInterface(ExeFile, Args, 0, 0, 0, 0, 0, Dir, Info, FrontendProcess) = 0 then Exit;
  CloseFrontendHandle(FrontendProcess.ThreadHandle);
  for I := 1 to 400 do
  begin
    if WaitInterface(FrontendProcess.ProcessHandle, 50) <> $102 then Exit;
    Pipe := OpenFrontendPipe('\\.\pipe\' + PipeName, $C0000000, 0, 0, 3, $00110000, 0);
    if Pipe = THandle(-1) then Continue;
    FrontendPipe := Pipe;
    if (PipeOwner(Pipe, Owner) = 0) or (Owner <> FrontendProcess.ProcessId) then Exit;
    Result := ReadSelection;
    Exit;
  end;
end;

procedure SelectFrontendTask(const Name: String; Index: Integer);
begin
  if FrontendFlags[Index] = '1' then WizardSelectTasks(Name)
  else WizardSelectTasks('!' + Name);
end;

function ConnectLauncher: Boolean;
var
  Id: String;
  I, Parent: Integer;
  Owner: Cardinal;
begin
  Result := False;
  Id := ExpandConstant('{param:OSMIUMCHANNEL|}');
  Parent := StrToIntDef(ExpandConstant('{param:OSMIUMPARENT|}'), 0);
  if (Length(Id) <> 32) or (Parent <= 0) then Exit;
  for I := 1 to Length(Id) do
    if Pos(Id[I], '0123456789abcdef') = 0 then Exit;
  FrontendPipe := OpenFrontendPipe('\\.\pipe\OsmiumProgress-' + Id, $40000000, 0, 0, 3, $00110000, 0);
  if FrontendPipe = THandle(-1) then
  begin
    FrontendPipe := 0;
    Exit;
  end;
  Result := (PipeOwner(FrontendPipe, Owner) <> 0) and (Owner = Cardinal(Parent));
  if not Result then DisconnectFrontend;
end;

function RunFrontend: Boolean;
var
  Dir, Flags, Reply, NewPath: String;
  I: Integer;
begin
  Result := False;
  if not Interactive then
  begin
    Result := True;
    Exit;
  end;
  try
    Reply := ExpandConstant('{param:OSMIUMPLAN|}');
    if Reply <> '' then
    begin
      if not ConnectLauncher then Exit;
    end
    else
    begin
      Dir := ExpandConstant('{tmp}\FluentUI');
      if ExtractTemporaryFiles('{tmp}\FluentUI\*') = 0 then Exit;
      Flags := TaskFlag('desktopicon', True) + TaskFlag('startmenu', True) + TaskFlag('installdrivers', True);
      if RegValueExists(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', '{#AppName}') then
        Flags := Flags + '1'
      else
        Flags := Flags + '0';
      Reply := LaunchFrontend(Dir, 'install', WizardForm.DirEdit.Text, Flags);
    end;
    if Reply = 'cancel' then
    begin
      DisconnectFrontend;
      Exit;
    end;
    if (Copy(Reply, 1, 8) <> 'install:') or (Copy(Reply, 14, 1) <> ':') then
      RaiseException('WinUI did not return an installation plan.');
    Flags := Copy(Reply, 9, 5);
    if Length(Flags) <> 5 then Exit;
    for I := 1 to 5 do
      if Pos(Flags[I], '01') = 0 then Exit;
    NewPath := DecodeDirectory(Copy(Reply, 15, Length(Reply)));
    if NewPath = '' then Exit;
    WizardForm.DirEdit.Text := NewPath;
    FrontendFlags := Flags;
    FrontendConfirmed := True;
    FileSizes := TStringList.Create;
    try
      ExtractTemporaryFile('Osmium.FileSizes');
      FileSizes.LoadFromFile(ExpandConstant('{tmp}\Osmium.FileSizes'));
      FileSizes.Sorted := True;
    except
      Log('Unable to load installation file sizes: ' + GetExceptionMessage);
    end;
    Result := True;
    NotifyFrontend('prepare');
  except
    Log('WinUI initialization failed: ' + GetExceptionMessage);
    NativeNotice(0, BootstrapText('StartFailed'), '{#AppName}', $10);
  end;
  if not Result then DisconnectFrontend;
end;

procedure ApplyFrontendSelection;
begin
  if not FrontendConfirmed then Exit;
  SelectFrontendTask('desktopicon', 1);
  SelectFrontendTask('startmenu', 2);
  SelectFrontendTask('installdrivers', 3);
  SelectFrontendTask('autostart', 4);
end;

procedure ReportInstallFile;
begin
  NotifyFrontend('copy:' + IntToStr(TotalProgress) + ':' + IntToStr(FilePercent) + ':' + InstallFileName);
end;

procedure BeginInstallFile;
var
  Path, Root: String;
  Index: Integer;
  Counters: TSetupIoCounters;
begin
  if (FrontendPipe = 0) or (FileSizes = nil) then Exit;
  Path := ExpandConstant(CurrentFileName);
  InstallFileName := ExtractFileName(Path);
  Root := ExpandConstant('{app}\');
  if CompareText(Copy(Path, 1, Length(Root)), Root) <> 0 then
    Root := ExpandConstant('{commonpf64}\{#ServiceFolder}\');
  Path := Copy(Path, Length(Root) + 1, Length(Path)) + '=';
  FileSizes.Find(Path, Index);
  InstallFileSize := 0;
  if (Index < FileSizes.Count) and (CompareText(Copy(FileSizes[Index], 1, Length(Path)), Path) = 0) then
    InstallFileSize := StrToInt64Def(Copy(FileSizes[Index], Length(Path) + 1, 20), 0);
  FilePercent := 0;
  ReportInstallFile;
  if (InstallFileSize > 65536) and (SetupIoCounters(SetupProcess, Counters) <> 0) then
    FileStartBytes := Counters.WriteBytes - ProgressBytes
  else
    InstallFileSize := 0;
end;

procedure EndInstallFile;
begin
  if (FrontendPipe = 0) or (InstallFileName = '') then Exit;
  FilePercent := 100;
  ReportInstallFile;
  InstallFileName := '';
end;

procedure CurInstallProgressChanged(CurProgress, MaxProgress: Integer);
var
  Counters: TSetupIoCounters;
  Position, Percent: Integer;
  Written: Int64;
begin
  if (FrontendPipe = 0) or (MaxProgress <= 0) or GServiceInstallAttempted then Exit;
  Position := MulDiv(CurProgress, 10000, MaxProgress);
  Percent := FilePercent;
  if (InstallFileName <> '') and (InstallFileSize > 0) and
     (SetupIoCounters(SetupProcess, Counters) <> 0) then
  begin
    Written := Counters.WriteBytes - ProgressBytes - FileStartBytes;
    Written := Written - (Written mod 65536);
    if Written >= InstallFileSize then Percent := 99
    else if Written > 0 then Percent := (Written * 100) div InstallFileSize;
  end;
  if (Position = TotalProgress) and (Percent = FilePercent) then Exit;
  TotalProgress := Position;
  FilePercent := Percent;
  if InstallFileName <> '' then ReportInstallFile;
end;

function RestoreRemovalInterface(const Dir: String): Boolean;
var
  Manifest, Line, Source, Target, Digest: String;
  Lines: TArrayOfString;
  I, Split: Integer;
begin
  Result := False;
  Manifest := ExpandConstant('{app}\Installer\Frontend.index');
  if not FileExists(Manifest) or (CompareText(GetSHA256OfFile(Manifest), '{#FrontendHash}') <> 0) then Exit;
  if not LoadStringsFromFile(Manifest, Lines) then Exit;
  for I := 0 to GetArrayLength(Lines) - 1 do
  begin
    Digest := Copy(Lines[I], 1, 64);
    Line := Copy(Lines[I], 66, Length(Lines[I]));
    Split := Pos('|', Line);
    if Split < 2 then Exit;
    Source := ExpandConstant('{app}\') + Copy(Line, 1, Split - 1);
    Target := Dir + '\' + Copy(Line, Split + 1, Length(Line));
    if not ForceDirectories(ExtractFileDir(Target)) then Exit;
    if not FileCopy(Source, Target, True) then Exit;
    if CompareText(GetSHA256OfFile(Target), Digest) <> 0 then Exit;
  end;
  Result := True;
end;

function InitializeUninstall: Boolean;
var
  Dir, Reply, Host, Params: String;
  Code: Integer;
begin
  Result := False;
  try
    if not VerySilent then
    begin
      Host := ExtractFileDir(ExpandConstant('{uninstallexe}')) + '\Installer\Osmium.Remove.exe';
      if not FileExists(Host) or (CompareText(GetSHA256OfFile(Host), '{#RemoveHash}') <> 0) then Exit;
      Params := ExtractFileName(ExpandConstant('{uninstallexe}')) + ' ' + IntToStr(CurrentInstallerPid);
      if UninstallSilent then Params := Params + ' /SILENT';
      Exec(Host, Params, ExpandConstant('{sys}'), SW_HIDE, ewNoWait, Code);
      Exit;
    end;
    if not Interactive then
    begin
      Result := True;
      Exit;
    end;
    Dir := ExpandConstant('{tmp}\FluentUI');
    if RestoreRemovalInterface(Dir) then
    begin
      Reply := LaunchFrontend(Dir, 'uninstall', ExpandConstant('{app}'), '0000');
      if Reply = 'remove' then
      begin
        Result := True;
        NotifyFrontend('remove');
        Exit;
      end;
      if Reply = 'cancel' then
      begin
        DisconnectFrontend;
        Exit;
      end;
    end;
  except
    Log('Uninstall interface: ' + GetExceptionMessage);
  end;
  DisconnectFrontend;
  if VerySilent and Interactive then
    Result := NativeNotice(0, BootstrapText('RemoveFallback'), '{#AppName}', $124) = IDYES;
end;

procedure DeinitializeUninstall;
begin
  FinishFrontend;
end;
