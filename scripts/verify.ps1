# Windows verification: the compiler entry point is a .cmd shim,
# which PowerShell resolves but Git Bash does not.
$ErrorActionPreference = "Stop"
$bin = Join-Path $env:XFORGE_HOME "bin"
$env:PATH = "$bin;$env:PATH"

& xphage --version
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& xforge version
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$components = " " + ($env:COMPONENTS -replace ",", " ") + " "
if ($components -like "* xpm *") {
  & xpm --version
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
