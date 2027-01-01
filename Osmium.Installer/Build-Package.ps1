[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('x64','arm64')][string]$Architecture,
    [Parameter(Mandatory)][string]$SourceDirectory,
    [Parameter(Mandatory)][string]$Compiler,
    [string]$OutputDirectory = (Join-Path $PSScriptRoot 'installer')
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$stage = Join-Path ([IO.Path]::GetTempPath()) ('OsmiumPackage-' + [Guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $stage
$source = (Resolve-Path -LiteralPath $SourceDirectory).ProviderPath
$iss = Join-Path $PSScriptRoot 'setup.iss'
$version = (Select-String -LiteralPath $iss -Pattern '^#define\s+AppVersion\s+"([0-9.]+)"').Matches[0].Groups[1].Value
$hostSource = Join-Path $PSScriptRoot 'SetupHost.cs'
$icon = Join-Path $PSScriptRoot '..\assets\osmium.ico'
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework\v4.0.30319\csc.exe'
$attributes = Join-Path $stage 'Version.cs'
$engine = Join-Path $stage 'OsmiumEngineSetup.exe'
$removal = Join-Path $stage 'Osmium.Remove.exe'
$list = Join-Path $stage 'Frontend.iss'
$messages = Join-Path $stage 'FrontendMessages.iss'
$index = Join-Path $stage 'Frontend.index'
$frontend = Join-Path $stage 'Frontend.zip'
$sizes = Join-Path $stage 'Osmium.FileSizes'
$suffix = if ($Architecture -eq 'arm64') { '_arm64' } else { '' }
$name = "Osmium_Setup_v$version$suffix.exe"
$flags = @('/nologo','/optimize+','/target:winexe','/platform:anycpu',"/win32icon:$icon")
try {
    [IO.File]::WriteAllText($attributes, ('using System.Reflection; [assembly: AssemblyProduct("Osmium")] [assembly: AssemblyTitle("Osmium")] [assembly: AssemblyVersion("' + $version + '")] [assembly: AssemblyFileVersion("' + $version + '")]'))
    & $csc @flags /define:REMOVE "/out:$removal" $attributes $hostSource
    if ($LASTEXITCODE) { throw 'Compiling the uninstall launcher failed.' }
    & (Join-Path $PSScriptRoot 'Build-Frontend.ps1') -Architecture $Architecture -SourceDirectory $source -FileList $list
    $manifestHash = (Get-FileHash -LiteralPath $index).Hash
    $removalHash = (Get-FileHash -LiteralPath $removal).Hash
    & $Compiler /Q "/DTargetArch=$Architecture" "/DSrcDir=$source" "/DOutDir=$stage" /FOsmiumEngineSetup "/DFrontendFiles=$list" "/DFrontendMessages=$messages" "/DFrontendIndex=$index" "/DFrontendHash=$manifestHash" "/DRemoveHost=$removal" "/DRemoveHash=$removalHash" $iss
    if ($LASTEXITCODE -or !(Test-Path -LiteralPath $engine -PathType Leaf)) { throw 'Inno Setup compile failed.' }
    $null = [IO.Directory]::CreateDirectory($OutputDirectory)
    $bundle = Join-Path $OutputDirectory $name
    & $csc @flags /reference:System.IO.Compression.dll "/resource:$engine,Setup" "/resource:$frontend,Frontend" "/out:$bundle" $attributes $hostSource
    if ($LASTEXITCODE) { throw 'Compiling the installer launcher failed.' }
    Write-Host "Created $bundle"
} finally {
    foreach ($item in @($attributes, $engine, $removal, $list, $messages, $index, $frontend, $sizes)) {
        if (Test-Path -LiteralPath $item -PathType Leaf) { Remove-Item -LiteralPath $item -Force }
    }
    $ui = Join-Path $stage 'NativeUI'
    if (Test-Path -LiteralPath $ui -PathType Container) {
        $directory = Get-Item -LiteralPath $ui
        if ($directory.FullName -ne [IO.Path]::GetFullPath($ui) -or $directory.Parent.FullName -ne $stage -or
            $directory.Attributes.HasFlag([IO.FileAttributes]::ReparsePoint)) { throw 'Unexpected frontend output directory.' }
        Remove-Item -LiteralPath $directory.FullName -Recurse -Force
    }
    if (!(Get-ChildItem -LiteralPath $stage -Force)) { Remove-Item -LiteralPath $stage }
}
