$ErrorActionPreference = "Stop"
$project = Split-Path -Parent $MyInvocation.MyCommand.Path
$replay = Join-Path $project ('.lake/replay-clean-' + [guid]::NewGuid().ToString('N'))
$previousPath = $env:LEAN_PATH
$previousThreads = $env:LEAN_NUM_THREADS
$previousOmp = $env:OMP_NUM_THREADS
$cacheCandidates = @()
if ($env:FPW_MATHLIB_CACHE) {
  $cacheCandidates += $env:FPW_MATHLIB_CACHE
}
$cacheCandidates += Join-Path $project '.lake/packages/mathlib/.lake/build/lib/lean'

$manifest = Get-Content (Join-Path $project 'lake-manifest.json') -Raw | ConvertFrom-Json
$locked = ($manifest.packages | Where-Object { $_.name -eq 'mathlib' }).rev
$package = Join-Path $project '.lake/packages/mathlib'
if (-not $locked -or -not (Test-Path $package)) {
  throw 'lake-manifest.json does not expose a usable Mathlib package checkout.'
}
$actual = (git -C $package rev-parse HEAD).Trim()
if ($LASTEXITCODE -ne 0 -or $actual -ne $locked) {
  throw "Mathlib revision mismatch: expected $locked, found $actual"
}

$cache = $null
foreach ($candidate in $cacheCandidates) {
  $required = @(
    (Join-Path $candidate 'Mathlib/MeasureTheory/Measure/Real.olean'),
    (Join-Path $candidate 'Mathlib/MeasureTheory/Measure/Lebesgue/Basic.olean')
  )
  if (($required | Where-Object { -not (Test-Path $_) }).Count -eq 0) {
    $cache = (Resolve-Path $candidate).Path
    break
  }
}
if (-not $cache) {
  throw 'A complete Mathlib cache was not found. Run lake update/build or set FPW_MATHLIB_CACHE to a lib/lean cache root.'
}

Push-Location $project
try {
  if (Test-Path -LiteralPath $replay) { throw "Replay destination already exists" }
  New-Item -ItemType Directory -Path (Join-Path $replay 'FPW') | Out-Null

  # Compile one module at a time into a fresh output directory. Set an explicit
  # search path so imports resolve from this replay output and package objects,
  # rather than from the project's existing target output directory.
  $packageRoots = @(
    Get-ChildItem (Join-Path $project '.lake/packages') -Directory |
      ForEach-Object {
        $root = Join-Path $_.FullName '.lake/build/lib/lean'
        if (Test-Path $root) { (Resolve-Path $root).Path }
      }
  )
  if ($packageRoots.Count -eq 0) {
    throw 'No package Lean object roots were found under .lake/packages.'
  }
  $packageRoots = @($packageRoots | Where-Object { $_ -ne $cache })
  $env:LEAN_PATH = ((@($replay) + @($cache) + $packageRoots) -join ';')
  $env:LEAN_NUM_THREADS = '1'
  $env:OMP_NUM_THREADS = '1'
  $leanExe = (& elan which lean).Trim()
  if ($LASTEXITCODE -ne 0 -or -not (Test-Path $leanExe)) {
    throw "Could not resolve the Lean executable: $leanExe"
  }
  foreach ($entry in @(
      @{ source = 'FPW/Core.lean'; output = 'FPW/Core.olean' },
      @{ source = 'FPW/Probability.lean'; output = 'FPW/Probability.olean' },
      @{ source = 'FPW/Counterexample.lean'; output = 'FPW/Counterexample.olean' },
      @{ source = 'FPW/Hausdorff.lean'; output = 'FPW/Hausdorff.olean' },
      @{ source = 'FPW/Library.lean'; output = 'FPW/Library.olean' },
      @{ source = 'FPW/Tests.lean'; output = 'FPW/Tests.olean' }
    )) {
    $output = Join-Path $replay $entry.output
    & $leanExe -DautoImplicit=false -DwarningAsError=true -j 1 `
      -o $output $entry.source
    if ($LASTEXITCODE -ne 0) {
      throw "clean replay failed: $($entry.source)"
    }
    if (-not (Test-Path $output)) {
      throw "Lean exited successfully but did not create $output"
    }
    Write-Output "replayed $($entry.source) -> $output"
  }

  $hits = rg -n --glob '*.lean' '\b(sorry|sorryAx|axiom|admit|native_decide)\b' FPW
  if ($LASTEXITCODE -eq 0) { throw "Forbidden token found`n$hits" }
  if ($LASTEXITCODE -gt 1) { throw 'source scan failed' }
  Write-Output "PASS: sequential clean replay and source token scan ($cache)"
}
finally {
  $env:LEAN_PATH = $previousPath
  $env:LEAN_NUM_THREADS = $previousThreads
  $env:OMP_NUM_THREADS = $previousOmp
  Pop-Location
}
