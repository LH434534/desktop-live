$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$log = @()
function Add-Log($m) { $script:log += $m; Write-Output $m }

function Get-RenderEndpoints {
  $eps = @()
  try {
    $eps = @(Get-PnpDevice -Class AudioEndpoint -ErrorAction SilentlyContinue | Where-Object { $_.FriendlyName -match 'Speaker|Headphone|CABLE|Output|Audio|Som|Alto' })
  } catch {}
  return $eps
}
function Show-AudioState($tag) {
  foreach ($s in @('Audiosrv','AudioEndpointBuilder')) {
    $svc = Get-Service -Name $s -ErrorAction SilentlyContinue
    if ($svc) { Add-Log "$tag servico $s : $($svc.Status) start=$($svc.StartType)" } else { Add-Log "$tag servico $s : AUSENTE" }
  }
  try {
    $devs = @(Get-PnpDevice -Class AudioEndpoint,Media -ErrorAction SilentlyContinue)
    Add-Log "$tag dispositivos AudioEndpoint/Media: $($devs.Count)"
    foreach ($d in $devs) { Add-Log "$tag  dev: $($d.Class) | $($d.Status) | $($d.FriendlyName)" }
  } catch { Add-Log "$tag Get-PnpDevice erro: $($_.Exception.Message)" }
  try {
    $render = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\MMDevices\Audio\Render'
    if (Test-Path $render) {
      foreach ($k in Get-ChildItem $render -ErrorAction SilentlyContinue) {
        $state = (Get-ItemProperty $k.PSPath -ErrorAction SilentlyContinue).DeviceState
        $name = ''
        try { $name = (Get-ItemProperty "$($k.PSPath)\Properties" -ErrorAction SilentlyContinue).'{a45c254e-df1c-4efd-8020-67d146a850e0},2' } catch {}
        Add-Log "$tag  render: state=$state nome=$name id=$($k.PSChildName)"
      }
    } else { Add-Log "$tag MMDevices Render: ausente" }
  } catch { Add-Log "$tag MMDevices erro: $($_.Exception.Message)" }
}

Show-AudioState 'antes'

# 1. Servicos de audio
foreach ($s in @('AudioEndpointBuilder','Audiosrv')) {
  try { Set-Service -Name $s -StartupType Automatic -ErrorAction Stop; Add-Log "servico $s Automatic ok" } catch { Add-Log "servico $s Automatic erro: $($_.Exception.Message)" }
  try { Start-Service -Name $s -ErrorAction Stop; Add-Log "servico $s iniciado" } catch { Add-Log "servico $s start: $($_.Exception.Message)" }
}
Start-Sleep -Seconds 3

# 2. Endpoint de reproducao existe?
$eps = Get-RenderEndpoints
$temCable = @($eps | Where-Object { $_.FriendlyName -match 'CABLE' -and $_.Status -eq 'OK' }).Count -gt 0
$temEndpoint = @($eps | Where-Object { $_.Status -eq 'OK' }).Count -gt 0
Add-Log "endpoint OK presente=$temEndpoint cable=$temCable total=$($eps.Count)"

if (-not $temEndpoint) {
  Add-Log "sem endpoint de reproducao: instalando VB-CABLE oficial"
  try {
    $zip = "$env:TEMP\VBCABLE.zip"
    $dir = "$env:TEMP\VBCABLE"
    Invoke-WebRequest -Uri 'https://download.vb-audio.com/Download_CABLE/VBCABLE_Driver_Pack43.zip' -OutFile $zip -UseBasicParsing -TimeoutSec 180
    Add-Log "VB-CABLE download bytes: $((Get-Item $zip).Length)"
    if (Test-Path $dir) { Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue }
    Expand-Archive -Path $zip -DestinationPath $dir -Force
    $infs = @(Get-ChildItem $dir -Filter '*.inf' -Recurse -ErrorAction SilentlyContinue)
    foreach ($inf in $infs) { Add-Log "inf encontrado: $($inf.FullName)" }
    $setup = Get-ChildItem $dir -Filter 'VBCABLE_Setup_x64.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($setup) {
      $p = Start-Process $setup.FullName -ArgumentList '-i','-h' -Wait -PassThru -ErrorAction SilentlyContinue
      Add-Log "VBCABLE_Setup_x64 -i -h rc=$($p.ExitCode)"
      Start-Sleep -Seconds 8
    }
    $eps = Get-RenderEndpoints
    $temEndpoint = @($eps | Where-Object { $_.Status -eq 'OK' }).Count -gt 0
    if (-not $temEndpoint -and $infs.Count -gt 0) {
      foreach ($inf in $infs) {
        $out = (pnputil /add-driver $inf.FullName /install 2>&1 | Out-String).Trim()
        Add-Log "pnputil $($inf.Name): $out"
      }
      Start-Sleep -Seconds 8
    }
  } catch { Add-Log "VB-CABLE erro: $($_.Exception.Message)" }
  foreach ($s in @('AudioEndpointBuilder','Audiosrv')) {
    try { Restart-Service -Name $s -Force -ErrorAction SilentlyContinue; Add-Log "servico $s reiniciado apos driver" } catch {}
  }
  Start-Sleep -Seconds 5
}

# 3. Dispositivo padrao + volume via NirCmd (oficial NirSoft)
try {
  $nzip = "$env:TEMP\nircmd.zip"; $ndir = "$env:TEMP\nircmd"
  Invoke-WebRequest -Uri 'https://www.nirsoft.net/utils/nircmd.zip' -OutFile $nzip -UseBasicParsing -TimeoutSec 120
  if (Test-Path $ndir) { Remove-Item $ndir -Recurse -Force -ErrorAction SilentlyContinue }
  Expand-Archive -Path $nzip -DestinationPath $ndir -Force
  $nir = Join-Path $ndir 'nircmd.exe'
  if (Test-Path $nir) {
    foreach ($nome in @('CABLE Input','Speakers','Speaker')) {
      & $nir setdefaultsounddevice $nome 1 2>&1 | Out-Null
      & $nir setdefaultsounddevice $nome 2 2>&1 | Out-Null
    }
    & $nir mutesysvolume 0 2>&1 | Out-Null
    & $nir setsysvolume 52428 2>&1 | Out-Null
    Add-Log "nircmd: padrao tentado (CABLE Input/Speakers), desmutado, volume 80%"
  }
} catch { Add-Log "nircmd erro: $($_.Exception.Message)" }
try {
  $sm = 'HKCU:\Software\Microsoft\Multimedia\Sound Mapper'
  if (-not (Test-Path $sm)) { New-Item -Path $sm -Force | Out-Null }
  Set-ItemProperty -Path $sm -Name 'Playback' -Value 'CABLE Input' -ErrorAction SilentlyContinue
  Add-Log "Sound Mapper Playback = CABLE Input (registro usuario atual)"
} catch {}

# 4. Redirecionamento de audio RDP
foreach ($kv in @(
  @('HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp','fDisableAudioCapture',0),
  @('HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services','fDisableAudioCapture',0),
  @('HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services','fDisableAudioRedirection',0)
)) {
  try {
    if (-not (Test-Path $kv[0])) { New-Item -Path $kv[0] -Force | Out-Null }
    Set-ItemProperty -Path $kv[0] -Name $kv[1] -Value $kv[2] -Type DWord -ErrorAction Stop
    Add-Log "RDP registro $($kv[1])=0 em $($kv[0])"
  } catch { Add-Log "RDP registro $($kv[1]) erro: $($_.Exception.Message)" }
}

# 5. RustDesk audio habilitado (lado controlado)
try {
  $cfgs = @(Get-ChildItem "$env:APPDATA\RustDesk\config","$env:ProgramData\RustDesk\config" -Filter '*.toml' -ErrorAction SilentlyContinue)
  Add-Log "rustdesk configs: $($cfgs.Count)"
  foreach ($c in $cfgs) {
    $txt = Get-Content $c.FullName -Raw -ErrorAction SilentlyContinue
    $audioLines = @($txt -split "`n" | Where-Object { $_ -match 'audio' })
    foreach ($l in $audioLines) { Add-Log "rustdesk $($c.Name): $($l.Trim())" }
    if ($txt -match "enable-audio\s*=\s*'N'") {
      ($txt -replace "enable-audio\s*=\s*'N'", "enable-audio = 'Y'") | Set-Content $c.FullName -Encoding UTF8
      Add-Log "rustdesk $($c.Name): enable-audio N -> Y"
    }
  }
} catch { Add-Log "rustdesk config erro: $($_.Exception.Message)" }

Show-AudioState 'depois'

# 6. Teste real: tom wav pelo endpoint padrao
$teste = 'nao executado'
try {
  $wav = "$env:TEMP\teste-audio.wav"
  $sr = 44100; $dur = 1; $n = $sr * $dur
  $fs = [System.IO.File]::Create($wav); $bw = New-Object System.IO.BinaryWriter($fs)
  $bw.Write([System.Text.Encoding]::ASCII.GetBytes('RIFF')); $bw.Write([int](36 + $n * 2))
  $bw.Write([System.Text.Encoding]::ASCII.GetBytes('WAVEfmt ')); $bw.Write([int]16)
  $bw.Write([int16]1); $bw.Write([int16]1); $bw.Write([int]$sr); $bw.Write([int]($sr * 2))
  $bw.Write([int16]2); $bw.Write([int16]16)
  $bw.Write([System.Text.Encoding]::ASCII.GetBytes('data')); $bw.Write([int]($n * 2))
  for ($i = 0; $i -lt $n; $i++) { $bw.Write([int16](12000 * [Math]::Sin(2 * [Math]::PI * 880 * $i / $sr))) }
  $bw.Close(); $fs.Close()
  $player = New-Object System.Media.SoundPlayer $wav
  $player.PlaySync()
  $teste = 'tom 880Hz tocado via SoundPlayer sem erro'
} catch { $teste = "tom FALHOU: $($_.Exception.Message)" }
Add-Log "teste: $teste"

$epsFinal = Get-RenderEndpoints
$okFinal = @($epsFinal | Where-Object { $_.Status -eq 'OK' })
$linhas = @(
  'AUDIO - correcao sessao remota',
  "data_utc       : $stamp",
  'run            : 155',
  "endpoints_ok   : $($okFinal.Count)",
  "teste_tom      : $teste",
  'nota           : se o som ainda nao sair no app, confira no RustDesk/AnyDesk se o audio da sessao esta ligado e o volume do celular',
  '--- log ---'
) + $log
$linhas | Set-Content -Path 'AUDIO.txt' -Encoding UTF8
git config user.name 'audio-fix'
git config user.email 'audio-fix@localhost'
git add AUDIO.txt
git commit -m "audio fix run155 $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
exit 0
