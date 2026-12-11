# Evidencia Caio humano v2 + vigia (ASCII puro)
$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$base = 'C:\Users\winuser\Documents\Caio-Humano'
$procs = @(Get-CimInstance Win32_Process -Filter "Name like 'python%'" -ErrorAction SilentlyContinue |
  Where-Object { $_.CommandLine -match 'caio_humano' })
$vigia = @(Get-CimInstance Win32_Process -Filter "Name like 'python%'" -ErrorAction SilentlyContinue |
  Where-Object { $_.CommandLine -match 'vigia' })
$diario = if (Test-Path "$base\diario.txt") { Get-Content "$base\diario.txt" -Tail 10 } else { @('sem diario') }
$aprendido = if (Test-Path "$base\aprendido.txt") { Get-Content "$base\aprendido.txt" } else { @('nada ainda') }
$status = if (Test-Path "$base\status.txt") { Get-Content "$base\status.txt" } else { @('sem status') }
$linhas = @(
  'CAIO HUMANO v2 - usa apps, joga ao extremo, nao-explicito',
  "data_utc : $stamp",
  "processo : $(if ($procs.Count -gt 0) { 'rodando pid ' + ($procs.ProcessId -join ',') } else { 'NAO encontrado' })",
  "vigia    : $(if ($vigia.Count -gt 0) { 'rodando pid ' + ($vigia.ProcessId -join ',') } else { 'nao encontrado' })",
  '--- status ---'
) + $status + @('--- apps/jogos que ja usou ---') + $aprendido +
  @('--- diario (ultimas linhas) ---') + $diario
$linhas | Set-Content -Path CAIO.txt -Encoding UTF8
try {
  git config user.name "conectar-windows"
  git config user.email "conectar-windows@localhost"
  git add CAIO.txt
  git commit -m "caio evidencia $stamp" 2>&1 | Out-Null
  for ($i=0; $i -lt 5; $i++) {
    git pull --rebase -X theirs origin main 2>&1 | Out-Null
    git push origin HEAD:main 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) { break }
    Start-Sleep -Seconds 3
  }
} catch {}
exit 0
