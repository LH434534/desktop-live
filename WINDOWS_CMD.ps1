$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$rep = New-Object System.Collections.ArrayList
function Add-Rep($s) { [void]$rep.Add($s); Write-Output $s }
$winHome = 'C:\Users\winuser'
$desk = Join-Path $winHome 'Desktop'
Add-Rep "CONFIG_PLASMA4 (BlueStacks com ID correto) - $stamp"
Add-Rep "Correcao: o winget search achou o ID certo BlueStack.BlueStacks (singular). A tentativa anterior usou BlueStacks.BlueStacks e falhou por ID errado."
Add-Rep '--- 1) INSTALAR BlueStacks ---'
try {
  $job = Start-Job -ScriptBlock { winget install --id BlueStack.BlueStacks -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String }
  $done = Wait-Job $job -Timeout 600
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'BlueStacks: TIMEOUT 600s' }
  else {
    $o = Receive-Job $job; Remove-Job $job | Out-Null
    $tail = ($o -split "`r`n" | Where-Object { $_ -match '\S' } | Select-Object -Last 5) -join ' | '
    if ($o -match 'Successfully installed') { Add-Rep 'BlueStacks: OK (instalado)' } else { Add-Rep "BlueStacks: FALHOU - ultimas linhas: $tail" }
  }
} catch { Add-Rep "BlueStacks: ERRO $($_.Exception.Message)" }
try { $l = winget list --id BlueStack.BlueStacks --disable-interactivity 2>&1 | Out-String; Add-Rep "winget list BlueStack.BlueStacks: $(if ($l -match 'BlueStack') { 'presente' } else { 'ausente' })" } catch { Add-Rep "winget list: ERRO $($_.Exception.Message)" }
Add-Rep '--- 2) TESTE DE ABERTURA ---'
$bsExe = $null
foreach ($dir in @('C:\Program Files\BlueStacks_nxt', 'C:\Program Files (x86)\BlueStacks', 'C:\Program Files\BlueStacks')) {
  if (Test-Path $dir) { $f = Get-ChildItem -Path $dir -Filter 'HD-Player.exe' -ErrorAction SilentlyContinue | Select-Object -First 1; if ($f) { $bsExe = $f; break } }
}
if ($bsExe) {
  Add-Rep "BlueStacks exe: $($bsExe.FullName)"
  try {
    Start-Process $bsExe.FullName -ErrorAction Stop
    Start-Sleep -Seconds 90
    $p = Get-Process -Name 'HD-Player' -ErrorAction SilentlyContinue
    Add-Rep "BlueStacks HD-Player apos 90s: $(if ($p) { 'RODANDO (id ' + $p.Id + ') - emulador abriu' } else { 'NAO ESTA RODANDO - emulador nao abriu' })"
    if ($p) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue; Add-Rep 'BlueStacks: processo de teste encerrado' }
  } catch { Add-Rep "BlueStacks abertura: ERRO $($_.Exception.Message)" }
} else { Add-Rep 'BlueStacks exe (HD-Player.exe) nao encontrado - abertura nao testada' }
Add-Rep '--- FIM CONFIG_PLASMA4 ---'
$reportText = ($rep -join "`r`n")
Set-Content -Path "$desk\CONFIG_PLASMA4.txt" -Value $reportText -Encoding UTF8
if ($env:GITHUB_WORKSPACE) { Set-Location $env:GITHUB_WORKSPACE }
Set-Content -Path 'CONFIG_PLASMA4.txt' -Value $reportText -Encoding UTF8
git config user.name 'config-plasma'
git config user.email 'config-plasma@localhost'
git add CONFIG_PLASMA4.txt
git commit -m "config plasma4 bluestacks $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
Add-Rep "publicacao CONFIG_PLASMA4.txt: push rc=$LASTEXITCODE"
exit 0
