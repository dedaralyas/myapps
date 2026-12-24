# My apps

A folder of apps on the Windows 11 taskbar: one icon, tap it and your apps open above it. Tap **+** to choose the apps.

**Install** (paste in cmd):

```
pwsh -c "irm https://github.com/dedaralyas/myapps/raw/main/i | iex"
```

It needs PowerShell 7, free from Microsoft:

```
winget install 9MZ1SNWT0N5D --source msstore
```

It is a small homemade script. It sends nothing online, and you can read all of it here. To remove it, download this page as a zip and open `Uninstall.cmd`.

## More apps

A menu that installs apps from their official sources with winget. Type the numbers you want (paste in cmd):

```
powershell -c "irm https://github.com/dedaralyas/myapps/raw/main/apps | iex"
```
