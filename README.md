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
| Brave | `winget install XP8C9QZMS2PC1T` |
| ChatGPT | `winget install 9PLM9XGG6VKS` |
| Claude | `winget install Anthropic.Claude` |
| Cursor | `winget install Anysphere.Cursor` |
| Discord | `winget install XPDC2RH70K22MN` |
| Dropshelf | `winget install 9MZPC6P14L7N` |
| EarTrumpet | `winget install File-New-Project.EarTrumpet` |
| File Pilot | `winget install Voidstar.FilePilot` |
| Files | `winget install FilesCommunity.Files` |
| FluentWeather | `winget install 9PFD136M8457` |
| Git | `winget install Git.Git` |
| Google Chrome | `winget install Google.Chrome` |
| iCloud | `winget install 9PKTQ5699M62` |
| iMazing | `winget install DigiDNA.iMazing` |
| Instagram | `winget install 9NBLGGH5L9XT` |
| IPTV Player Zero | `winget install 9P921Z1KFSV9` |
| iTunes | `winget install Apple.iTunes` |
| Microsoft Journal | `winget install 9N318R854RHH` |
| Node.js | `winget install OpenJS.NodeJS.LTS` |
| Ollama | `winget install Ollama.Ollama` |
| OneNote | `winget install XPFFZHVGQWWLHB` |
| Poe | `winget install Quora.Poe` |
| PowerShell | `winget install 9MZ1SNWT0N5D` |
| PowerToys | `winget install Microsoft.PowerToys` |
| Proton Mail | `winget install Proton.ProtonMail` |
| Python | `winget install Python.Python.3.13` |
| QuickLook | `winget install 9NV4BS3L1H4S` |
| Rainmeter | `winget install Rainmeter.Rainmeter` |
| Rufus | `winget install Rufus.Rufus` |
| Screenbox | `winget install 9NTSNMSVCB5L` |
| Spotify | `winget install Spotify.Spotify` |
| Sucrose Wallpaper Engine | `winget install Taiizor.SucroseWallpaperEngine` |
| Tailscale | `winget install Tailscale.Tailscale` |
| Telegram | `winget install Telegram.TelegramDesktop` |
| TeraBox | `winget install Baidu.TeraBox` |
| TradingView | `winget install TradingView.TradingViewDesktop` |
| Twinkle Tray | `winget install xanderfrangos.twinkletray` |
| UltraPad | `winget install 9N4RS1Z70SQ0` |
| UniGetUI | `winget install XPFFTQ032PTPHF` |
| WhatsApp | `winget install 9NKSQGP7F2NH` |
| Windhawk | `winget install RamenSoftware.Windhawk` |
| Wintoys | `winget install 9P8LTPGCBZXD` |

**All 45 at once** (paste in cmd):

```
curl -Lo apps.json https://github.com/dedaralyas/myapps/raw/main/apps.json && winget import apps.json
```

**Office** (Microsoft 365 for home: Word, Excel, PowerPoint and more, from Microsoft). It is not in the list above, so it has its own line:

```
curl -Lo %PUBLIC%\office.xml https://github.com/dedaralyas/myapps/raw/main/office.xml && winget install Microsoft.Office --override "/configure %PUBLIC%\office.xml"
```

You need your own Microsoft 365 subscription: open Word afterwards and sign in.
Every app comes from its official source, not from this page.

## Kurdish Sorani fonts for Office

23 free fonts with every Sorani letter (ڕ ڵ ۆ ێ ە and the rest).

**1. Download:**

```
curl -Lo %PUBLIC%\sorani.zip https://github.com/dedaralyas/myapps/raw/main/sorani.zip && tar -xf %PUBLIC%\sorani.zip -C %PUBLIC%
```

**2. Put them in Office:**

```
%PUBLIC%\sorani\Install.cmd
```

Then close Word, Excel and PowerPoint and open them again. Fonts: Amiri, Aref Ruqaa, Beiruti, Estedad, Harmattan, IBM Plex Sans Arabic, Jomhuria, Katibeh, Kufam, Lateef, Mada, Marhey, Mirza, Noto Kufi Arabic, Noto Naskh Arabic, Noto Nastaliq Urdu, Noto Sans Arabic, Parastoo, Playpen Sans Arabic, Reem Kufi, Scheherazade New, Vazirmatn, Zain. They come from [Google Fonts](https://github.com/google/fonts) under the SIL Open Font License (inside the zip).
