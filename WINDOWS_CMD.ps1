# CONFIG_PLASMA6 - teste do plasma-boot-persist.ps1 na sessao atual (run __RUN__)
# ASCII puro. Nao derruba RDP/Tailscale. Publica CONFIG_PLASMA6.txt no repo.
$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$rep = New-Object System.Collections.ArrayList
function Add-Rep($s) { [void]$rep.Add($s); Write-Output $s }
function Probe($rotulo) {
  Add-Rep "--- $rotulo ---"
  try {
    $p = Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock' -ErrorAction Stop
    Add-Rep "registro AllowAllTrustedApps=$($p.AllowAllTrustedApps) AllowDevelopmentWithoutDevLicense=$($p.AllowDevelopmentWithoutDevLicense)"
  } catch { Add-Rep "registro AppModelUnlock: AUSENTE/ERRO $($_.Exception.Message)" }
  foreach ($t in @('choco','aria2c','wget')) {
    $c = Get-Command $t -ErrorAction SilentlyContinue
    Add-Rep "check ${t}: $(if ($c) { $c.Source } else { 'ausente' })"
  }
}
Add-Rep "CONFIG_PLASMA6 (teste plasma-boot-persist) - $stamp"
Add-Rep "run: $env:GITHUB_RUN_NUMBER usuario_execucao: $env:USERNAME"
Probe 'ANTES (estado herdado do boot)'
$b64 = @'
IyBwbGFzbWEtYm9vdC1wZXJzaXN0LnBzMSAtIHJlYXBsaWNhIG5vIGJvb3QgbyBxdWUgTkFPIHBlcnNpc3RlIGVudHJlIHNlc3Nv
ZXMKIyBkbyBXaW5kb3dzIHBsYXNtYSAod29ya2Zsb3cgY29uZWN0YXItd2luZG93cywgcmVwbyBMSDQzNDUzNC9kZXNrdG9wLWxp
dmUpOgojICAgMSkgbW9kbyBkZXNlbnZvbHZlZG9yIC8gc2lkZWxvYWQgKC5hcHB4Ly5tc2l4KQojICAgMikgYXJpYTIgKyB3Z2V0
IHZpYSBDaG9jb2xhdGV5CiMgSWRlbXBvdGVudGUgZSBuYW8tZmF0YWw6IHF1YWxxdWVyIGZhbGhhIGFxdWkgTkFPIHBvZGUgZGVy
cnViYXIgUkRQL1RhaWxzY2FsZS9zdWNlc3Nvci4KIyBCbG9jb3MgcmVhcHJvdmVpdGFkb3MgZGUgY29uZmlnLXBsYXNtYS5wczEg
KHZlcmlmaWNhZG9zIG5hIHNlc3NhbyAxNTIsIDIwMjYtMTItMTEpLgojIE5hbyBtZXhlIGVtIFBlcmZpbFxSRUlOU1RBTEFSLnR4
dCAobWF4IDYgSURzLCBqYSBjaGVpYSkuCiRFcnJvckFjdGlvblByZWZlcmVuY2UgPSAnQ29udGludWUnCmZ1bmN0aW9uIExvZygk
cykgeyBXcml0ZS1PdXRwdXQgIltwbGFzbWEtYm9vdC1wZXJzaXN0XSAkcyIgfQoKdHJ5IHsKICAjIDEpIERldmVsb3BlciBtb2Rl
IC8gc2lkZWxvYWQKICB0cnkgewogICAgTmV3LUl0ZW0gLVBhdGggJ0hLTE06XFNPRlRXQVJFXE1pY3Jvc29mdFxXaW5kb3dzXEN1
cnJlbnRWZXJzaW9uXEFwcE1vZGVsVW5sb2NrJyAtRm9yY2UgfCBPdXQtTnVsbAogICAgU2V0LUl0ZW1Qcm9wZXJ0eSAtUGF0aCAn
SEtMTTpcU09GVFdBUkVcTWljcm9zb2Z0XFdpbmRvd3NcQ3VycmVudFZlcnNpb25cQXBwTW9kZWxVbmxvY2snIC1OYW1lICdBbGxv
d0FsbFRydXN0ZWRBcHBzJyAtVmFsdWUgMSAtVHlwZSBEV29yZCAtRm9yY2UKICAgIFNldC1JdGVtUHJvcGVydHkgLVBhdGggJ0hL
TE06XFNPRlRXQVJFXE1pY3Jvc29mdFxXaW5kb3dzXEN1cnJlbnRWZXJzaW9uXEFwcE1vZGVsVW5sb2NrJyAtTmFtZSAnQWxsb3dE
ZXZlbG9wbWVudFdpdGhvdXREZXZMaWNlbnNlJyAtVmFsdWUgMSAtVHlwZSBEV29yZCAtRm9yY2UKICAgICRwID0gR2V0LUl0ZW1Q
cm9wZXJ0eSAtUGF0aCAnSEtMTTpcU09GVFdBUkVcTWljcm9zb2Z0XFdpbmRvd3NcQ3VycmVudFZlcnNpb25cQXBwTW9kZWxVbmxv
Y2snCiAgICBMb2cgImRldl9tb2RlOiBBbGxvd0FsbFRydXN0ZWRBcHBzPSQoJHAuQWxsb3dBbGxUcnVzdGVkQXBwcykgQWxsb3dE
ZXZlbG9wbWVudFdpdGhvdXREZXZMaWNlbnNlPSQoJHAuQWxsb3dEZXZlbG9wbWVudFdpdGhvdXREZXZMaWNlbnNlKSAoMSA9IHNp
ZGVsb2FkIGxpYmVyYWRvKSIKICB9IGNhdGNoIHsgTG9nICJkZXZfbW9kZTogRVJSTyAkKCRfLkV4Y2VwdGlvbi5NZXNzYWdlKSIg
fQoKICAjIDIpIGFyaWEyL3dnZXQgKHB1bGEgc2UgamEgZXhpc3RpcmVtKQogICRtaXNzaW5nID0gQCgnYXJpYTJjJywnd2dldCcp
IHwgV2hlcmUtT2JqZWN0IHsgLW5vdCAoR2V0LUNvbW1hbmQgJF8gLUVycm9yQWN0aW9uIFNpbGVudGx5Q29udGludWUpIH0KICBp
ZiAoLW5vdCAkbWlzc2luZykgewogICAgTG9nICdhcmlhMi93Z2V0OiBqYSBwcmVzZW50ZXMsIHB1bGFuZG8nCiAgfSBlbHNlIHsK
ICAgIGlmICgtbm90IChHZXQtQ29tbWFuZCBjaG9jbyAtRXJyb3JBY3Rpb24gU2lsZW50bHlDb250aW51ZSkpIHsKICAgICAgTG9n
ICdjaG9jbzogYXVzZW50ZSwgaW5zdGFsYW5kbyAodGltZW91dCAxODBzKS4uLicKICAgICAgJGpvYiA9IFN0YXJ0LUpvYiAtU2Ny
aXB0QmxvY2sgeyBTZXQtRXhlY3V0aW9uUG9saWN5IEJ5cGFzcyAtU2NvcGUgUHJvY2VzcyAtRm9yY2U7IFtTeXN0ZW0uTmV0LlNl
cnZpY2VQb2ludE1hbmFnZXJdOjpTZWN1cml0eVByb3RvY29sID0gW1N5c3RlbS5OZXQuU2VydmljZVBvaW50TWFuYWdlcl06OlNl
Y3VyaXR5UHJvdG9jb2wgLWJvciAzMDcyOyBpZXggKChOZXctT2JqZWN0IFN5c3RlbS5OZXQuV2ViQ2xpZW50KS5Eb3dubG9hZFN0
cmluZygnaHR0cHM6Ly9jb21tdW5pdHkuY2hvY29sYXRleS5vcmcvaW5zdGFsbC5wczEnKSkgfQogICAgICAkZG9uZSA9IFdhaXQt
Sm9iICRqb2IgLVRpbWVvdXQgMTgwCiAgICAgIGlmICgtbm90ICRkb25lKSB7IFN0b3AtSm9iICRqb2IgfCBPdXQtTnVsbDsgTG9n
ICdjaG9jbzogVElNRU9VVCAxODBzIG5hIGluc3RhbGFjYW8nIH0KICAgICAgZWxzZSB7IFJlY2VpdmUtSm9iICRqb2IgfCBPdXQt
TnVsbDsgJGVudjpQYXRoICs9ICc7QzpcUHJvZ3JhbURhdGFcY2hvY29sYXRleVxiaW4nOyBMb2cgImNob2NvOiBpbnN0YWxhZG9y
IHJvZG91LCBubyBQQVRIID0gJChbYm9vbF0oR2V0LUNvbW1hbmQgY2hvY28gLUVycm9yQWN0aW9uIFNpbGVudGx5Q29udGludWUp
KSIgfQogICAgICBSZW1vdmUtSm9iICRqb2IgLUZvcmNlIC1FcnJvckFjdGlvbiBTaWxlbnRseUNvbnRpbnVlCiAgICB9CiAgICBp
ZiAoR2V0LUNvbW1hbmQgY2hvY28gLUVycm9yQWN0aW9uIFNpbGVudGx5Q29udGludWUpIHsKICAgICAgJGpvYiA9IFN0YXJ0LUpv
YiAtU2NyaXB0QmxvY2sgeyBjaG9jbyBpbnN0YWxsIGFyaWEyIHdnZXQgLXkgLS1uby1wcm9ncmVzcyAyPiYxIHwgT3V0LVN0cmlu
ZyB9CiAgICAgICRkb25lID0gV2FpdC1Kb2IgJGpvYiAtVGltZW91dCAxODAKICAgICAgaWYgKC1ub3QgJGRvbmUpIHsgU3RvcC1K
b2IgJGpvYiB8IE91dC1OdWxsOyBMb2cgJ2Nob2NvIGFyaWEyL3dnZXQ6IFRJTUVPVVQgMTgwcycgfQogICAgICBlbHNlIHsgUmVj
ZWl2ZS1Kb2IgJGpvYiB8IE91dC1OdWxsOyBMb2cgJ2Nob2NvIGFyaWEyL3dnZXQ6IGV4ZWN1dGFkbycgfQogICAgICBSZW1vdmUt
Sm9iICRqb2IgLUZvcmNlIC1FcnJvckFjdGlvbiBTaWxlbnRseUNvbnRpbnVlCiAgICB9IGVsc2UgeyBMb2cgJ2Nob2NvOiBhdXNl
bnRlLCBwdWxhbmRvIGFyaWEyL3dnZXQnIH0KICAgIGZvcmVhY2ggKCR0IGluIEAoJ2FyaWEyYycsJ3dnZXQnKSkgewogICAgICAk
YyA9IEdldC1Db21tYW5kICR0IC1FcnJvckFjdGlvbiBTaWxlbnRseUNvbnRpbnVlCiAgICAgIExvZyAiY2hlY2sgJHt0fTogJChp
ZiAoJGMpIHsgJGMuU291cmNlIH0gZWxzZSB7ICdhdXNlbnRlJyB9KSIKICAgIH0KICB9Cn0gY2F0Y2ggeyBMb2cgIkVSUk8gZ2Vy
YWwgKGlnbm9yYWRvLCBib290IHNlZ3VlKTogJCgkXy5FeGNlcHRpb24uTWVzc2FnZSkiIH0KZXhpdCAwCg==
'@
$tmp = Join-Path $env:TEMP 'plasma-boot-persist.ps1'
[System.IO.File]::WriteAllBytes($tmp, [System.Convert]::FromBase64String(($b64 -replace '\s','')))
Add-Rep "--- EXECUTANDO plasma-boot-persist.ps1 (subprocesso pwsh) ---"
$out = & pwsh -NoProfile -ExecutionPolicy Bypass -File $tmp 2>&1 | Out-String
$rc = $LASTEXITCODE
foreach ($l in ($out -split "`r?`n")) { if ($l.Trim()) { Add-Rep $l.Trim() } }
Add-Rep "plasma-boot-persist exit_code: $rc"
Probe 'DEPOIS'
Add-Rep '--- FIM CONFIG_PLASMA6 ---'
$reportText = ($rep -join "`r`n")
$desk = 'C:\Users\winuser\Desktop'
try { New-Item -ItemType Directory -Force -Path $desk | Out-Null; Set-Content -Path "$desk\CONFIG_PLASMA6.txt" -Value $reportText -Encoding UTF8 } catch {}
if ($env:GITHUB_WORKSPACE) { Set-Location $env:GITHUB_WORKSPACE }
Set-Content -Path 'CONFIG_PLASMA6.txt' -Value $reportText -Encoding UTF8
git config user.name 'config-plasma'
git config user.email 'config-plasma@localhost'
git add CONFIG_PLASMA6.txt
git commit -m "config plasma6 teste boot-persist $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
Add-Rep "publicacao CONFIG_PLASMA6.txt: push rc=$LASTEXITCODE"
exit 0
