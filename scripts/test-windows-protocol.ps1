$ErrorActionPreference = 'Stop'

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$installerScript = Join-Path $repositoryRoot 'Osmium.Installer/setup.iss'
$source = Get-Content -LiteralPath $installerScript -Raw

foreach ($required in @(
    'Parameters: "--register-protocol"; Flags: runhidden waituntilterminated runasoriginaluser; Check: InstallationSucceeded',
    'procedure InstallRequiredComponents',
    'ExecRequiredComponent',
    'GInstallFailure := True',
    'GInstallFailure := False',
    'Result := GInstallCompleted and not GInstallFailure',
    'if GInstallFailure then Result := 4 else Result := 0',
    "if not ExecRequiredComponent('--install-service', ResultCode) then Exit",
    "if not ExecRequiredComponent('--install-drivers', ResultCode) then Exit",
    'PayloadExcludes',
    'RollbackInstallation',
    'GServiceWasRunning',
    'GInstallHadExistingApp',
    'GVddWasPresent',
    'GUsbIpWasPresent',
    'QueryDriverInstalled',
    "QueryDriverInstalled('--vdd-installed'",
    "QueryDriverInstalled('--usbip-installed'",
    'StopOsmiumServiceProcess',
    'BackupExistingInstallation',
    'RestoreInstallBackup',
    'ResultCode < 8',
    '--uninstall-vdd',
    '--uninstall-usbip',
    'RestoreOsmiumService',
    'ProcessorArchitecture <> paX64',
    'ProcessorArchitecture <> paArm64'
)) {
    if ($source -notlike "*$required*") {
        throw "Installer protocol smoke check failed. Missing: $required"
    }
}
$normalized = $source -replace '\s+', ' '
if ($normalized -notmatch 'if GInstallFailure or \(GInstallStarted and not GInstallCompleted\) then RollbackInstallation\b') {
    throw 'Failed or incomplete installations must trigger rollback.'
}
$cleanup = @'
if SeparateService then
begin
  if RegQueryStringValue(HKCU, 'Software\Classes\osmium\shell\open\command', '', Command) and
     (CompareText(Command, '"' + ExpandConstant('{app}\{#AppExe}') + '" --protocol "%1"') = 0) then
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\osmium');
end
else if FileExists(ExpandConstant('{app}\{#AppExe}')) then
  Exec(ExpandConstant('{app}\{#AppExe}'), '--unregister-protocol',
    ExpandConstant('{app}'), SW_HIDE, ewWaitUntilTerminated, ResultCode);
'@
$cleanup = $cleanup -replace '\s+', ' '
$uninstall = $normalized.IndexOf('if CurUninstallStep = usUninstall then begin', [StringComparison]::Ordinal)
$cleanupStart = $normalized.IndexOf($cleanup, [StringComparison]::Ordinal)
$postUninstall = $normalized.IndexOf('if CurUninstallStep = usPostUninstall then', [StringComparison]::Ordinal)
if ($uninstall -lt 0 -or $cleanupStart -lt $uninstall -or $cleanupStart + $cleanup.Length -gt $postUninstall) {
    throw 'Uninstall must check ownership before removing the current user protocol handler.'
}
if ($normalized.Remove($cleanupStart, $cleanup.Length) -like '*Software\Classes\osmium*') {
    throw 'Only guarded uninstall cleanup may touch the protocol key outside the interactive user helper.'
}

$registration = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Services/ProtocolRegistration.cs') -Raw
foreach ($required in @(
    'Registry.CurrentUser', 'Software\Classes\osmium', 'DeleteSubKeyTree',
    'IsRegisteredForCurrentUser', 'EnsureRegisteredForCurrentUser', 'ExpectedCommand'
)) {
    if ($registration -notlike "*$required*") {
        throw "Protocol registration smoke check failed. Missing: $required"
    }
}

$cli = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Services/DeploymentCli.cs') -Raw
foreach ($required in @(
    '--accept-agreements', '--email-code-stdin', 'GetAgreementsResultAsync',
    'SetAgreementConsent', 'AcquireDesktopUiActiveMutex', 'SendTwoFaEmailAsync',
    'factor', 'agreementsRequired'
)) {
    if ($cli -notlike "*$required*") {
        throw "Agreement consent smoke check failed. Missing: $required"
    }
}
if ($cli -like '*TryAcceptCurrentAgreements*') {
    throw 'CLI must surface agreement fetch errors separately from AGREEMENTS_REQUIRED.'
}

$program = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Program.cs') -Raw
$app = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/App.xaml.cs') -Raw
$handoff = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Services/ProtocolActivationHandoff.cs') -Raw
$account = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.Core/Services/AccountService.cs') -Raw
$agreements = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.Core/Services/AccountService.Agreements.cs') -Raw
$ticketRequest = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.Core/Services/AccountLoginTicketRequest.cs') -Raw
$accountPage = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Views/AccountPage.LoginTicket.cs') -Raw
foreach ($required in @(
    'ProtocolActivationHandoff.Peek()', 'ProtocolActivationHandoff.Save(protocolUri)',
    'ProtocolActivationHandoff.Take()', 'ProtocolActivationHandoff.Remove(uri)',
    'EnsureRegisteredForCurrentUser()'
)) {
    if ($program -notlike "*$required*" -and $app -notlike "*$required*") {
        throw "Activation handoff smoke check failed. Missing: $required"
    }
}
foreach ($required in @(
    'ReportSaveFailure', 'HandoffEnvelope', 'PendingPrefix', 'MaxPendingFiles',
    'TryRead', 'PruneExpired', 'internal static void Remove(Uri uri)', 'CryptographicException'
)) {
    if ($handoff -notlike "*$required*") {
        throw "Handoff lifecycle smoke check failed. Missing: $required"
    }
}
foreach ($required in @('private static void Main', 'RedirectActivationToAsync(activationArgs).AsTask().GetAwaiter().GetResult()')) {
    if ($program -notlike "*$required*") {
        throw "Synchronous STA entry point smoke check failed. Missing: $required"
    }
}
if ($program -like '*private static async Task Main*') {
    throw 'Main must remain synchronous so STAThread applies to the real entry point.'
}
foreach ($required in @('RouteActivation(initialUri)', 'ProtocolActivationHandoff.Remove(initialUri)', 'FindProtocolUri(e)')) {
    if ($app -notlike "*$required*") {
        throw "Cold/warm activation smoke check failed. Missing: $required"
    }
}
if ($app -like '*ProtocolActivationHandoff.Quarantine()*') {
    throw 'Activation routing must not quarantine unrelated pending handoffs.'
}
foreach ($required in @(
    'LoginWithTicketAsync', 'AccountLoginTicketRequest.Create', 'TryUseLoginState',
    'TryHandlePendingLoginTicket', 'ProcessPendingLoginTicketAsync',
    'CloudCaptchaWindow.ShowChallengeAsync<AccountLoginSessionData>',
    'ShowTwoFaVerifyDialogAsync', 'AgreementsRequired'
)) {
    if (($app + $account + $accountPage) -notlike "*$required*") {
        throw "Login ticket exchange smoke check failed. Missing: $required"
    }
}
if ($agreements -notlike '*"/api/auth/login/ticket"*') {
    throw 'Login ticket exchange must require explicit agreement consent.'
}
foreach ($required in @('"state"', '"target"', '"scope"', '"target_scope"', '"platform"', 'Platform = "windows"')) {
    if ($ticketRequest -notlike "*$required*") {
        throw "Login ticket payload smoke check failed. Missing: $required"
    }
}

$testProject = Join-Path $repositoryRoot 'src/Osmium.Windows.Tests/Osmium.Windows.Tests.csproj'
foreach ($target in @(
    @{ Platform = 'x64'; RuntimeIdentifier = 'win-x64' },
    @{ Platform = 'ARM64'; RuntimeIdentifier = 'win-arm64' }
)) {
    dotnet build $testProject --configuration Release `
        "/p:Platform=$($target.Platform)" "/p:RuntimeIdentifier=$($target.RuntimeIdentifier)"
    if ($LASTEXITCODE -ne 0) {
        throw "Windows URI schema build failed for $($target.RuntimeIdentifier) with exit code $LASTEXITCODE"
    }
    if ($target.Platform -eq 'x64') {
        dotnet run --project $testProject --configuration Release --no-build `
            "/p:Platform=$($target.Platform)" "/p:RuntimeIdentifier=$($target.RuntimeIdentifier)"
        if ($LASTEXITCODE -ne 0) {
            throw "Windows URI schema runtime smoke test failed with exit code $LASTEXITCODE"
        }
    }
}

Write-Output 'Windows URL schema, ticket payload, and installer registration smoke tests passed.'
