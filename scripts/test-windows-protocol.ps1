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
    'Flags: uninsdeletekey'
)) {
    if ($source -notlike "*$required*") {
        throw "Installer protocol smoke check failed. Missing: $required"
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
