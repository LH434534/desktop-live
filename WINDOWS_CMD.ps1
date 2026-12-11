
# Caio visivel na sessao console (a que RustDesk/AnyDesk mostram)
$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$base = 'C:\Users\winuser\Documents\Caio-Humano'
# diario parado desde 17:08 = processo travado; reinicia o Caio
Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object { $_.CommandLine -like '*caio_humano*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Start-Sleep -Seconds 2
Remove-Item "$base\caio*.lock" -Force -ErrorAction SilentlyContinue
$py = (Get-Command python -ErrorAction SilentlyContinue).Source
$pyw = $py -replace 'python\.exe','pythonw.exe'
if (-not (Test-Path $pyw)) { $pyw = $py }
Start-Process -FilePath $pyw -ArgumentList ('"' + $base + '\caio_humano.py"') -WorkingDirectory $base
Start-Sleep -Seconds 40
# janela impossivel de nao ver na sessao console
$aviso = "$base\CAIO-ESTA-AQUI.txt"
[System.IO.File]::WriteAllText($aviso, "CAIO HUMANO AO VIVO NESTA TELA`r`nEle ve a tela, decide sozinho e age a cada poucos segundos.`r`nDiario dele: $base\diario.txt`r`n")
Start-Process notepad.exe -ArgumentList $aviso -WindowStyle Maximized
Start-Sleep -Seconds 5
$procs = Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object { $_.CommandLine -like '*caio_humano*' }
$diario = ''
if (Test-Path "$base\diario.txt") { $diario = (Get-Content "$base\diario.txt" -Tail 16) -join "`n" }
$sessoes = (qwinsta 2>&1) -join "`n"
$linhas = @('CAIO VISIVEL - sessao console, a que RustDesk/AnyDesk mostram', "data_utc : $stamp", '--- sessoes ---', $sessoes)
foreach ($pr in $procs) { $linhas += "caio pid $($pr.ProcessId) sessao $($pr.SessionId)" }
$linhas += 'nota: winuser nao esta logado; quem entra por RDP winuser ve outra sessao vazia. RustDesk/AnyDesk mostram esta sessao console onde o Caio age.'
$linhas += '--- diario ---'; $linhas += $diario
try {
  Set-Location $env:GITHUB_WORKSPACE
  [System.IO.File]::WriteAllLines('CAIO.txt', [string[]]$linhas, (New-Object System.Text.UTF8Encoding($false)))
  git add -f CAIO.txt 2>&1 | Out-Null
  git commit -m "caio visivel console $stamp" 2>&1 | Out-Null
  for ($i = 1; $i -le 5; $i++) { git pull --rebase -X theirs origin main 2>&1 | Out-Null; git push origin HEAD:main 2>&1 | Out-Null; if ($LASTEXITCODE -eq 0) { break }; Start-Sleep -Seconds ($i * 2) }
} catch {}
exit 0
