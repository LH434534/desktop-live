$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$rep = New-Object System.Collections.ArrayList
function Add-Rep($s) { [void]$rep.Add($s); Write-Output $s }
$winHome = 'C:\Users\winuser'
$desk = Join-Path $winHome 'Desktop'
Add-Rep "CONFIG_PLASMA2 (correcao adb + prova Hyper-V) - $stamp"
Add-Rep '--- 1) LOCALIZAR adb.exe ---'
$adbPath = $null
$candidates = @(
  "$env:LOCALAPPDATA\Microsoft\WinGet\Packages",
  'C:\Program Files\platform-tools',
  'C:\Program Files (x86)\platform-tools',
  'C:\ProgramData\chocolatey\lib',
  "$env:ProgramFiles\Android"
)
foreach ($c in $candidates) {
  if (Test-Path $c) {
    $f = Get-ChildItem -Path $c -Filter 'adb.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($f) { $adbPath = $f.FullName; break }
  }
}
Add-Rep "adb.exe encontrado: $(if ($adbPath) { $adbPath } else { 'NAO ENCONTRADO' })"
if ($adbPath) {
  $dir = Split-Path $adbPath -Parent
  try {
    $mp = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    if ($mp -notlike "*$dir*") { [Environment]::SetEnvironmentVariable('Path', "$mp;$dir", 'Machine'); Add-Rep "PATH da maquina: diretorio do adb adicionado ($dir)" } else { Add-Rep 'PATH da maquina: diretorio do adb ja estava la' }
  } catch { Add-Rep "PATH maquina: ERRO $($_.Exception.Message)" }
  $env:Path += ";$dir"
  try { $v = (adb version 2>&1 | Out-String).Trim(); Add-Rep "adb version (sessao atual): $v" } catch { Add-Rep "adb version: ERRO $($_.Exception.Message)" }
  try {
    $tmp = Join-Path $env:TEMP 'adb_fresh.txt'
    Start-Process pwsh -ArgumentList '-NoProfile','-Command','adb version' -Wait -NoNewWindow -RedirectStandardOutput $tmp -ErrorAction Stop
    $fresh = (Get-Content $tmp -ErrorAction SilentlyContinue | Out-String).Trim()
    Add-Rep "adb version (nova sessao pwsh): $(if ($fresh) { $fresh } else { 'sem saida' })"
  } catch { Add-Rep "adb nova sessao: ERRO $($_.Exception.Message)" }
  try {
    Set-Content -Path "$desk\ADB_AQUI.bat" -Value "@echo off`r`nset PATH=%PATH%;$dir`r`nstart cmd /k adb version" -Encoding ASCII
    Add-Rep 'atalho Desktop\ADB_AQUI.bat: OK (abre prompt com adb no PATH)'
  } catch { Add-Rep "ADB_AQUI.bat: ERRO $($_.Exception.Message)" }
} else {
  Add-Rep 'adb: winget diz Google.PlatformTools presente, mas adb.exe nao foi achado nos locais procurados. Reinstalar via winget pode resolver.'
}
Add-Rep '--- 2) PROVA HYPER-V / VIRTUAL MACHINE PLATFORM ---'
foreach ($feat in @('VirtualMachinePlatform', 'Microsoft-Hyper-V-All', 'Microsoft-Hyper-V', 'HypervisorPlatform')) {
  try {
    $st = (Get-WindowsOptionalFeature -Online -FeatureName $feat -ErrorAction Stop).State
    Add-Rep "feature $feat : $st"
  } catch { Add-Rep "feature $feat : erro/indisponivel ($($_.Exception.Message))" }
}
Add-Rep 'Conclusao WSA: ligar Hyper-V/VirtualMachinePlatform exige reiniciar o Windows, o que mataria esta sessao do runner (e o proximo boot comeca do zero, sem o recurso). Por isso WSA/BlueStacks nao sao viaveis neste Windows do GitHub.'
Add-Rep '--- FIM CONFIG_PLASMA2 ---'
$reportText = ($rep -join "`r`n")
Set-Content -Path "$desk\CONFIG_PLASMA2.txt" -Value $reportText -Encoding UTF8
if ($env:GITHUB_WORKSPACE) { Set-Location $env:GITHUB_WORKSPACE }
Set-Content -Path 'CONFIG_PLASMA2.txt' -Value $reportText -Encoding UTF8
git config user.name 'config-plasma'
git config user.email 'config-plasma@localhost'
git add CONFIG_PLASMA2.txt
git commit -m "config plasma2 adb $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
Add-Rep "publicacao CONFIG_PLASMA2.txt: push rc=$LASTEXITCODE"
exit 0
