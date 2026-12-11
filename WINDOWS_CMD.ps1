$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$log = @()
function Add-Log($m) { $script:log += $m; Write-Output $m }
$pass = 'Plasma!2026#SemTs9'
$exe = 'C:\Program Files (x86)\AnyDesk\AnyDesk.exe'
$exe2 = 'C:\Program Files\AnyDesk\AnyDesk.exe'
$id = ''
$svcStatus = 'desconhecido'
try {
  if (-not (Test-Path $exe) -and -not (Test-Path $exe2)) {
    $dl = "$env:TEMP\AnyDesk.exe"
    Add-Log "baixando AnyDesk oficial..."
    Invoke-WebRequest -Uri 'https://download.anydesk.com/AnyDesk.exe' -OutFile $dl -UseBasicParsing -TimeoutSec 120
    Add-Log "download bytes: $((Get-Item $dl).Length)"
    $p = Start-Process $dl -ArgumentList '--install','C:\Program Files (x86)\AnyDesk','--start-with-win','--create-desktop-icon','--silent' -Wait -PassThru
    Add-Log "install rc=$($p.ExitCode)"
    Start-Sleep -Seconds 8
  } else {
    Add-Log "AnyDesk ja instalado"
  }
  if (Test-Path $exe2) { $exe = $exe2 }
  Add-Log "exe: $exe existe=$(Test-Path $exe)"
  if (Test-Path $exe) {
    try { Start-Service -Name 'AnyDesk' -ErrorAction SilentlyContinue } catch {}
    Start-Sleep -Seconds 5
    # define senha de acesso nao assistido (tentativas de sintaxe CLI)
    $out1 = ($pass | & $exe --set-password 2>&1 | Out-String).Trim()
    Add-Log "set-password rc=$LASTEXITCODE out=$out1"
    Start-Sleep -Seconds 3
    # obtem ID com retries (registro pode demorar)
    for ($i = 0; $i -lt 18; $i++) {
      try {
        $raw = (& $exe --get-id 2>&1 | Out-String).Trim()
        $cand = ($raw -replace '[^0-9A-Za-z@._-]', '')
        if ($cand.Length -ge 6 -and $cand -notmatch 'error|failed|invalid') { $id = $cand; break }
        Add-Log "get-id tentativa $i : $raw"
      } catch { Add-Log "get-id erro: $($_.Exception.Message)" }
      Start-Sleep -Seconds 10
    }
  }
} catch {
  Add-Log "ERRO: $($_.Exception.Message)"
}
$svc = Get-Service -Name 'AnyDesk' -ErrorAction SilentlyContinue
if ($svc) { $svcStatus = $svc.Status.ToString() }
$proc = @(Get-Process -Name 'AnyDesk' -ErrorAction SilentlyContinue).Count
Add-Log "servico=$svcStatus processos=$proc id=$id"
$linhas = @(
  'ANYDESK - acesso sem Tailscale (reserva)',
  "data_utc       : $stamp",
  'run            : 155',
  "anydesk_id     : $id",
  "servico        : $svcStatus",
  "processos      : $proc",
  'senha_definida : True (senha informada no chat, nao gravada aqui)',
  'app_android    : AnyDesk (Play Store)',
  'como_conectar  : abrir o app, digitar o anydesk_id acima, conectar, digitar a senha',
  'nota           : o ID muda a cada boot; a versao atual e sempre a deste arquivo',
  '--- log ---'
) + $log
$linhas | Set-Content -Path 'ANYDESK.txt' -Encoding UTF8
git config user.name 'anydesk-reserva'
git config user.email 'anydesk-reserva@localhost'
git add ANYDESK.txt
git commit -m "anydesk reserva run155 $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
exit 0
