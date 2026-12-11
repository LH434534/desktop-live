# Excluir o bot Caio do Windows
$ErrorActionPreference='Continue'
$stamp=(Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object {$_.CommandLine -like '*caio_humano*'} | ForEach-Object {Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue}
Start-Sleep -Seconds 2
try{Unregister-ScheduledTask -TaskName 'CaioHumano' -Confirm:$false -ErrorAction SilentlyContinue}catch{}
Remove-Item 'C:\Users\winuser\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\Caio-Humano.bat' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\winuser\Documents\Caio-Humano' -Recurse -Force -ErrorAction SilentlyContinue
$restou = Get-CimInstance Win32_Process -Filter "Name='pythonw.exe' OR Name='python.exe'" | Where-Object {$_.CommandLine -like '*caio_humano*'}
$pasta = Test-Path 'C:\Users\winuser\Documents\Caio-Humano'
$linhas=@('CAIO EXCLUIDO DO WINDOWS',"data_utc : $stamp","processo : $(if($restou){'AINDA RODANDO'}else{'nenhum'})","pasta : $(if($pasta){'ainda existe'}else{'apagada'})",'tarefa/atalho: removidos')
try{Set-Location $env:GITHUB_WORKSPACE; [System.IO.File]::WriteAllLines('CAIO.txt',[string[]]$linhas,(New-Object System.Text.UTF8Encoding($false))); git add -f CAIO.txt 2>&1|Out-Null; git commit -m "caio excluido $stamp" 2>&1|Out-Null; for($i=1;$i -le 5;$i++){git pull --rebase -X theirs origin main 2>&1|Out-Null; git push origin HEAD:main 2>&1|Out-Null; if($LASTEXITCODE -eq 0){break}; Start-Sleep -Seconds ($i*2)}}catch{}
exit 0
