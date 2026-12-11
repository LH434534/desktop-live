# Diagnostico + relanca Caio humano (ASCII puro)
$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$base = 'C:\Users\winuser\Documents\Caio-Humano'
$log = @("diag $stamp", "base existe: $(Test-Path $base)")
if (Test-Path $base) { $log += "arquivos: $((Get-ChildItem $base -ErrorAction SilentlyContinue).Name -join ', ')" }
$py = (Get-Command python -ErrorAction SilentlyContinue).Source
$pyw = if ($py) { $py -replace 'python\.exe$', 'pythonw.exe' } else { '' }
$log += "python: $py"
$log += "pythonw existe: $(if ($pyw) { Test-Path $pyw } else { $false })"
$env:CAIO_HOME = $base
if ($py -and (Test-Path "$base\caio_humano.py")) {
  $env:CAIO_TEST = '1'
  $saida = & $py "$base\caio_humano.py" 2>&1 | Select-Object -First 15
  $log += '--- teste foreground ---'
  $log += $saida
  Remove-Item Env:CAIO_TEST -ErrorAction SilentlyContinue
  Remove-Item "$base\caio.lock" -Force -ErrorAction SilentlyContinue
  $exe = if ($pyw -and (Test-Path $pyw)) { $pyw } else { $py }
  $p = Start-Process $exe -ArgumentList "`"$base\caio_humano.py`"" -WindowStyle Hidden -PassThru
  $log += "lancado pid $($p.Id) via $exe"
  Start-Sleep -Seconds 25
  $log += "vivo apos 25s: $(-not $p.HasExited)"
}
$procs = @(Get-CimInstance Win32_Process -Filter "Name like 'python%'" -ErrorAction SilentlyContinue |
  Where-Object { $_.CommandLine -match 'caio_humano' })
$diario = if (Test-Path "$base\diario.txt") { Get-Content "$base\diario.txt" -Tail 10 } else { @('sem diario') }
$aprendido = if (Test-Path "$base\aprendido.txt") { Get-Content "$base\aprendido.txt" } else { @('nada ainda') }
$linhas = @(
  'CAIO HUMANO v2 - usa apps, joga ao extremo, nao-explicito',
  "data_utc : $stamp",
  "processo : $(if ($procs.Count -gt 0) { 'rodando pid ' + ($procs.ProcessId -join ',') } else { 'NAO encontrado' })",
  '--- diagnostico ---'
) + $log + @('--- apps/jogos que ja usou ---') + $aprendido +
  @('--- diario (ultimas linhas) ---') + $diario
$linhas | Set-Content -Path CAIO.txt -Encoding UTF8
try {
  git config user.name "conectar-windows"
  git config user.email "conectar-windows@localhost"
  git add CAIO.txt
  git commit -m "caio relanca $stamp" 2>&1 | Out-Null
  for ($i=0; $i -lt 5; $i++) {
    git pull --rebase -X theirs origin main 2>&1 | Out-Null
    git push origin HEAD:main 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) { break }
    Start-Sleep -Seconds 3
  }
} catch {}
exit 0
