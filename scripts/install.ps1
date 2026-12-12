# Install through the official xforge unified installer for Windows,
# which downloads checksum-verified release archives for xforge, the
# XPhage compiler and (unless disabled) XPM from GitHub Releases.
$ErrorActionPreference = "Stop"

if (-not $env:XFORGE_HOME) {
  $env:XFORGE_HOME = Join-Path $env:USERPROFILE ".xphage"
}

$tmp = Join-Path $env:TEMP "setup-xphage-$PID"
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
try {
  $installer = Join-Path $tmp "install.ps1"
  Invoke-WebRequest -UseBasicParsing `
    -Uri "https://raw.githubusercontent.com/xphage-lang/xforge/main/scripts/install.ps1" `
    -OutFile $installer

  $params = @{ Version = $env:XFORGE_VERSION }
  $toolchain = Join-Path $env:XFORGE_HOME "toolchains\$env:XPHAGE_VERSION"
  if (Test-Path $toolchain) {
    # The compiler installer refuses to overwrite an existing
    # toolchain; re-running with the same version keeps it.
    Write-Host "XPhage $env:XPHAGE_VERSION already installed, keeping it"
    $params.NoCompiler = $true
  } else {
    $params.CompilerVersion = $env:XPHAGE_VERSION
  }
  $components = " " + ($env:COMPONENTS -replace ",", " ") + " "
  if ($components -like "* xpm *") {
    $params.XpmVersion = $env:XPM_VERSION
  } else {
    $params.NoXpm = $true
  }
  & $installer @params
} finally {
  Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
