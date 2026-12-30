[CmdletBinding()]
param(
  [string]$Exe,
  [string]$RuntimeRoot = 'F:\Factorio-2.1.28-NativePreview\preview-runs',
  [switch]$PrepareOnly,
  [switch]$Benchmark
)
$ErrorActionPreference = 'Stop'
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
if (-not $Exe) {
  $candidate = Join-Path $projectRoot 'client/Factorio-v2.1.28/bin/x64/factorio.exe'
  if (Test-Path -LiteralPath $candidate) { $Exe = $candidate }
  else { throw '请使用 -Exe 指定 Factorio 2.1.28 的 factorio.exe' }
}
$Exe = (Resolve-Path -LiteralPath $Exe).Path
$factorioData = Join-Path (Get-Item -LiteralPath $Exe).Directory.Parent.Parent.FullName 'data'
$version = (Get-Content (Join-Path $factorioData 'base/info.json') -Raw | ConvertFrom-Json).version
if ($version -ne '2.1.28') { throw "需要 Factorio 2.1.28，当前是 $version" }

if (-not [System.IO.Path]::IsPathRooted($RuntimeRoot)) {
  $RuntimeRoot = Join-Path $projectRoot $RuntimeRoot
}
$run = Join-Path $RuntimeRoot ('play-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$mods = Join-Path $run 'mods'
$previewMod = Join-Path $mods 'fw-native-preview_0.2.0'
New-Item -ItemType Directory -Force -Path $mods, $previewMod | Out-Null
Copy-Item -LiteralPath (Join-Path $projectRoot 'B-prototype/mods/robotarmy_2.4.28.zip') -Destination $mods
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'info.json') -Destination $previewMod
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'data-final-fixes.lua') -Destination $previewMod
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'graphics') -Destination $previewMod -Recurse
$modList = [ordered]@{ mods = @(
  [ordered]@{ name = 'base'; enabled = $true },
  [ordered]@{ name = 'robotarmy'; enabled = $true },
  [ordered]@{ name = 'fw-native-preview'; enabled = $true }
)}
$modList | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $mods 'mod-list.json') -Encoding utf8
$cfg = "[path]`nread-data=$($factorioData.Replace('\','/'))`nwrite-data=$($run.Replace('\','/'))`n[other]`ncheck-updates=false`n"
Set-Content -LiteralPath (Join-Path $run 'config.ini') -Value $cfg -Encoding utf8
Write-Output $run
if ($PrepareOnly) { return }
$save = Join-Path $projectRoot 'P-baseline/saves/mother.zip'
$args = @('--config',(Join-Path $run 'config.ini'),'--mod-directory',$mods,'--benchmark',$save,'--benchmark-ticks','600','--benchmark-runs','1','--disable-audio')
$proc = Start-Process -FilePath $Exe -WorkingDirectory $run -ArgumentList $args -Wait -PassThru -WindowStyle Hidden -RedirectStandardOutput (Join-Path $run 'stdout.txt') -RedirectStandardError (Join-Path $run 'stderr.txt')
if ($proc.ExitCode -ne 0) { throw "Factorio benchmark 失败，退出码 $($proc.ExitCode)，请检查 $run" }
Get-Content (Join-Path $run 'stdout.txt')
