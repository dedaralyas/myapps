param([string]$To = "$env:LOCALAPPDATA\AppFolder", [string]$Startup = [Environment]::GetFolderPath('Startup'))
Get-CimInstance Win32_Process -Filter "Name='pwsh.exe'" | Where-Object { $_.CommandLine -like "*$To\appfolder.ps1*" } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }
Start-Sleep 1
Remove-Item (Join-Path $Startup 'My apps folder.lnk') -ErrorAction SilentlyContinue
foreach ($f in 'appfolder.ps1', 'appfolder.log', 'apps.json', 'folder.ico') { Remove-Item (Join-Path $To $f) -ErrorAction SilentlyContinue }
if ((Test-Path $To) -and -not (Get-ChildItem $To -Force)) { Remove-Item $To }
Write-Host 'My apps is removed. If its icon is still pinned, hold it and choose Unpin from taskbar.' -ForegroundColor Green
