$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$rep = New-Object System.Collections.ArrayList
function Add-Rep($s) { [void]$rep.Add($s); Write-Output $s }
$winHome = 'C:\Users\winuser'
$desk = Join-Path $winHome 'Desktop'
$apkDir = Join-Path (Join-Path $winHome 'Downloads') 'APKs'
New-Item -ItemType Directory -Force -Path $desk, $apkDir | Out-Null
Add-Rep "CONFIG_PLASMA - $stamp"
Add-Rep "so: $((Get-CimInstance Win32_OperatingSystem).Caption)"
Add-Rep "usuario_execucao: $env:USERNAME"
Add-Rep '--- 1) DEVELOPER MODE / SIDELOAD ---'
try {
  New-Item -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock' -Force | Out-Null
  Set-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock' -Name 'AllowAllTrustedApps' -Value 1 -Type DWord -Force
  Set-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock' -Name 'AllowDevelopmentWithoutDevLicense' -Value 1 -Type DWord -Force
  $a = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock').AllowAllTrustedApps
  $b = (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock').AllowDevelopmentWithoutDevLicense
  Add-Rep "dev_mode: AllowAllTrustedApps=$a AllowDevelopmentWithoutDevLicense=$b (1 = sideload .appx/.msix liberado)"
} catch { Add-Rep "dev_mode: ERRO $($_.Exception.Message)" }
Add-Rep '--- 2) WINGET ---'
try { $wv = (winget --version 2>&1 | Out-String).Trim(); Add-Rep "winget: $wv" } catch { Add-Rep "winget: ERRO $($_.Exception.Message)" }
function Install-Winget($id, $timeoutSec) {
  try {
    $listed = winget list --id $id --disable-interactivity 2>&1 | Out-String
    if ($listed -match [regex]::Escape($id)) { Add-Rep "winget $id : ja instalado (pulando)"; return 'ja' }
  } catch {}
  Add-Rep "winget $id : instalando (limite ${timeoutSec}s)..."
  $job = Start-Job -ScriptBlock { param($i) winget install --id $i -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String } -ArgumentList $id
  $done = Wait-Job $job -Timeout $timeoutSec
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep "winget $id : TIMEOUT ${timeoutSec}s - nao concluido"; return 'timeout' }
  $out = Receive-Job $job; Remove-Job $job | Out-Null
  if ($out -match 'Successfully installed') { Add-Rep "winget $id : OK"; return 'ok' }
  Add-Rep "winget $id : FALHOU/INCONCLUSIVO (confira 'winget list' na verificacao final)"; return 'falhou'
}
$apps = @('7zip.7zip', 'VideoLAN.VLC', 'Google.Chrome', 'Mozilla.Firefox', 'qBittorrent.qBittorrent', 'Notepad++.Notepad++', 'Microsoft.PowerToys', 'Microsoft.WindowsTerminal')
foreach ($id in $apps) { Install-Winget $id 180 | Out-Null }
Add-Rep '--- 3) CHOCOLATEY ---'
if (Get-Command choco -ErrorAction SilentlyContinue) {
  Add-Rep "choco: ja instalado $((choco --version 2>&1 | Out-String).Trim())"
} else {
  $job = Start-Job -ScriptBlock { Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1')) }
  $done = Wait-Job $job -Timeout 180
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'choco: TIMEOUT 180s na instalacao' }
  else { Receive-Job $job | Out-Null; Remove-Job $job | Out-Null; $env:Path += ';C:\ProgramData\chocolatey\bin'; Add-Rep "choco: instalador rodou, choco no PATH = $([bool](Get-Command choco -ErrorAction SilentlyContinue))" }
}
if (Get-Command choco -ErrorAction SilentlyContinue) {
  $job = Start-Job -ScriptBlock { choco install aria2 wget -y --no-progress 2>&1 | Out-String }
  $done = Wait-Job $job -Timeout 180
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'choco aria2/wget: TIMEOUT 180s' }
  else { $o = Receive-Job $job; Remove-Job $job | Out-Null; Add-Rep "choco aria2/wget: executado (confira versoes abaixo)" }
  foreach ($t in @('aria2c', 'wget')) { $c = Get-Command $t -ErrorAction SilentlyContinue; Add-Rep "check ${t}: $(if ($c) { $c.Source } else { 'ausente' })" }
} else { Add-Rep 'choco: ausente, pulando aria2/wget' }
Add-Rep '--- 4) APKs - ADB / PLATFORM-TOOLS ---'
Install-Winget 'Google.PlatformTools' 180 | Out-Null
$adb = Get-Command adb -ErrorAction SilentlyContinue
if ($adb) { Add-Rep "adb: $($adb.Source)"; (adb version 2>&1) | ForEach-Object { Add-Rep "adb_version: $_" } } else { Add-Rep 'adb: NAO ENCONTRADO no PATH' }
Add-Rep "pasta APKs: $apkDir (criada)"
try {
  $ws = New-Object -ComObject WScript.Shell
  $sc = $ws.CreateShortcut("$desk\APKs.lnk"); $sc.TargetPath = $apkDir; $sc.Save()
  Add-Rep 'atalho Desktop\APKs.lnk: OK'
} catch { Add-Rep "atalho APKs: ERRO $($_.Exception.Message)" }
Add-Rep '--- 5) EMULADOR ANDROID (WSA / BlueStacks) - PROVA DE VIRTUALIZACAO ---'
$virt = $false
try { $virt = (Get-CimInstance Win32_Processor | Select-Object -First 1).VirtualizationFirmwareEnabled } catch { Add-Rep "virt_probe: ERRO $($_.Exception.Message)" }
$hv = ''
try { $hv = (Get-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V-All -ErrorAction Stop).State } catch { $hv = "indisponivel: $($_.Exception.Message)" }
Add-Rep "virtualizacao_firmware: $virt"
Add-Rep "hyperv_feature: $hv"
if ($virt -and $hv -eq 'Enabled') {
  Add-Rep 'WSA: virtualizacao presente, tentando instalar (limite 300s)...'
  $job = Start-Job -ScriptBlock { winget install --id MicrosoftCorporationII.WindowsSubsystemForAndroid -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String }
  $done = Wait-Job $job -Timeout 300
  if (-not $done) { Stop-Job $job | Out-Null; Remove-Job $job -Force | Out-Null; Add-Rep 'WSA: TIMEOUT 300s' }
  else { $o = Receive-Job $job; Remove-Job $job | Out-Null; Add-Rep "WSA: $(if ($o -match 'Successfully installed') { 'OK' } else { 'FALHOU/INCONCLUSIVO' })" }
} else {
  Add-Rep "WSA: PULADO - sem virtualizacao aninhada neste runner (virt=$virt hyperv=$hv). Emulador Android nao roda aqui."
  Add-Rep 'BlueStacks/LDPlayer: PULADO pelo mesmo motivo (precisam de virtualizacao aninhada, indisponivel no runner do GitHub).'
  Add-Rep 'Caminho funcional de APK: baixar o APK no navegador e instalar no celular, ou via adb num celular com depuracao ativada.'
}
Add-Rep '--- 6) ATALHOS DE SITES DE APK ---'
try {
  Set-Content "$desk\APKMirror.url" "[InternetShortcut]`r`nURL=https://www.apkmirror.com/" -Encoding ASCII
  Set-Content "$desk\APKPure.url" "[InternetShortcut]`r`nURL=https://apkpure.com/" -Encoding ASCII
  Add-Rep 'atalhos APKMirror.url e APKPure.url na Area de Trabalho: OK'
} catch { Add-Rep "atalhos APK: ERRO $($_.Exception.Message)" }
Add-Rep '--- 7) GUIA COMO_BAIXAR_APKS.txt ---'
$guia = @(
'COMO BAIXAR E INSTALAR APKS E APPS NO WINDOWS PLASMA',
'',
'BAIXAR UM APK (app de Android):',
'1. Abra o Chrome ou Firefox e va em APKMirror (apkmirror.com) ou APKPure (apkpure.com).',
'2. Procure o app, baixe o arquivo .apk e salve em Downloads\APKs (atalho na Area de Trabalho).',
'3. Para instalar NO CELULAR: envie o APK para o celular (Telegram, Drive ou WhatsApp),',
'   toque no arquivo no celular e permita "instalar apps desconhecidos" quando pedir.',
'4. Com adb (se tiver um celular Android com depuracao USB/Wi-Fi ativada na mesma rede):',
'   adb connect IP-DO-CELULAR:5555  e depois  adb install C:\Users\winuser\Downloads\APKs\app.apk',
'',
'INSTALAR UM APP DE WINDOWS (.exe / .msi / .appx / .msix):',
'1. Baixe o instalador do site oficial e de duplo clique nele. Sideload .appx/.msix esta liberado.',
'2. Ou pelo terminal: winget install NomeDoApp  (ex: winget install VideoLAN.VLC)',
'3. Ou pelo Chocolatey: choco install nome-do-pacote -y',
'4. Torrents: abra o qBittorrent. Downloads por linha de comando: aria2c <link> ou wget <link>.',
'',
'AVISO: este Windows nao tem emulador Android (WSA/BlueStacks) porque o servidor do GitHub',
'nao tem virtualizacao aninhada. APKs baixados aqui rodam no celular, nao dentro deste Windows.',
'Arquivos em Desktop, Documents, Downloads e Perfil sao salvos no cofre e voltam no proximo boot.'
)
Set-Content -Path "$desk\COMO_BAIXAR_APKS.txt" -Value $guia -Encoding UTF8
Add-Rep 'guia Desktop\COMO_BAIXAR_APKS.txt: OK'
Add-Rep '--- 8) VERIFICACAO FINAL ---'
foreach ($id in ($apps + @('Google.PlatformTools'))) {
  $l = winget list --id $id --disable-interactivity 2>&1 | Out-String
  Add-Rep ("check $id : " + $(if ($l -match [regex]::Escape($id)) { 'presente' } else { 'ausente' }))
}
foreach ($t in @('7z', 'vlc', 'chrome', 'firefox', 'qbittorrent', 'notepad++', 'adb', 'choco', 'aria2c', 'wget')) {
  $c = Get-Command $t -ErrorAction SilentlyContinue
  Add-Rep "check cmd ${t}: $(if ($c) { $c.Source } else { 'ausente no PATH' })"
}
Add-Rep "pasta APKs existe: $(Test-Path $apkDir)"
Add-Rep "guia existe: $(Test-Path "$desk\COMO_BAIXAR_APKS.txt")"
Add-Rep '--- FIM CONFIG_PLASMA ---'
$reportText = ($rep -join "`r`n")
Set-Content -Path "$desk\CONFIG_PLASMA.txt" -Value $reportText -Encoding UTF8
if ($env:GITHUB_WORKSPACE) { Set-Location $env:GITHUB_WORKSPACE }
Set-Content -Path 'CONFIG_PLASMA.txt' -Value $reportText -Encoding UTF8
git config user.name 'config-plasma'
git config user.email 'config-plasma@localhost'
git add CONFIG_PLASMA.txt
git commit -m "config plasma $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
$pub = "publicacao CONFIG_PLASMA.txt no repo: push rc=$LASTEXITCODE"
Add-Rep $pub
Add-Content -Path "$desk\CONFIG_PLASMA.txt" -Value $pub -Encoding UTF8
exit 0
