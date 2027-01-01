var
  FrontendConfirmed: Boolean;
  FrontendPending: Boolean;
  FrontendFlags: String;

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

procedure RunFrontend;
var
  Output: TExecOutput;
  Code: Integer;
  Dir, Flags, Reply, NewPath, Args: String;
begin
  if WizardSilent or (ExpandConstant('{param:OSMIUMCLASSIC|0}') = '1') then Exit;
  Reply := '';
  try
    Dir := ExpandConstant('{tmp}\FluentUI');
    if ExtractTemporaryFiles('{tmp}\FluentUI\*') = 0 then Exit;
    Flags := TaskFlag('desktopicon', True) + TaskFlag('startmenu', True) + TaskFlag('installdrivers', True);
    if RegValueExists(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', '{#AppName}') then
      Flags := Flags + '1'
    else
      Flags := Flags + '0';
    Args := ActiveLanguage + ' {#AppVersion} ' + Flags + ' ' + EncodeDirectory(WizardForm.DirEdit.Text);
    if not ExecAndCaptureOutput(Dir + '\Osmium.Setup.UI.exe', Args, Dir, SW_SHOWNORMAL,
      ewWaitUntilTerminated, Code, Output) or (Code <> 0) or Output.Error or (GetArrayLength(Output.StdOut) <> 1) then
    begin
      Log(Format('WinUI unavailable (%d). Using the Inno Setup wizard.', [Code]));
      Exit;
    end;
    Reply := Output.StdOut[0];
    if (Copy(Reply, 1, 8) = 'install:') and (Copy(Reply, 14, 1) = ':') then
    begin
      Flags := Copy(Reply, 9, 5);
      if Length(Flags) <> 5 then Exit;
      for Code := 1 to 5 do
        if Pos(Flags[Code], '01') = 0 then Exit;
      NewPath := DecodeDirectory(Copy(Reply, 15, Length(Reply)));
      if NewPath = '' then Exit;
      WizardForm.DirEdit.Text := NewPath;
      FrontendFlags := Flags;
      FrontendConfirmed := True;
      FrontendPending := True;
    end;
  except
    Log('WinUI unavailable. Using the Inno Setup wizard. ' + GetExceptionMessage);
  end;
  if Reply = 'cancel' then Abort;
end;

procedure SelectFrontendTask(const Name: String; Index: Integer);
begin
  if FrontendFlags[Index] = '1' then WizardSelectTasks(Name)
  else WizardSelectTasks('!' + Name);
end;

procedure ApplyFrontendSelection(PageID: Integer);
begin
  if not FrontendConfirmed then Exit;
  if FrontendPending and (PageID in [wpSelectDir, wpSelectTasks, wpReady]) then
  begin
    if PageID = wpSelectTasks then
    begin
      SelectFrontendTask('desktopicon', 1);
      SelectFrontendTask('startmenu', 2);
      SelectFrontendTask('installdrivers', 3);
      SelectFrontendTask('autostart', 4);
    end;
    if PageID = wpReady then FrontendPending := False;
    PostMessage(WizardForm.NextButton.Handle, $00F5, 0, 0);
  end
  else if (PageID = wpFinished) and (WizardForm.RunList.Items.Count = 1) and
    WizardForm.RunList.Visible and not WizardForm.YesRadio.Visible then
  begin
    WizardForm.RunList.Checked[0] := FrontendFlags[5] = '1';
    PostMessage(WizardForm.NextButton.Handle, $00F5, 0, 0);
  end;
end;
