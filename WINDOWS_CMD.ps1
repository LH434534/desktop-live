$ErrorActionPreference = 'Continue'
$stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
$rep = New-Object System.Collections.ArrayList
function Add-Rep($s) { [void]$rep.Add($s); Write-Output $s }
$winHome = 'C:\Users\winuser'
$desk = Join-Path $winHome 'Desktop'
$perfil = Join-Path $winHome 'Perfil'
New-Item -ItemType Directory -Force -Path $perfil | Out-Null
Add-Rep "CONFIG_PLASMA5 (persistencia entre boots) - $stamp"
Add-Rep 'O workflow reinstala no proximo boot os apps listados em Perfil\REINSTALAR.txt (max 6 IDs). Apps fora da imagem base somem no proximo boot se nao estiverem aqui.'
$ids = @('VideoLAN.VLC', 'qBittorrent.qBittorrent', 'Notepad++.Notepad++', 'Microsoft.PowerToys', 'Google.PlatformTools', 'BlueStack.BlueStacks')
Set-Content -Path "$perfil\REINSTALAR.txt" -Value $ids -Encoding UTF8
Add-Rep "REINSTALAR.txt gravado com $($ids.Count) IDs:"
foreach ($id in $ids) { Add-Rep "  - $id" }
Add-Rep "conteudo conferido: $((Get-Content "$perfil\REINSTALAR.txt" | Out-String).Trim() -replace "`r`n", ', ')"
Add-Rep 'A pasta Perfil entra no cofre (estado.cofre) e e restaurada no proximo boot; o workflow reinstala esses 6 apps sozinho.'
Add-Rep '--- FIM CONFIG_PLASMA5 ---'
$reportText = ($rep -join "`r`n")
Set-Content -Path "$desk\CONFIG_PLASMA5.txt" -Value $reportText -Encoding UTF8
if ($env:GITHUB_WORKSPACE) { Set-Location $env:GITHUB_WORKSPACE }
Set-Content -Path 'CONFIG_PLASMA5.txt' -Value $reportText -Encoding UTF8
Set-Content -Path 'REINSTALAR_PLASMA.txt' -Value $ids -Encoding UTF8
git config user.name 'config-plasma'
git config user.email 'config-plasma@localhost'
git add CONFIG_PLASMA5.txt REINSTALAR_PLASMA.txt
git commit -m "config plasma5 persistencia $stamp" 2>&1 | Out-Null
for ($i = 0; $i -lt 5; $i++) {
  git pull --rebase -X theirs origin main 2>&1 | Out-Null
  git push origin HEAD:main 2>&1 | Out-Null
  if ($LASTEXITCODE -eq 0) { break }
  Start-Sleep -Seconds 3
}
Add-Rep "publicacao: push rc=$LASTEXITCODE"
exit 0
