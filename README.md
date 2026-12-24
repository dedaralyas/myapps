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

**One app:** paste its line in cmd.

| App | Line |
|---|---|
| 7-Zip | `winget install 7zip.7zip` |
| Antigravity | `winget install Google.Antigravity` |
| Blip | `winget install 9N7JSXC1SJK6` |
| ChatGPT | `winget install 9PLM9XGG6VKS` |
| Claude | `winget install Anthropic.Claude` |
| Cursor | `winget install Anysphere.Cursor` |
| Dropshelf | `winget install 9MZPC6P14L7N` |
| File Pilot | `winget install Voidstar.FilePilot` |
| FluentWeather | `winget install 9PFD136M8457` |
| Git | `winget install Git.Git` |
| iMazing | `winget install DigiDNA.iMazing` |
| iTunes | `winget install Apple.iTunes` |
| Node.js | `winget install OpenJS.NodeJS.LTS` |
| Ollama | `winget install Ollama.Ollama` |
| Poe | `winget install Quora.Poe` |
| PowerToys | `winget install Microsoft.PowerToys` |
| QuickLook | `winget install 9NV4BS3L1H4S` |
| Rainmeter | `winget install Rainmeter.Rainmeter` |
| Rufus | `winget install Rufus.Rufus` |
| Screenbox | `winget install 9NTSNMSVCB5L` |
| Spotify | `winget install Spotify.Spotify` |
| Sucrose Wallpaper Engine | `winget install Taiizor.SucroseWallpaperEngine` |
| Tailscale | `winget install Tailscale.Tailscale` |
| TeraBox | `winget install Baidu.TeraBox` |
| TradingView | `winget install TradingView.TradingViewDesktop` |
| Twinkle Tray | `winget install xanderfrangos.twinkletray` |
| Windhawk | `winget install RamenSoftware.Windhawk` |
| Wintoys | `winget install 9P8LTPGCBZXD` |

**All 28 at once** (paste in cmd):

```
curl -Lo apps.json https://github.com/dedaralyas/myapps/raw/main/apps.json && winget import apps.json
```

Every app comes from its official source, not from this page.
