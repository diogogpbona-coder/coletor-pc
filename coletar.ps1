$l = Read-Host "Nome da loja"
$c = Get-CimInstance Win32_Processor | Select-Object -First 1
$r = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB,1)
$d = [math]::Round((Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | Measure-Object Size -Sum).Sum/1GB,0)
$s = (Get-CimInstance Win32_OperatingSystem).Caption
$b = @{loja=$l;pc=$env:COMPUTERNAME;so=$s;cpu=$c.Name.Trim();ram_gb=$r;hd_gb=$d;data=(Get-Date -f "yyyy-MM-dd HH:mm")} | ConvertTo-Json -Compress
$h = @{"ngrok-skip-browser-warning"="1"}
try { Invoke-RestMethod -Uri "https://cytopathological-maranda-vaunting.ngrok-free.dev" -Method POST -Body $b -ContentType "application/json" -Headers $h | Out-Null; Write-Host "Enviado com sucesso!" -f Green } catch { Write-Host "Erro ao enviar." -f Red }

