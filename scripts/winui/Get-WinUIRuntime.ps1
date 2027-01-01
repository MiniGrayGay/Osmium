[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('x64', 'arm64')][string]$Architecture,
    [Parameter(Mandatory)][ValidatePattern('^\d+\.\d+\.\d+$')][string]$Version,
    [Parameter(Mandatory)][string]$Destination
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$ProgressPreference = 'SilentlyContinue'
$lock = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'runtime.lock.json') -Raw | ConvertFrom-Json
if ($lock.version -cne $Version -or $lock.revision -notmatch '^[1-9][0-9]{0,5}$') {
    throw "No pinned OsmiumWinUI release for Windows App SDK $Version."
}
$arch = $Architecture.ToLowerInvariant()
$expected = $lock.sha256.$arch
if ($expected -notmatch '^[0-9a-f]{64}$') { throw "Missing WinUI archive digest for $arch." }
$release = "$Version-osmium.$($lock.revision)"
$asset = "osmium-winui-$release-win-$arch.zip"
$url = "https://github.com/OsmiumRemote/OsmiumWinUI/releases/download/v$release/$asset"
$target = [IO.Path]::GetFullPath($Destination)
$cache = Join-Path $target 'packages'
$null = [IO.Directory]::CreateDirectory($cache)
$archive = Join-Path $cache $asset

function Test-WinUIArchive([string]$Path) {
    return (Test-Path -LiteralPath $Path -PathType Leaf) -and
        (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ieq $expected
}

function Save-WinUIArchive {
    if (Test-WinUIArchive $archive) {
        Write-Output "Using cached $asset"
        return
    }
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    $download = [IO.Path]::GetTempFileName()
    try {
        for ($attempt = 1; $attempt -le 3; $attempt++) {
            try {
                Write-Output "Downloading $asset from OsmiumRemote/OsmiumWinUI"
                Invoke-WebRequest -Uri $url -UseBasicParsing -OutFile $download -TimeoutSec 240
                if (!(Test-WinUIArchive $download)) { throw "WinUI archive checksum mismatch: $asset" }
                [IO.File]::Copy($download, $archive, $true)
                return
            } catch {
                if ($attempt -eq 3) { throw }
                Start-Sleep -Seconds (2 * $attempt)
            }
        }
    } finally {
        [IO.File]::Delete($download)
    }
}

function Install-WinUIFiles {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead($archive)
    try {
        $names = @('Microsoft.ui.xaml.dll', 'LICENSE.txt', 'NOTICE.txt', 'winui-build.json')
        if ($zip.Entries.Count -ne $names.Count) { throw 'Unexpected WinUI release contents.' }
        foreach ($name in $names) {
            $entry = @($zip.Entries | Where-Object { $_.FullName -ieq $name })
            if ($entry.Count -ne 1 -or $entry[0].Length -le 0 -or $entry[0].Length -gt 64MB) {
                throw "Invalid WinUI release file: $name"
            }
            $path = Join-Path $target $name
            $stream = $entry[0].Open()
            try { $hash = (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash }
            finally { $stream.Dispose() }
            if (!(Test-Path -LiteralPath $path -PathType Leaf) -or (Get-FileHash -LiteralPath $path).Hash -cne $hash) {
                [IO.Compression.ZipFileExtensions]::ExtractToFile($entry[0], $path, $true)
                if ((Get-FileHash -LiteralPath $path).Hash -cne $hash) { throw "WinUI extraction failed: $name" }
            }
        }
    } finally { $zip.Dispose() }

    $manifest = Get-Content -LiteralPath (Join-Path $target 'winui-build.json') -Raw | ConvertFrom-Json
    $runtime = Join-Path $target 'Microsoft.ui.xaml.dll'
    if (!$manifest.source.StartsWith("$($lock.source)/$arch/") -or $manifest.sha256 -cne (Get-FileHash -LiteralPath $runtime).Hash) {
        throw "WinUI release does not match the pinned sources for $arch."
    }
    $reader = [IO.BinaryReader]::new([IO.File]::OpenRead($runtime))
    try {
        $reader.BaseStream.Position = 60
        $reader.BaseStream.Position = $reader.ReadUInt32()
        $machine = if ($arch -eq 'arm64') { 0xaa64 } else { 0x8664 }
        if ($reader.ReadUInt32() -ne 0x4550 -or $reader.ReadUInt16() -ne $machine) {
            throw "WinUI runtime architecture mismatch for $arch."
        }
    } finally { $reader.Dispose() }
}

$mutex = [Threading.Mutex]::new($false, "Local\Osmium-WinUI-$expected")
$acquired = $false
try {
    try { $acquired = $mutex.WaitOne([TimeSpan]::FromMinutes(15)) }
    catch [Threading.AbandonedMutexException] { $acquired = $true }
    if (!$acquired) { throw "Timed out waiting for $asset." }
    Save-WinUIArchive
    Install-WinUIFiles
    Write-Output "Verified WinUI $release ($arch)"
} finally {
    if ($acquired) { $mutex.ReleaseMutex() }
    $mutex.Dispose()
}
