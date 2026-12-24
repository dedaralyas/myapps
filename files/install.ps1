param([string]$To = "$env:LOCALAPPDATA\AppFolder", [string]$Startup = [Environment]::GetFolderPath('Startup'), [switch]$NoStart)
$ErrorActionPreference = 'Stop'
try {
  $exe = "$env:LOCALAPPDATA\Microsoft\WindowsApps\pwsh.exe", "$env:ProgramFiles\PowerShell\7\pwsh.exe" | Where-Object { Test-Path $_ } | Select-Object -First 1
  if (-not $exe) {
    Write-Host 'My apps needs the free PowerShell app from Microsoft.' -ForegroundColor Yellow
    Write-Host 'The Microsoft Store opens now. Install PowerShell there, then open Install again.'
    Start-Process 'ms-windows-store://pdp/?ProductId=9MZ1SNWT0N5D'; exit 1
  }
  $null = New-Item -ItemType Directory -Force $To
  Copy-Item (Join-Path $PSScriptRoot 'appfolder.ps1') $To -Force
  $l = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $Startup 'My apps folder.lnk'))
  $l.TargetPath = "$env:SystemRoot\System32\conhost.exe"; $l.WindowStyle = 7
  $l.Arguments = "--headless `"$exe`" -NoProfile -STA -ExecutionPolicy Bypass -File `"$To\appfolder.ps1`""; $l.Save()
  if (-not $NoStart) { Invoke-Item $l.FullName }
  Write-Host 'Done. The My apps icon appears on the taskbar in a few seconds.' -ForegroundColor Green
  Write-Host 'Tap it, then tap + to choose your apps. To keep its place: hold the icon and choose Pin to taskbar.'
} catch { Write-Host "It did not work: $_" -ForegroundColor Red; exit 1 }
