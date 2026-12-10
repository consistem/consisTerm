<#
Build and package consisTerm for Windows x64:

  $Dist\consisterm-<version>-windows-x64.exe   the bare executable - what the in-app updater
                                                downloads and swaps in (it takes the first release
                                                asset whose name contains ".exe", so no other
                                                asset may)
  $Dist\consisterm-<version>-windows-x64.zip   the same executable with README, for a manual install
  $Dist\consisterm-<version>-windows-x64-setup.zip   the per-user NSIS installer

Usage: packaging/windows/package.ps1 [-SkipBuild]

Works with either toolchain: CI builds with MSVC on windows-latest, a local build here uses GNU.
Version: [package] version in Cargo.toml (override: $env:CONSISTERM_VERSION).
#>
param([switch]$SkipBuild)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$Root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$Bin = 'consisterm'

function Get-PackageVersion {
    $inPackage = $false
    foreach ($line in Get-Content (Join-Path $Root 'Cargo.toml')) {
        if ($line -match '^\[') { $inPackage = ($line.Trim() -eq '[package]'); continue }
        if ($inPackage -and $line -match '^\s*version\s*=\s*"([^"]+)"') { return $Matches[1] }
    }
    throw "could not read [package] version from Cargo.toml"
}

$Version = if ($env:CONSISTERM_VERSION) { $env:CONSISTERM_VERSION } else { Get-PackageVersion }
$Dist = if ($env:DIST) { $env:DIST } else { Join-Path $Root 'dist\release' }
$TargetDir = if ($env:CARGO_TARGET_DIR) { $env:CARGO_TARGET_DIR } else { Join-Path $Root 'target' }
$BaseName = "$Bin-$Version-windows-x64"
New-Item -ItemType Directory -Force $Dist | Out-Null

Write-Host "==> consisTerm $Version for Windows x64"

if (-not $SkipBuild) {
    Push-Location $Root
    try {
        cargo build --release --locked
        if ($LASTEXITCODE -ne 0) { throw "cargo build failed ($LASTEXITCODE)" }
    } finally { Pop-Location }
}

$Exe = Join-Path $TargetDir "release\$Bin.exe"
if (-not (Test-Path $Exe)) { throw "$Exe not found" }
$Exe = (Resolve-Path $Exe).Path

$MakeNsis = (Get-Command makensis.exe -CommandType Application -ErrorAction SilentlyContinue |
    Select-Object -First 1 -ExpandProperty Source)
if (-not $MakeNsis) {
    $MakeNsis = Join-Path ${env:ProgramFiles(x86)} 'NSIS\makensis.exe'
}
if (-not (Test-Path -LiteralPath $MakeNsis -PathType Leaf)) {
    throw 'NSIS is required. Install it or add makensis.exe to PATH.'
}

Copy-Item $Exe (Join-Path $Dist "$BaseName.exe") -Force

$Work = Join-Path $TargetDir 'windows-package'
$Stage = Join-Path $Work $BaseName
if (Test-Path $Work) { Remove-Item -Recurse -Force $Work }
New-Item -ItemType Directory -Force $Stage | Out-Null
Copy-Item $Exe (Join-Path $Stage "$Bin.exe")
foreach ($f in 'README.md', 'README.en.md', 'LICENSE') {
    $p = Join-Path $Root $f
    if (Test-Path $p) { Copy-Item $p $Stage }
}
$Zip = Join-Path $Dist "$BaseName.zip"
if (Test-Path $Zip) { Remove-Item -Force $Zip }
Compress-Archive -Path $Stage -DestinationPath $Zip

# Keep the setup executable inside a ZIP so existing updaters only see one .exe asset.
$Installer = Join-Path (Resolve-Path $Work).Path "$BaseName-setup.exe"
$License = Join-Path $Root 'LICENSE'
& $MakeNsis /WX "/DVERSION=$Version" "/DAPP_EXE=$Exe" "/DAPP_LICENSE=$License" `
    "/DINSTALLER=$Installer" (Join-Path $PSScriptRoot 'installer.nsi')
if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $Installer -PathType Leaf)) {
    throw "NSIS packaging failed ($LASTEXITCODE)"
}
$InstallerZip = Join-Path $Dist "$BaseName-setup.zip"
Compress-Archive -LiteralPath $Installer -DestinationPath $InstallerZip -Force

Write-Host "wrote $(Join-Path $Dist "$BaseName.exe")"
Write-Host "wrote $Zip"
Write-Host "wrote $InstallerZip"
