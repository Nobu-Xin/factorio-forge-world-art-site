[CmdletBinding()]
param(
  [string]$Exe = 'F:\Factorio-2.1.28\bin\x64\factorio.exe',
  [string]$RuntimeRoot = 'F:\Factorio-2.1.28-NativePreview\visual-runs',
  [string]$OutputImage = '',
  [int]$WaitSeconds = 240,
  [switch]$AllowLaunch
)

if (-not $AllowLaunch) {
  throw '已暂停后台游戏启动。仅在明确传入 -AllowLaunch 时运行截图验收。'
}

$ErrorActionPreference = 'Stop'
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '../../..')).Path
$previewRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Exe = (Resolve-Path -LiteralPath $Exe).Path
$factorioData = Join-Path (Get-Item -LiteralPath $Exe).Directory.Parent.Parent.FullName 'data'
$version = (Get-Content (Join-Path $factorioData 'base/info.json') -Raw | ConvertFrom-Json).version
if ($version -ne '2.1.28') { throw "需要 Factorio 2.1.28，当前是 $version" }

if (-not [System.IO.Path]::IsPathRooted($RuntimeRoot)) {
  $RuntimeRoot = Join-Path $projectRoot $RuntimeRoot
}
$run = Join-Path $RuntimeRoot ('capture-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
$mods = Join-Path $run 'mods'
$previewMod = Join-Path $mods 'fw-native-preview_0.2.0'
$fixtureMod = Join-Path $mods 'fw-native-preview-fixture_0.1.0'
New-Item -ItemType Directory -Force -Path $mods, $previewMod, $fixtureMod | Out-Null
Copy-Item -LiteralPath (Join-Path $projectRoot 'B-prototype/mods/robotarmy_2.4.28.zip') -Destination $mods
Copy-Item -LiteralPath (Join-Path $previewRoot 'info.json') -Destination $previewMod
Copy-Item -LiteralPath (Join-Path $previewRoot 'data-final-fixes.lua') -Destination $previewMod
Copy-Item -LiteralPath (Join-Path $previewRoot 'graphics') -Destination $previewMod -Recurse
Copy-Item -LiteralPath (Join-Path $previewRoot 'qa/fixture-mod/info.json') -Destination $fixtureMod
Copy-Item -LiteralPath (Join-Path $previewRoot 'qa/fixture-mod/control.lua') -Destination $fixtureMod

$modList = [ordered]@{ mods = @(
  [ordered]@{ name = 'base'; enabled = $true },
  [ordered]@{ name = 'robotarmy'; enabled = $true },
  [ordered]@{ name = 'fw-native-preview'; enabled = $true },
  [ordered]@{ name = 'fw-native-preview-fixture'; enabled = $true }
)}
$modList | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $mods 'mod-list.json') -Encoding utf8
$cfg = "[path]`nread-data=$($factorioData.Replace('\','/'))`nwrite-data=$($run.Replace('\','/'))`n[graphics]`nfull-screen=false`nminimize-on-focus-loss=false`nhalt-rendering-when-minimized=false`n[other]`ncheck-updates=false`n"
Set-Content -LiteralPath (Join-Path $run 'config.ini') -Value $cfg -Encoding utf8
$save = Join-Path $projectRoot 'P-baseline/saves/mother.zip'
$saveCopy = Join-Path $run 'preview-fixture.zip'
Copy-Item -LiteralPath $save -Destination $saveCopy

if (-not ('FwPreviewNativeWindow' -as [type])) {
  $drawingAssembly = [System.Reflection.Assembly]::LoadWithPartialName('System.Drawing').Location
  Add-Type -Path (Join-Path $PSScriptRoot 'NativeWindow.cs') -ReferencedAssemblies $drawingAssembly
}

$args = @('--config',(Join-Path $run 'config.ini'),'--mod-directory',$mods,'--load-game',$saveCopy,'--window-size','1600x1000','--disable-audio')
$proc = Start-Process -FilePath $Exe -WorkingDirectory $run -ArgumentList $args -PassThru -WindowStyle Hidden
$log = Join-Path $run 'factorio-current.log'
$deadline = (Get-Date).AddSeconds(30)
$hwnd = [IntPtr]::Zero
while ((Get-Date) -lt $deadline -and -not $proc.HasExited) {
  Start-Sleep -Milliseconds 500
  $proc.Refresh()
  if ($proc.MainWindowHandle -ne 0) { $hwnd = $proc.MainWindowHandle; break }
  $hwnd = [FwPreviewNativeWindow]::FindForProcess($proc.Id)
  if ($hwnd -ne [IntPtr]::Zero) { break }
}
if ($hwnd -eq [IntPtr]::Zero) {
  Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
  throw "未找到 Factorio 窗口，运行日志：$log"
}

$deadline = (Get-Date).AddSeconds($WaitSeconds)
while ((Get-Date) -lt $deadline -and -not $proc.HasExited) {
  if (Test-Path $log) {
    $logText = Get-Content -LiteralPath $log -Raw -ErrorAction SilentlyContinue
    if ($logText -match 'Sprites loaded' -and $logText -match 'Factorio initialised' -and $logText -match 'Loading map') { break }
  }
  Start-Sleep -Milliseconds 500
}
if (-not (Test-Path $log) -or (Get-Content -LiteralPath $log -Raw) -notmatch 'Sprites loaded') {
  Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
  throw "Factorio 在 $WaitSeconds 秒内未完成贴图加载，运行日志：$log"
}
Start-Sleep -Seconds 3
[FwPreviewNativeWindow]::MoveOffscreen($hwnd, 1600, 1000)
if (-not $OutputImage) { $OutputImage = Join-Path $previewRoot 'qa/gameplay-preview.png' }
$OutputImage = [System.IO.Path]::GetFullPath($OutputImage)
New-Item -ItemType Directory -Force -Path (Split-Path $OutputImage -Parent) | Out-Null
$captured = [FwPreviewNativeWindow]::Capture($hwnd, $OutputImage)
$finalLog = if (Test-Path $log) { Get-Content -LiteralPath $log -Raw } else { '' }
$fixtureFound = $finalLog -match 'fw-native-preview-fixture'
$meta = [ordered]@{
  status = if ($captured) { 'captured' } else { 'capture_failed' }
  image = [System.IO.Path]::GetRelativePath($projectRoot, $OutputImage)
  runtime = [System.IO.Path]::GetFileName($run)
  fixture_mod_logged = $fixtureFound
  log = 'factorio-current.log'
  note = '后台隐藏窗口 PrintWindow 截图，未发送鼠标键盘输入'
}
$meta | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $previewRoot 'qa/gameplay-preview.json') -Encoding utf8
Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
Get-Content -LiteralPath (Join-Path $previewRoot 'qa/gameplay-preview.json')\n