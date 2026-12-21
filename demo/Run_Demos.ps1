param(
  [string]$Bin = (Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) "Binary"),
  [int]$TimeoutMs = 180000
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$demos = @(Get-ChildItem -LiteralPath $root -Directory |
  Where-Object { $_.Name -match '^_\d+_CvTool_' } |
  Sort-Object Name |
  ForEach-Object { $_.Name })

$failed = @()
$summary = @()
Push-Location $Bin
foreach ($name in $demos) {
  $exe = Join-Path $Bin ($name + ".exe")
  if (-not (Test-Path -LiteralPath $exe)) {
    Write-Host ("MISSING exe: " + $exe)
    $failed += $name
    $summary += ($name + "`tMISSING")
    continue
  }
  Write-Host ("===== RUN " + $name + " --selftest")
  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = $exe
  $psi.Arguments = "--selftest"
  $psi.UseShellExecute = $false
  $psi.WorkingDirectory = $Bin
  $p = [System.Diagnostics.Process]::Start($psi)
  if (-not $p.WaitForExit($TimeoutMs)) {
    try { $p.Kill() } catch {}
    Write-Host "TIMEOUT"
    $failed += $name
    $summary += ($name + "`tTIMEOUT")
  } else {
    $code = $p.ExitCode
    $stf = Join-Path $Bin ($name + "_selftest.txt")
    $stExists = Test-Path -LiteralPath $stf
    Write-Host ("exit=" + $code + " selftest=" + $stExists)
    $summary += ($name + "`t" + $code + "`t" + $stExists)
    if ($code -ne 0 -or -not $stExists) { $failed += $name }
  }
}
Pop-Location

$sumPath = Join-Path $root "Temp\selftest_summary.txt"
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $sumPath) | Out-Null
Set-Content -LiteralPath $sumPath -Value $summary -Encoding UTF8

if ($failed.Count -gt 0) {
  Write-Host ("Run failed for: " + ($failed -join ", "))
  exit 1
}
Write-Host ("Ran " + $demos.Count + " demos; selftest results are in " + $sumPath)