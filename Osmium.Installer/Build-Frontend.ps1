[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('x64','arm64')][string]$Architecture,
    [Parameter(Mandatory)][string]$SourceDirectory,
    [Parameter(Mandatory)][string]$FileList
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
if ($PSVersionTable.PSEdition -eq 'Desktop') {
    $env:PSModulePath = Join-Path $PSHOME 'Modules'
}
$platform = if ($Architecture -eq 'arm64') { 'ARM64' } else { 'x64' }
$runtime = "win-$Architecture"
$app = (Resolve-Path -LiteralPath $SourceDirectory).ProviderPath.TrimEnd('\')
$project = Join-Path $PSScriptRoot 'FluentSetup.UI\FluentSetup.UI.csproj'
$payload = Split-Path -Parent $FileList
$out = Join-Path $payload 'NativeUI'
$properties = @('-p:Configuration=Release', "-p:Platform=$platform", "-p:RuntimeIdentifier=$runtime",
    '-p:PublishAot=true', '-p:CsWinRTAotOptimizerEnabled=true', '-p:IlcOptimizationPreference=Size')
& dotnet publish $project --nologo -v:minimal @properties -o $out
if ($LASTEXITCODE) { throw 'Publishing the native WinUI installer failed.' }
$target = & dotnet msbuild $project -nologo -getProperty:TargetDir @properties
if ($LASTEXITCODE -or !$target) { throw 'Missing WinUI installer output.' }
foreach ($resource in 'Osmium.Setup.UI.pri','MainWindow.xbf','App.xbf') {
    Copy-Item -LiteralPath (Join-Path $target $resource) -Destination $out -Force
}
$out = (Resolve-Path -LiteralPath $out).ProviderPath.TrimEnd('\')
$lines = [Collections.Generic.List[string]]::new()
$index = [Collections.Generic.List[string]]::new()
$startup = [Collections.Generic.Dictionary[string,string]]::new([StringComparer]::OrdinalIgnoreCase)
$sizes = [Collections.Generic.Dictionary[string,long]]::new([StringComparer]::OrdinalIgnoreCase)

function Add-InterfaceFile([string]$File, [string]$Relative) {
    $dir = Split-Path -Parent $Relative
    $dest = if ($dir) { '{tmp}\FluentUI\' + $dir } else { '{tmp}\FluentUI' }
    if ($File -match '["{}\r\n]' -or $dir -match '["{}\r\n]') { throw 'Invalid installer source path.' }
    $lines.Add(('Source: "' + $File + '"; DestDir: "' + $dest + '"; Flags: dontcopy noencryption'))
    $relativeSource = $Relative
    if ($File -ine (Join-Path $app $Relative)) {
        $relativeSource = 'Installer\' + $Relative
        $lines.Add(('Source: "' + $File + '"; DestDir: "{app}\' + (Split-Path -Parent $relativeSource) + '"; Flags: ignoreversion; BeforeInstall: BeginInstallFile; AfterInstall: EndInstallFile'))
        $sizes[$relativeSource] = (Get-Item -LiteralPath $File).Length
    }
    $index.Add((Get-FileHash -LiteralPath $File).Hash + '|' + $relativeSource + '|' + $Relative)
    $startup.Add($Relative, $File)
}

foreach ($required in 'Osmium.Setup.UI.exe','Osmium.Setup.UI.pri','MainWindow.xbf','App.xbf') {
    if (!(Test-Path -LiteralPath (Join-Path $out $required) -PathType Leaf)) { throw "Missing installer file: $required" }
}
foreach ($item in Get-ChildItem -LiteralPath $out -Recurse -File) {
    $name = $item.FullName.Substring($out.Length + 1)
    if ($name -match '\\' -and $name -notmatch '^(en-us|zh-cn|Microsoft.UI.Xaml|Assets)\\') { continue }
    if ($name -match '^(Microsoft\.Windows\.(AI\.|Search\.|Widgets\.|Workloads\.)|Microsoft\.Asg\.|workloads\.)') { continue }
    if ($name -in 'DirectML.dll','onnxruntime.dll','NPUDetect.dll','Microsoft.Web.WebView2.Core.dll','WebView2Loader.dll' -or
        $item.Extension -notin '.dll','.exe','.json','.xbf','.mui','.pri','.png','.ico') { continue }
    $source = $item.FullName
    $shared = Join-Path $app $name
    if ($name -ieq 'Microsoft.ui.xaml.dll' -or
        ((Test-Path -LiteralPath $shared -PathType Leaf) -and (Get-Item -LiteralPath $shared).Length -eq $item.Length -and
         (Get-FileHash -LiteralPath $shared).Hash -eq (Get-FileHash -LiteralPath $source).Hash)) {
        $source = $shared
    }
    Add-InterfaceFile $source $name
}
$insights = 'Microsoft.WindowsAppRuntime.Insights.Resource.dll'
if (!(Test-Path -LiteralPath (Join-Path $out $insights))) { Add-InterfaceFile (Join-Path $app $insights) $insights }
$manifest = Join-Path $payload 'Frontend.index'
[IO.File]::WriteAllLines($manifest, $index, [Text.UTF8Encoding]::new($true))
foreach ($item in Get-ChildItem -LiteralPath $app -Recurse -File) {
    $relative = $item.FullName.Substring($app.Length + 1)
    if ($item.Extension -in '.pdb','.lib','.exp','.xml','.log' -or
        $relative -match '(^|\\)([^\\]*\.exe\.WebView2|BuildHost-[^\\]*|obj)\\|[\r\n=]' -or
        ($Architecture -eq 'arm64' -and $relative -like 'drivers\usbip2_ude\*')) { continue }
    $sizes[$relative] = $item.Length
}
foreach ($name in 'Osmium.Remove.exe','Frontend.index') {
    $sizes["Installer\$name"] = (Get-Item -LiteralPath (Join-Path $payload $name)).Length
}
foreach ($name in 'FluentSetup-LICENSE.txt','EatenDLP-LICENSE.txt') {
    $sizes["licenses\$name"] = (Get-Item -LiteralPath (Join-Path $PSScriptRoot "..\assets\licenses\$name")).Length
}
$sizeList = Join-Path $payload 'Osmium.FileSizes'
$entries = foreach ($pair in $sizes.GetEnumerator()) { $pair.Key + '=' + $pair.Value }
[IO.File]::WriteAllLines($sizeList, [string[]]$entries, [Text.UTF8Encoding]::new($true))
$lines.Insert(0, ('Source: "' + $sizeList + '"; DestDir: "{tmp}"; Flags: dontcopy noencryption'))
[IO.File]::WriteAllLines($FileList, $lines, [Text.UTF8Encoding]::new($true))
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [IO.Compression.ZipFile]::Open((Join-Path $payload 'Frontend.zip'), [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($entry in $startup.GetEnumerator()) {
        $null = [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $entry.Value, $entry.Key.Replace('\','/'), [IO.Compression.CompressionLevel]::Optimal)
    }
} finally {
    $zip.Dispose()
}
Write-Host "Native WinUI startup files: $($index.Count)"
