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

## Most needed on a new PC

| App | What for | Line |
|---|---|---|
| Microsoft Visual C++ (x64) | many apps and games need it | `winget install Microsoft.VCRedist.2015+.x64` |
| .NET Desktop Runtime 8 | many apps need it | `winget install Microsoft.DotNet.DesktopRuntime.8` |
| WebView2 | many apps need it | `winget install Microsoft.EdgeWebView2Runtime` |
| Java | for Java apps | `winget install Oracle.JavaRuntimeEnvironment` |
| VLC | plays every video | `winget install VideoLAN.VLC` |
| Adobe Acrobat Reader | PDF files | `winget install Adobe.Acrobat.Reader.64-bit` |
| LibreOffice | free Word, Excel, PowerPoint | `winget install TheDocumentFoundation.LibreOffice` |
| Everything | finds any file fast | `winget install voidtools.Everything` |
| Malwarebytes | checks for viruses | `winget install Malwarebytes.Malwarebytes` |
| Bitwarden | saves passwords | `winget install Bitwarden.Bitwarden` |

**All 10 at once** (paste in cmd):

```
winget install Microsoft.VCRedist.2015+.x64 Microsoft.DotNet.DesktopRuntime.8 Microsoft.EdgeWebView2Runtime Oracle.JavaRuntimeEnvironment VideoLAN.VLC Adobe.Acrobat.Reader.64-bit TheDocumentFoundation.LibreOffice voidtools.Everything Malwarebytes.Malwarebytes Bitwarden.Bitwarden
```

## Most used apps

| App | What for | Line |
|---|---|---|
| Firefox | browser | `winget install Mozilla.Firefox` |
| Opera | browser | `winget install Opera.Opera` |
| Zoom | video calls | `winget install Zoom.Zoom` |
| Viber | messages and calls | `winget install Rakuten.Viber` |
| Signal | private messages | `winget install OpenWhisperSystems.Signal` |
| Slack | work chat | `winget install SlackTechnologies.Slack` |
| Thunderbird | email | `winget install Mozilla.Thunderbird` |
| Netflix | films and series | `winget install 9WZDNCRFJ3TJ` |
| TikTok | videos | `winget install 9NH2GPH4JZS4` |
| Canva | easy design | `winget install Canva.Canva` |
| CapCut | edit videos | `winget install ByteDance.CapCut` |
| OBS Studio | record the screen | `winget install OBSProject.OBSStudio` |
| HandBrake | convert videos | `winget install HandBrake.HandBrake` |
| Audacity | edit sound | `winget install Audacity.Audacity` |
| GIMP | edit photos | `winget install GIMP.GIMP.3` |
| Paint.NET | edit photos, simple | `winget install dotPDN.PaintDotNet` |
| Krita | drawing | `winget install KDE.Krita` |
| Blender | 3D | `winget install BlenderFoundation.Blender` |
| ShareX | screenshots | `winget install ShareX.ShareX` |
| Lively Wallpaper | moving wallpapers | `winget install rocksdanister.LivelyWallpaper` |
| Steam | games | `winget install Valve.Steam` |
| Dropbox | files online | `winget install Dropbox.Dropbox` |
| Google Drive | files online | `winget install Google.GoogleDrive` |
| AnyDesk | control another PC | `winget install AnyDesk.AnyDesk` |
| TeamViewer | control another PC | `winget install TeamViewer.TeamViewer` |
| WinRAR | zip and rar files | `winget install RARLab.WinRAR` |
| Notion | notes and plans | `winget install Notion.Notion` |
| Obsidian | notes | `winget install Obsidian.Obsidian` |
| Notepad++ | text and code | `winget install Notepad++.Notepad++` |
| Visual Studio Code | code | `winget install Microsoft.VisualStudioCode` |
| CrystalDiskInfo | disk health | `winget install CrystalDewWorld.CrystalDiskInfo` |
| HWiNFO | PC details | `winget install REALiX.HWiNFO` |

## Chrome extensions

Paste a line in cmd. It opens the extension in the Chrome Web Store, then tap **Add to Chrome**.

| Extension | What for | Line |
|---|---|---|
| uBlock Origin Lite | blocks ads | `start chrome https://chromewebstore.google.com/detail/ddkjiahejlhfcafbddmgiahcphecmpfh` |
| Adblock Plus | blocks ads (choose only one ad blocker) | `start chrome https://chromewebstore.google.com/detail/cfhdojbkjhnklbpkdaibdccddilifddb` |
| Privacy Badger | stops tracking | `start chrome https://chromewebstore.google.com/detail/pkehgijcmpdhfbdbbnkijodmdjhbjlgp` |
| Bitwarden | saves passwords | `start chrome https://chromewebstore.google.com/detail/nngceckbapebfimnlniiiahkandclblb` |
| Dark Reader | makes every site dark | `start chrome https://chromewebstore.google.com/detail/eimadpbcbfnmbkopoojfekhnkhdbieeh` |
| Google Translate | translates pages | `start chrome https://chromewebstore.google.com/detail/aapbdbdomjkkjkaonfhkkikfgjllcleb` |
| Grammarly | corrects English writing | `start chrome https://chromewebstore.google.com/detail/kbfnbcaeplbcioakkpcpgfkobkghlhen` |
| LanguageTool | corrects many languages | `start chrome https://chromewebstore.google.com/detail/oldceeleldhonbafppcapldpdifcinji` |
| SponsorBlock | skips sponsors in YouTube videos | `start chrome https://chromewebstore.google.com/detail/mnjggcdmjocbbbhaepdhchncahnbgone` |
| Return YouTube Dislike | shows dislikes on YouTube | `start chrome https://chromewebstore.google.com/detail/gebbhagfogifgggkldgodflihgfeippi` |
| Unhook | hides YouTube Shorts and suggestions | `start chrome https://chromewebstore.google.com/detail/khncfooichmfjbepaaaebmommgaepoid` |
| Video Speed Controller | plays videos faster or slower | `start chrome https://chromewebstore.google.com/detail/nffaoalbilbmmfgbnbgppjihopabppdk` |
| Picture-in-Picture | video in a small window, by Google | `start chrome https://chromewebstore.google.com/detail/hkgfoiooedgoejojocmhlaklaeopbecg` |
| Volume Master | makes sound louder | `start chrome https://chromewebstore.google.com/detail/jghecgabfgfdldnmbfkhmffcabddioke` |
| GoFullPage | picture of a whole page | `start chrome https://chromewebstore.google.com/detail/fdpohaocaechififmbbbbbknoalclacl` |
| OneTab | puts all tabs in one list | `start chrome https://chromewebstore.google.com/detail/chphlpgkkbolifaimnlloiipkdnihall` |
| Momentum | beautiful new tab | `start chrome https://chromewebstore.google.com/detail/laookkfknpbbblfpciffpaejjkokdgca` |
| Google Keep | notes | `start chrome https://chromewebstore.google.com/detail/lpcaedmchfhocbbapmcbpinfpgnhiddi` |
| Save to Google Drive | saves pages and pictures | `start chrome https://chromewebstore.google.com/detail/gmbmikajjgmnabiglmofipeabaddhgne` |
| Google Docs Offline | Google Docs without internet | `start chrome https://chromewebstore.google.com/detail/ghbmnnjooekpmoecnnnilnnbdlolhkhi` |
| ColorZilla | picks colours from a page | `start chrome https://chromewebstore.google.com/detail/bhlhnicpbhignbdhedgjhgdocnmhomnp` |
| Tampermonkey | runs small scripts, for experts | `start chrome https://chromewebstore.google.com/detail/dhdgffkkebhmkfjojejmpbldmpobfkfo` |

**The best 5 at once** (opens 5 tabs):

```
start chrome https://chromewebstore.google.com/detail/ddkjiahejlhfcafbddmgiahcphecmpfh https://chromewebstore.google.com/detail/nngceckbapebfimnlniiiahkandclblb https://chromewebstore.google.com/detail/eimadpbcbfnmbkopoojfekhnkhdbieeh https://chromewebstore.google.com/detail/aapbdbdomjkkjkaonfhkkikfgjllcleb https://chromewebstore.google.com/detail/mnjggcdmjocbbbhaepdhchncahnbgone
```

## Handy cmd commands

Open **cmd** (press Start, type cmd), then type a line and press Enter. These work on any Windows PC.

**Apps**

| Does | Line |
|---|---|
| Show all your apps | `winget list` |
| Remove an app | `winget uninstall "Rainmeter"` |
| Update all apps | `winget upgrade --all` |

**Turn off / restart**

| Does | Line |
|---|---|
| Restart now | `shutdown /r /t 0` |
| Shut down now | `shutdown /s /t 0` |
| Shut down in 1 hour | `shutdown /s /t 3600` |
| Cancel the timer | `shutdown /a` |

**Wi-Fi passwords** — shows the names and passwords of every Wi-Fi this PC has joined (English Windows). Don't show it to others.

```
for /f "tokens=1,* delims=:" %a in ('netsh wlan show profiles ^| findstr /c:"All User Profile"') do @for /f "tokens=*" %c in ("%b") do @netsh wlan show profile name="%c" key=clear | findstr /c:"SSID name" /c:"Key Content"
```

One Wi-Fi only:

```
netsh wlan show profile name="WIFI NAME" key=clear
```

**Useful**

| Does | Line |
|---|---|
| Battery report (says where the file is) | `powercfg /batteryreport` |
| Close a frozen app | `taskkill /im notepad.exe /f` |
| Fix websites that won't open | `ipconfig /flushdns` |
| All your PC's details | `systeminfo` |
| Find a file by name | `dir /s /b "%USERPROFILE%\*sorani*"` |
| Open all your apps in one window | `explorer shell:AppsFolder` |

**Just for fun**

| Does | Line |
|---|---|
| Green hacker text (`color` puts it back) | `color 0a` |
| Make the PC talk | `powershell -c "(New-Object -ComObject SAPI.SpVoice).Speak('Hello boss')"` |
| The weather in cmd | `curl wttr.in` |
| Falling green numbers (close window to stop) | `color 0a & for /l %i in (0,0,1) do @echo %random%%random%%random%%random%` |

**Be careful:** never paste `del`, `rd`, `format` or `diskpart` from the internet. They can erase files for good.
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
