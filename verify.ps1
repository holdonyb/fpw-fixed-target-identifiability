$ErrorActionPreference = "Stop"
$project = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $project
try {
  $cacheRoot = Join-Path $project '.lake/packages/mathlib/.lake/build/lib/lean'
  foreach ($module in @(
      'Mathlib/MeasureTheory/Measure/Real.olean',
      'Mathlib/MeasureTheory/Measure/Lebesgue/Basic.olean'
    )) {
    $required = Join-Path $cacheRoot $module
    if (-not (Test-Path $required)) {
      throw "Mathlib cache is incomplete: $required"
    }
  }
  lake --no-ansi --wfail build FPW.Tests
  if ($LASTEXITCODE -ne 0) { throw "lake build FPW.Tests failed" }
  foreach ($source in @('FPW/Core.lean', 'FPW/Probability.lean', 'FPW/Counterexample.lean', 'FPW/Hausdorff.lean', 'FPW/Library.lean', 'FPW/Tests.lean')) {
    lake env lean -j 1 -DautoImplicit=false -DwarningAsError=true $source
    if ($LASTEXITCODE -ne 0) { throw "direct Lean replay failed: $source" }
  }
  & (Join-Path $project 'replay-clean.ps1')
  if (-not $?) { throw "sequential clean replay failed" }
  $hits = rg -n --glob '*.lean' '\b(sorry|sorryAx|axiom|admit|native_decide)\b' FPW
  if ($LASTEXITCODE -eq 0) { throw "Forbidden token found" }
  if ($LASTEXITCODE -gt 1) { throw "source scan failed" }
  Write-Output "PASS: build, direct replay, and source token scan"
} finally {
  Pop-Location
}
