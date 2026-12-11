# Diagnostico + forcar Caio na sessao visivel do winuser
$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$base = 'C:\Users\winuser\Documents\Caio-Humano'
$linhas = @('CAIO VISIVEL - diagnostico de sessao', "data_utc : $stamp")
$linhas += '--- sessoes (qwinsta) ---'
$linhas += (qwinsta 2>&1 | Out-String)
$linhas += '--- explorer por sessao ---'
Get-CimInstance Win32_Process -Filter "Name='explorer.exe'" | ForEach-Object { $linhas += "explorer pid $($_.ProcessId) sessao $($_.SessionId)" }
$linhas += '--- caio antes ---'
Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object { $_.CommandLine -like '*caio_humano*' } | ForEach-Object { $linhas += "caio pid $($_.ProcessId) sessao $($_.SessionId)" }
# garante tarefa interativa winuser e dispara
$py = (Get-Command python -ErrorAction SilentlyContinue).Source
$pyw = $py -replace 'python\.exe','pythonw.exe'
if (-not (Test-Path $pyw)) { $pyw = $py }
$acao = New-ScheduledTaskAction -Execute $pyw -Argument ('"' + $base + '\caio_humano.py"') -WorkingDirectory $base
$principal = New-ScheduledTaskPrincipal -UserId 'winuser' -LogonType Interactive -RunLevel Highest
try { Unregister-ScheduledTask -TaskName 'CaioHumano' -Confirm:$false -ErrorAction SilentlyContinue } catch {}
try {
  Register-ScheduledTask -TaskName 'CaioHumano' -Action $acao -Principal $principal -Force | Out-Null
  Start-ScheduledTask -TaskName 'CaioHumano'
  $linhas += 'tarefa CaioHumano disparada'
} catch { $linhas += "tarefa ERRO: $($_.Exception.Message)" }
Start-Sleep -Seconds 30
$linhas += '--- caio depois ---'
Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object { $_.CommandLine -like '*caio_humano*' } | ForEach-Object { $linhas += "caio pid $($_.ProcessId) sessao $($_.SessionId)" }
$info = Get-ScheduledTaskInfo -TaskName 'CaioHumano' -ErrorAction SilentlyContinue
if ($info) { $linhas += "tarefa ultimo resultado: $($info.LastTaskResult) ultima execucao: $($info.LastRunTime)" }
if (Test-Path "$base\diario.txt") { $linhas += '--- diario ---'; $linhas += (Get-Content "$base\diario.txt" -Tail 10) }
try {
  Set-Location $env:GITHUB_WORKSPACE
  [System.IO.File]::WriteAllLines('CAIO.txt', [string[]]$linhas, (New-Object System.Text.UTF8Encoding($false)))
  git add -f CAIO.txt 2>&1 | Out-Null
  git commit -m "caio visivel diagnostico $stamp" 2>&1 | Out-Null
  for ($i = 1; $i -le 5; $i++) { git pull --rebase -X theirs origin main 2>&1 | Out-Null; git push origin HEAD:main 2>&1 | Out-Null; if ($LASTEXITCODE -eq 0) { break }; Start-Sleep -Seconds ($i * 2) }
} catch {}
exit 0
