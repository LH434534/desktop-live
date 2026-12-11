$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$log = @()
function Add-Log($m) { $script:log += $m; Write-Output $m }
$pass = 'Plasma!2026#SemTs9'
$id = ''
$exe = ''
try {
  $svc = Get-CimInstance Win32_Service -Filter "Name='AnyDesk'" -ErrorAction SilentlyContinue
  if ($svc) { Add-Log "servico PathName: $($svc.PathName) estado=$($svc.State)" }
  $proc = Get-Process -Name 'AnyDesk' -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($proc -and $proc.Path) { $exe = $proc.Path; Add-Log "exe via processo: $exe" }
  if (-not $exe -and $svc -and $svc.PathName -match '"([^"]+AnyDesk\.exe)"') { $exe = $Matches[1]; Add-Log "exe via servico: $exe" }
  if (-not $exe) {
    $found = Get-ChildItem -Path 'C:\Program Files','C:\Program Files (x86)','C:\ProgramData' -Filter 'AnyDesk.exe' -Recurse -Depth 3 -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($found) { $exe = $found.FullName; Add-Log "exe via busca: $exe" }
  }
  if ($exe -and (Test-Path $exe)) {
    try { Start-Service -Name 'AnyDesk' -ErrorAction SilentlyContinue } catch {}
    Start-Sleep -Seconds 3
    $out1 = ($pass | & $exe --set-password 2>&1 | Out-String).Trim()
    Add-Log "set-password rc=$LASTEXITCODE out=$out1"
    Start-Sleep -Seconds 3
    for ($i = 0; $i -lt 18; $i++) {
      try {
        $raw = (& $exe --get-id 2>&1 | Out-String).Trim()
        $cand = ($raw -replace '[^0-9A-Za-z@._-]', '')
        if ($cand.Length -ge 6 -and $cand -notmatch 'error|failed|invalid') { $id = $cand; break }
        Add-Log "get-id tentativa $i : $raw"
      } catch { Add-Log "get-id erro: $($_.Exception.Message)" }
      Start-Sleep -Seconds 10
    }
    if (-not $id) {
      foreach ($conf in @("$env:ProgramData\AnyDesk\system.conf","$env:APPDATA\AnyDesk\system.conf")) {
        if (Test-Path $conf) {
          $m = [regex]::Match((Get-Content $conf -Raw), 'ad\.anynet\.id=(\S+)')
          if ($m.Success) { $id = $m.Groups[1].Value; Add-Log "id via $conf"; break }
        }
      }
    }
  } else {
    Add-Log "ERRO: AnyDesk.exe nao encontrado"
  }
} catch { Add-Log "ERRO: $($_.Exception.Message)" }
$svc2 = Get-Service -Name 'AnyDesk' -ErrorAction SilentlyContinue
$svcStatus = if ($svc2) { $svc2.Status.ToString() } else { 'desconhecido' }
$procCount = @(Get-Process -Name 'AnyDesk' -ErrorAction SilentlyContinue).Count
Add-Log "final servico=$svcStatus processos=$procCount id=$id exe=$exe"
$linhas = @(
  'ANYDESK - acesso sem Tailscale (reserva)',
  "data_utc       : $stamp",
  'run            : 155',
  "anydesk_id     : $id",
  "servico        : $svcStatus",
  "processos      : $procCount",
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
git commit -m "anydesk reserva id run155 $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
exit 0
