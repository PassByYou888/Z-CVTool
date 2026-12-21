param(
  [string]$Lazbuild = "C:\lazarus\lazbuild.exe",
  [switch]$Run
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$bin = Join-Path $root "Binary"
$tmp = Join-Path $root "Temp\lib\shared"
$assets = Join-Path $root "assets"
New-Item -ItemType Directory -Force -Path $bin | Out-Null
New-Item -ItemType Directory -Force -Path $tmp | Out-Null

# Every demo project folder is named _NNN_CvTool_*.
$demos = @(Get-ChildItem -LiteralPath $root -Directory |
  Where-Object { $_.Name -match '^_\d+_CvTool_' } |
  Sort-Object Name |
  ForEach-Object { $_.Name })

$failed = @()
foreach ($name in $demos) {
  $lpi = Join-Path $root "$name\$name.lpi"
  if (-not (Test-Path -LiteralPath $lpi)) {
    Write-Host "MISSING project: $lpi"
    $failed += $name
    continue
  }
  $ok = $false
  for ($attempt = 1; $attempt -le 2 -and -not $ok; $attempt++) {
    Write-Host "===== BUILD $name (attempt $attempt)"
    Push-Location (Join-Path $root $name)
    $out = & $Lazbuild $lpi 2>&1 | Out-String -Width 240
    $code = $LASTEXITCODE
    Pop-Location
    if ($code -eq 0) {
      $ok = $true
    } else {
      $log = Join-Path $env:TEMP ("zcvtool_build_" + $name + ".log")
      Set-Content -LiteralPath $log -Value $out -Encoding UTF8
      Write-Host ("FAILED (exit=$code), log: $log")
      ($out -split "`n") | Where-Object { $_ -match "Error:|Fatal:" } | Select-Object -Last 8 | ForEach-Object { Write-Host ("  " + $_.Trim()) }
    }
  }
  if (-not $ok) { $failed += $name }
}

# CVTool demo assets live next to the executable, named <demo>_<short>.
# Each page requests its inputs as cvtool_<short>.png; the shared asset
# library keeps one copy of every photo under demo\assets.
$missingAssets = @()
foreach ($name in $demos) {
  $page = Join-Path $root ($name + "\" + $name + "Page.pas")
  if (-not (Test-Path -LiteralPath $page)) { continue }
  $text = Get-Content -LiteralPath $page -Raw -Encoding UTF8
  $matches = [regex]::Matches($text, "cvtool_([A-Za-z0-9_]+\.[Pp][Nn][Gg])")
  $seen = @{}
  foreach ($m in $matches) {
    $short = $m.Groups[1].Value
    if ($seen.ContainsKey($short.ToLower())) { continue }
    $seen[$short.ToLower()] = $true
    $src = Join-Path $assets ("cvtool_" + $short)
    if (-not (Test-Path -LiteralPath $src)) {
      $src = Join-Path $assets ("cvtool_" + $short.ToLower())
    }
    $dst = Join-Path $bin ($name + "_" + $short)
    if (Test-Path -LiteralPath $src) {
      Copy-Item -LiteralPath $src -Destination $dst -Force
    } else {
      Write-Host ("MISSING asset: " + $src + " for " + $name)
      $missingAssets += ($name + "_" + $short)
    }
  }
}

if ($failed.Count -gt 0 -or $missingAssets.Count -gt 0) {
  if ($failed.Count -gt 0) { Write-Host ("Build failed for: " + ($failed -join ", ")) }
  if ($missingAssets.Count -gt 0) { Write-Host ("Missing assets: " + ($missingAssets -join ", ")) }
  exit 1
}
Write-Host ("Built " + $demos.Count + " demos into " + $bin)

if ($Run) {
  & (Join-Path $root "Run_Demos.ps1") -Bin $bin
  exit $LASTEXITCODE
}