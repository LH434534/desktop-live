$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$rep = New-Object System.Collections.ArrayList
function Add-Rep($s) { [void]$rep.Add($s); Write-Output $s }
$winHome = 'C:\Users\winuser'
$desk = Join-Path $winHome 'Desktop'
Add-Rep "CONFIG_PLASMA3 (tentativa real de emulador Android) - $stamp"
Add-Rep "Contexto: o probe anterior achou VirtualMachinePlatform=Enabled, Hyper-V=Enabled, HypervisorPlatform=Enabled. Por isso esta tentativa e real, nao um palpite."
Add-Rep '--- 1) WSA (Windows Subsystem for Android) ---'
try {
  $job = Start-Job -ScriptBlock { winget install --id MicrosoftCorporationII.WindowsSubsystemForAndroid -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String }
  $done = Wait-Job $job -Timeout 300
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'WSA: TIMEOUT 300s' }
  else {
    $o = Receive-Job $job; Remove-Job $job | Out-Null
    $tail = ($o -split "`r`n" | Where-Object { $_ -match '\S' } | Select-Object -Last 5) -join ' | '
    if ($o -match 'Successfully installed') { Add-Rep 'WSA: OK (instalado)' } else { Add-Rep "WSA: FALHOU - ultimas linhas: $tail" }
  }
} catch { Add-Rep "WSA: ERRO $($_.Exception.Message)" }
Add-Rep '--- 2) BlueStacks ---'
try {
  $search = (winget search BlueStacks --disable-interactivity 2>&1 | Out-String)
  Add-Rep "winget search BlueStacks: $(($search -split "`r`n" | Where-Object { $_ -match 'BlueStacks' } | Select-Object -First 3) -join ' | ')"
} catch { Add-Rep "winget search BlueStacks: ERRO $($_.Exception.Message)" }
try {
  $job = Start-Job -ScriptBlock { winget install --id BlueStacks.BlueStacks -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String }
  $done = Wait-Job $job -Timeout 600
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'BlueStacks: TIMEOUT 600s' }
  else {
    $o = Receive-Job $job; Remove-Job $job | Out-Null
    $tail = ($o -split "`r`n" | Where-Object { $_ -match '\S' } | Select-Object -Last 5) -join ' | '
    if ($o -match 'Successfully installed') { Add-Rep 'BlueStacks: OK (instalado)' } else { Add-Rep "BlueStacks: FALHOU - ultimas linhas: $tail" }
  }
} catch { Add-Rep "BlueStacks: ERRO $($_.Exception.Message)" }
Add-Rep '--- 3) TESTE DE ABERTURA DO BLUESTACKS ---'
$bsExe = Get-ChildItem -Path 'C:\Program Files\BlueStacks_nxt' -Filter 'HD-Player.exe' -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $bsExe) { $bsExe = Get-ChildItem -Path 'C:\Program Files (x86)\BlueStacks' -Filter 'HD-Player.exe' -ErrorAction SilentlyContinue | Select-Object -First 1 }
if ($bsExe) {
  Add-Rep "BlueStacks exe: $($bsExe.FullName)"
  try {
    Start-Process $bsExe.FullName -ErrorAction Stop
    Start-Sleep -Seconds 60
    $p = Get-Process -Name 'HD-Player' -ErrorAction SilentlyContinue
    Add-Rep "BlueStacks processo HD-Player apos 60s: $(if ($p) { 'RODANDO (id ' + $p.Id + ')' } else { 'NAO ESTA RODANDO - emulador nao abriu (virtualizacao aninhada provavelmente indisponivel de fato)' })"
    if ($p) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue; Add-Rep 'BlueStacks: processo de teste encerrado' }
  } catch { Add-Rep "BlueStacks abertura: ERRO $($_.Exception.Message)" }
} else { Add-Rep 'BlueStacks exe nao encontrado - abertura nao testada' }
Add-Rep '--- FIM CONFIG_PLASMA3 ---'
$reportText = ($rep -join "`r`n")
Set-Content -Path "$desk\CONFIG_PLASMA3.txt" -Value $reportText -Encoding UTF8
if ($env:GITHUB_WORKSPACE) { Set-Location $env:GITHUB_WORKSPACE }
Set-Content -Path 'CONFIG_PLASMA3.txt' -Value $reportText -Encoding UTF8
git config user.name 'config-plasma'
git config user.email 'config-plasma@localhost'
git add CONFIG_PLASMA3.txt
git commit -m "config plasma3 emulador $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
Add-Rep "publicacao CONFIG_PLASMA3.txt: push rc=$LASTEXITCODE"
exit 0
