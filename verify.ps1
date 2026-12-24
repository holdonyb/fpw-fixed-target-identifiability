$ErrorActionPreference = "Stop"
$project = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $project
try {
  lake --no-ansi --wfail build FPW
  if ($LASTEXITCODE -ne 0) { throw "lake build FPW failed" }
  lake env lean -DautoImplicit=false -DwarningAsError=true FPW/Core.lean
  if ($LASTEXITCODE -ne 0) { throw "direct Lean replay failed" }
  $hits = rg -n --glob '*.lean' '^\s*(sorry|axiom)\b' .
  if ($LASTEXITCODE -eq 0) { throw "Forbidden token found" }
  if ($LASTEXITCODE -gt 1) { throw "source scan failed" }
  Write-Output "PASS: build, direct replay, and source token scan"
} finally {
  Pop-Location
}
