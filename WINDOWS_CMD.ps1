$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$rep = New-Object System.Collections.ArrayList
function Add-Rep($s) { [void]$rep.Add($s); Write-Output $s }
$rdPass = 'Plasma!2026#SemTs9'
$winHome = 'C:\Users\winuser'
$desk = Join-Path $winHome 'Desktop'
New-Item -ItemType Directory -Force -Path $desk | Out-Null
Add-Rep "RUSTDESK - acesso sem Tailscale - $stamp"
Add-Rep "run: $env:GITHUB_RUN_NUMBER"
Add-Rep "usuario_execucao: $env:USERNAME"

function Invoke-ExeTimeout($exe, $argList, $timeoutSec) {
  $job = Start-Job -ScriptBlock { param($e, $a) & $e @a 2>&1 | Out-String } -ArgumentList $exe, $argList
  $done = Wait-Job $job -Timeout $timeoutSec
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; return @{ ok = $false; out = 'TIMEOUT' } }
  $out = Receive-Job $job; Remove-Job $job | Out-Null
  return @{ ok = $true; out = ($out | Out-String) }
}

function Find-RustDesk {
  foreach ($p in @("$env:ProgramFiles\RustDesk\RustDesk.exe", "$env:ProgramFiles\RustDesk\rustdesk.exe", "${env:ProgramFiles(x86)}\RustDesk\RustDesk.exe")) {
    if (Test-Path $p) { return $p }
  }
  foreach ($root in @($env:ProgramFiles, ${env:ProgramFiles(x86)}, "$env:LOCALAPPDATA\Programs", $env:LOCALAPPDATA)) {
    $f = Get-ChildItem $root -Filter 'RustDesk.exe' -Recurse -Depth 3 -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($f) { return $f.FullName }
  }
  return $null
}

function Get-RustDeskId($exe) {
  if ($exe) {
    $r = Invoke-ExeTimeout $exe @('--get-id') 30
    $m = [regex]::Match($r.out, '\d{6,}')
    if ($m.Success) { return $m.Value }
    Add-Rep "get-id saida: $($r.out.Trim())"
  }
  $tomls = @(
    "$env:APPDATA\RustDesk\config\RustDesk.toml",
    'C:\Users\winuser\AppData\Roaming\RustDesk\config\RustDesk.toml',
    'C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config\RustDesk.toml'
  )
  foreach ($t in $tomls) {
    if (Test-Path $t) {
      $c = Get-Content $t -Raw -ErrorAction SilentlyContinue
      $m = [regex]::Match($c, "id\s*=\s*'(\d+)'")
      if ($m.Success) { Add-Rep "id via toml: $t"; return $m.Groups[1].Value }
    }
  }
  return ''
}

Add-Rep '--- 1) WINGET SEARCH / INSTALL ---'
try {
  $search = winget search RustDesk --disable-interactivity 2>&1 | Out-String
  foreach ($line in (($search -split "`r?`n") | Where-Object { $_ -match '\S' } | Select-Object -Last 12)) { Add-Rep "search: $($line.Trim())" }
} catch { Add-Rep "winget search ERRO: $($_.Exception.Message)" }

$exe = Find-RustDesk
if ($exe) { Add-Rep "rustdesk ja instalado: $exe" }
else {
  Add-Rep 'winget RustDesk.RustDesk : instalando (limite 300s)...'
  $job = Start-Job -ScriptBlock { winget install --id RustDesk.RustDesk -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String }
  $done = Wait-Job $job -Timeout 300
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'winget RustDesk: TIMEOUT 300s' }
  else { $o = Receive-Job $job; Remove-Job $job | Out-Null; Add-Rep "winget RustDesk: $(if ($o -match 'Successfully installed') { 'OK' } else { 'FALHOU/INCONCLUSIVO' })"; foreach ($line in (($o -split "`r?`n") | Where-Object { $_ -match '\S' } | Select-Object -Last 12)) { Add-Rep "winget_out: $($line.Trim())" } }
  $exe = Find-RustDesk
}
if (-not $exe) {
  Add-Rep '--- 1b) DOWNLOAD DIRETO GITHUB RUSTDESK ---'
  try {
    $rel = Invoke-RestMethod -Uri 'https://api.github.com/repos/rustdesk/rustdesk/releases/latest' -Headers @{ 'User-Agent' = 'config-rustdesk' } -TimeoutSec 60
    Add-Rep "release: $($rel.tag_name)"
    $asset = $rel.assets | Where-Object { $_.name -match 'x86_64\.msi$' } | Select-Object -First 1
    if (-not $asset) { $asset = $rel.assets | Where-Object { $_.name -match 'x86_64\.exe$' -and $_.name -notmatch 'sciter' } | Select-Object -First 1 }
    Add-Rep "asset: $($asset.name)"
    if ($asset) {
      $dl = Join-Path $env:TEMP $asset.name
      Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $dl -UseBasicParsing -TimeoutSec 300
      Add-Rep "download bytes: $((Get-Item $dl).Length)"
      if ($dl -match '\.msi$') {
        $proc = Start-Process 'msiexec.exe' -ArgumentList @('/i', $dl, '/qn', '/norestart') -Wait -PassThru
        Add-Rep "msiexec rc: $($proc.ExitCode)"
      } else {
        $proc = Start-Process $dl -ArgumentList @('--silent-install') -Wait -PassThru
        Add-Rep "silent-install rc: $($proc.ExitCode)"
      }
      Start-Sleep -Seconds 8
      $exe = Find-RustDesk
    }
  } catch { Add-Rep "download direto ERRO: $($_.Exception.Message)" }
}
Add-Rep "rustdesk_exe: $exe"
if ($exe) {
  $ver = (Get-Item $exe).VersionInfo.FileVersion
  Add-Rep "rustdesk_versao: $ver"
  $h = Invoke-ExeTimeout $exe @('--help') 15
  $first = (($h.out -split "`r?`n") | Where-Object { $_ -match '\S' } | Select-Object -First 3) -join ' | '
  Add-Rep "rustdesk_help_ok: $($h.ok) primeiras_linhas: $first"
}

Add-Rep '--- 2) SERVICO ---'
$svc = Get-Service -Name 'RustDesk' -ErrorAction SilentlyContinue
if (-not $svc -and $exe) {
  Add-Rep 'servico RustDesk ausente, tentando --install-service'
  $r = Invoke-ExeTimeout $exe @('--install-service') 60
  Add-Rep "install-service ok=$($r.ok) saida: $($r.out.Trim())"
  Start-Sleep -Seconds 5
  $svc = Get-Service -Name 'RustDesk' -ErrorAction SilentlyContinue
}
if ($svc) {
  try { Set-Service -Name 'RustDesk' -StartupType Automatic -ErrorAction Stop } catch { Add-Rep "set-service ERRO: $($_.Exception.Message)" }
  try { Start-Service -Name 'RustDesk' -ErrorAction Stop } catch { Add-Rep "start-service: $($_.Exception.Message)" }
  Start-Sleep -Seconds 5
  $svc = Get-Service -Name 'RustDesk' -ErrorAction SilentlyContinue
  Add-Rep "servico: $($svc.Name) status=$($svc.Status) start=$($svc.StartType)"
} else { Add-Rep 'servico: NAO ENCONTRADO' }

Add-Rep '--- 3) FIREWALL ---'
if ($exe) {
  try {
    $rule = Get-NetFirewallRule -DisplayName 'RustDesk' -ErrorAction SilentlyContinue
    if (-not $rule) {
      New-NetFirewallRule -DisplayName 'RustDesk' -Direction Inbound -Program $exe -Action Allow -Profile Any | Out-Null
      Add-Rep 'firewall: regra RustDesk criada'
    } else { Add-Rep 'firewall: regra RustDesk ja existia' }
  } catch { Add-Rep "firewall ERRO: $($_.Exception.Message)" }
}

Add-Rep '--- 4) SENHA PERMANENTE + OPCOES ---'
$passOk = $false
if ($exe) {
  $r = Invoke-ExeTimeout $exe @('--password', $rdPass) 60
  Add-Rep "password ok=$($r.ok) saida: $($r.out.Trim())"
  if ($r.ok) { $passOk = $true }
  $r1 = Invoke-ExeTimeout $exe @('--option', 'approve-mode', 'password') 30
  Add-Rep "option approve-mode ok=$($r1.ok) saida: $($r1.out.Trim())"
  $r2 = Invoke-ExeTimeout $exe @('--option', 'verification-method', 'use-permanent-password') 30
  Add-Rep "option verification-method ok=$($r2.ok) saida: $($r2.out.Trim())"
  try {
    Restart-Service -Name 'RustDesk' -Force -ErrorAction Stop
    Add-Rep 'servico reiniciado apos senha'
  } catch { Add-Rep "restart-service: $($_.Exception.Message)" }
  Start-Sleep -Seconds 8
}

Add-Rep '--- 5) ID + VERIFICACAO ---'
$rdId = ''
for ($i = 0; $i -lt 6; $i++) {
  $rdId = Get-RustDeskId $exe
  if ($rdId -match '^\d+$') { break }
  Start-Sleep -Seconds 10
}
$svc = Get-Service -Name 'RustDesk' -ErrorAction SilentlyContinue
$svcStatus = if ($svc) { $svc.Status } else { 'ausente' }
Add-Rep "rustdesk_id: $rdId"
Add-Rep "servico_status_final: $svcStatus"
Add-Rep "senha_definida: $passOk"

$anyId = ''
if (-not ($rdId -match '^\d+$') -or $svcStatus -ne 'Running') {
  Add-Rep '--- 6) RESERVA ANYDESK (RustDesk falhou) ---'
  try {
    $search = winget search AnyDesk --disable-interactivity 2>&1 | Out-String
    foreach ($line in ($search -split "`r?`n")) { if ($line -match 'AnyDesk') { Add-Rep "search: $($line.Trim())" } }
  } catch {}
  $job = Start-Job -ScriptBlock { winget install --id AnyDesk.AnyDesk -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String }
  $done = Wait-Job $job -Timeout 300
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'winget AnyDesk: TIMEOUT 300s' }
  else { $o = Receive-Job $job; Remove-Job $job | Out-Null; Add-Rep "winget AnyDesk: $(if ($o -match 'Successfully installed') { 'OK' } else { 'FALHOU/INCONCLUSIVO' })"; foreach ($line in (($o -split "`r?`n") | Where-Object { $_ -match '\S' } | Select-Object -Last 12)) { Add-Rep "winget_anydesk_out: $($line.Trim())" } }
  $anyExe = $null
  foreach ($p in @("$env:ProgramFiles\AnyDesk\AnyDesk.exe", "${env:ProgramFiles(x86)}\AnyDesk\AnyDesk.exe", "$env:ProgramFiles\AnyDeskMSI\AnyDeskMSI.exe")) { if (Test-Path $p) { $anyExe = $p } }
  if (-not $anyExe) { $f = Get-ChildItem $env:ProgramFiles -Filter 'AnyDesk*.exe' -Recurse -Depth 3 -ErrorAction SilentlyContinue | Select-Object -First 1; if ($f) { $anyExe = $f.FullName } }
  Add-Rep "anydesk_exe: $anyExe"
  if ($anyExe) {
    $job = Start-Job -ScriptBlock { param($e, $p) $p | & $e --set-password 2>&1 | Out-String } -ArgumentList $anyExe, $rdPass
    $done = Wait-Job $job -Timeout 60
    if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'anydesk set-password: TIMEOUT' }
    else { $o = Receive-Job $job; Remove-Job $job | Out-Null; Add-Rep "anydesk set-password saida: $($o.Trim())" }
    Start-Sleep -Seconds 5
    $r = Invoke-ExeTimeout $anyExe @('--get-id') 30
    $m = [regex]::Match($r.out, '\d{6,}')
    if ($m.Success) { $anyId = $m.Value }
    Add-Rep "anydesk_id: $anyId"
    $asvc = Get-Service -Name 'AnyDesk' -ErrorAction SilentlyContinue
    Add-Rep "anydesk_servico: $(if ($asvc) { $asvc.Status } else { 'ausente' })"
  }
}

Add-Rep '--- FIM RUSTDESK ---'
$reportText = ($rep -join "`r`n")
$public = @(
  'RUSTDESK - acesso sem Tailscale',
  "data_utc       : $stamp",
  "run            : $env:GITHUB_RUN_NUMBER",
  "rustdesk_id    : $rdId",
  "servico        : $svcStatus",
  "senha_definida : $passOk (senha informada no chat, nao gravada aqui)",
  'app_android    : RustDesk (Play Store), sem conta',
  'como_conectar  : abrir o app, digitar o rustdesk_id acima, conectar, digitar a senha',
  'nota           : o ID muda a cada boot; a versao atual e sempre a deste arquivo'
)
if ($anyId) {
  $public += @("anydesk_id     : $anyId", 'reserva        : AnyDesk, mesma senha informada no chat')
}
$publicText = ($public -join "`r`n")
Set-Content -Path "$desk\RUSTDESK.txt" -Value $publicText -Encoding UTF8
Set-Content -Path "$desk\RUSTDESK_RELATORIO.txt" -Value $reportText -Encoding UTF8
if ($env:GITHUB_WORKSPACE) { Set-Location $env:GITHUB_WORKSPACE }
Set-Content -Path 'RUSTDESK.txt' -Value $publicText -Encoding UTF8
Set-Content -Path 'RUSTDESK_RELATORIO.txt' -Value $reportText -Encoding UTF8
$files = @('RUSTDESK.txt', 'RUSTDESK_RELATORIO.txt')
if ($anyId) {
  Set-Content -Path 'ANYDESK.txt' -Value $publicText -Encoding UTF8
  $files += 'ANYDESK.txt'
}
git config user.name 'config-rustdesk'
git config user.email 'config-rustdesk@localhost'
git add $files
git commit -m "rustdesk sem tailscale $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
Write-Output "publicacao RUSTDESK.txt push rc=$LASTEXITCODE"
exit 0
