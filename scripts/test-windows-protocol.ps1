$ErrorActionPreference = 'Stop'

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$installerScript = Join-Path $repositoryRoot 'Osmium.Installer/setup.iss'
$source = Get-Content -LiteralPath $installerScript -Raw

foreach ($required in @(
    'Software\Classes\osmium',
    'ValueData: "URL:Osmium Protocol"',
    'ValueName: "URL Protocol"',
    'shell\open\command',
    '""%1""',
    'Flags: uninsdeletekey',
    'Parameters: "--register-protocol"; Flags: runhidden waituntilterminated runasoriginaluser',
    'ExecAsOriginalUser',
    '--unregister-protocol',
    'procedure InstallRequiredComponents',
    'ExecRequiredComponent',
    'Setup will be aborted',
    'PayloadExcludes',
    'RollbackInstallation',
    'GServiceWasRunning',
    'GInstallHadExistingApp',
    '--uninstall-drivers',
    'RestoreOsmiumService',
    'ProcessorArchitecture <> paX64',
    'ProcessorArchitecture <> paArm64'
)) {
    if ($source -notlike "*$required*") {
        throw "Installer protocol smoke check failed. Missing: $required"
    }
}

$registration = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Services/ProtocolRegistration.cs') -Raw
foreach ($required in @('Registry.CurrentUser', 'Software\Classes\osmium', 'DeleteSubKeyTree')) {
    if ($registration -notlike "*$required*") {
        throw "Protocol registration smoke check failed. Missing: $required"
    }
}

$cli = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Services/DeploymentCli.cs') -Raw
foreach ($required in @('--accept-agreements', '--email-code-stdin', 'TryAcceptCurrentAgreements', 'SetAgreementConsent', 'SendTwoFaEmailAsync', 'factor')) {
    if ($cli -notlike "*$required*") {
        throw "Agreement consent smoke check failed. Missing: $required"
    }
}

$program = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Program.cs') -Raw
$app = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/App.xaml.cs') -Raw
$handoff = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.App/Services/ProtocolActivationHandoff.cs') -Raw
$account = Get-Content -LiteralPath (Join-Path $repositoryRoot 'src/Osmium.Core/Services/AccountService.cs') -Raw
foreach ($required in @('ProtocolActivationHandoff.Take()', 'ProtocolActivationHandoff.Save(protocolUri)')) {
    if ($program -notlike "*$required*") {
        throw "Activation handoff smoke check failed. Missing: $required"
    }
}
foreach ($required in @('bool Save(Uri uri)', 'ReportSaveFailure', 'if (InitialProtocolUri is { } protocolUri && !ProtocolActivationHandoff.Save(protocolUri))', 'CryptographicException')) {
    if (($program + $handoff) -notlike "*$required*") {
        throw "Fail-soft activation save smoke check failed. Missing: $required"
    }
}
foreach ($required in @('JsonException', 'HandoffEnvelope', 'string legacy = Encoding.UTF8.GetString(plain)', 'File.GetLastWriteTimeUtc(consumedPath)')) {
    if ($handoff -notlike "*$required*") {
        throw "Cross-version handoff smoke check failed. Missing: $required"
    }
}
foreach ($required in @('private static async Task Main', 'await mainInstance.RedirectActivationToAsync', 'ConfigureAwait(false)')) {
    if ($program -notlike "*$required*") {
        throw "Non-blocking AppInstance redirect smoke check failed. Missing: $required"
    }
}
foreach ($required in @('ProtocolActivationHandoff.Clear()', 'ProtocolActivationHandoff.Quarantine()')) {
    if (($app + $handoff) -notlike "*$required*") {
        throw "Activation stale-handoff smoke check failed. Missing: $required"
    }
}
foreach ($required in @('LoginWithTicketAsync', '"/api/auth/login/ticket"', 'ExchangeLoginTicketAsync', 'TryUseLoginState')) {
    if (($app + $account) -notlike "*$required*") {
        throw "Login ticket exchange smoke check failed. Missing: $required"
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

Write-Output 'Windows URL schema and installer registration smoke tests passed.'
