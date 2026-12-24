$code = {
# A folder of apps on the taskbar: one icon, tap it and your apps open above it. "+" chooses the apps.
param([switch]$Open)
$ErrorActionPreference = 'Stop'
$log = Join-Path $PSScriptRoot 'appfolder.log'; $save = Join-Path $PSScriptRoot 'apps.json'; $ico = Join-Path $PSScriptRoot 'folder.ico'
$created = $false
$mutex = New-Object Threading.Mutex($true, 'Local\AppFolder', [ref]$created)
if (-not $created) { exit }
try {
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Xaml
Add-Type -ReferencedAssemblies ([Windows.Window].Assembly.Location), ([Windows.UIElement].Assembly.Location), ([Windows.Rect].Assembly.Location), ([Windows.Markup.XamlReader].Assembly.Location), ([Xaml.XamlReader].Assembly.Location), 'System.Runtime', 'System.Runtime.InteropServices', 'System.ObjectModel' -IgnoreWarnings -WarningAction SilentlyContinue -TypeDefinition @'
using System; using System.Runtime.InteropServices; using System.Windows; using System.Windows.Interop; using System.Windows.Media; using System.Windows.Media.Imaging;
namespace Folder {
[StructLayout(LayoutKind.Sequential)] public struct SIZE { public int w, h; }
[StructLayout(LayoutKind.Sequential)] public struct PT { public int x, y; }
[StructLayout(LayoutKind.Sequential)] public struct RECT { public int l, t, r, b; }
[StructLayout(LayoutKind.Sequential)] public struct KEY { public Guid f; public uint id; }
[StructLayout(LayoutKind.Sequential)] public struct VAR { public ushort vt, a, b, c; public IntPtr p, q; }
[ComImport, Guid("bcc18b79-ba16-442f-80c4-8a59c30c463b"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface IImage { [PreserveSig] int GetImage(SIZE s, int flags, out IntPtr h); }
[ComImport, Guid("886d8eeb-8cf2-4446-8d02-cdba1dbdcf99"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)] interface IStore { [PreserveSig] int GetCount(out uint n); [PreserveSig] int GetAt(uint i, out KEY k); [PreserveSig] int GetValue(ref KEY k, out VAR v); [PreserveSig] int SetValue(ref KEY k, ref VAR v); [PreserveSig] int Commit(); }
public static class Win {
  [DllImport("shell32.dll", CharSet = CharSet.Unicode)] static extern int SHCreateItemFromParsingName(string n, IntPtr b, ref Guid g, [MarshalAs(UnmanagedType.Interface)] out object o);
  [DllImport("shell32.dll")] static extern int SHGetPropertyStoreForWindow(IntPtr h, ref Guid g, [MarshalAs(UnmanagedType.Interface)] out object o);
  [DllImport("gdi32.dll")] static extern bool DeleteObject(IntPtr h);
  [DllImport("user32.dll")] public static extern bool GetCursorPos(out PT p);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr FindWindow(string c, string w);
  [DllImport("kernel32.dll")] static extern bool SetProcessWorkingSetSize(IntPtr p, IntPtr a, IntPtr b);
  // give memory back to Windows while the folder is closed
  public static void Trim() { GC.Collect(2, GCCollectionMode.Aggressive, true, true); SetProcessWorkingSetSize((IntPtr)(-1), (IntPtr)(-1), (IntPtr)(-1)); }
  public static ImageSource Icon(string id) {
    object o; Guid g = typeof(IImage).GUID; IntPtr h; SIZE s; s.w = s.h = 96;
    if (SHCreateItemFromParsingName("shell:AppsFolder\\" + id, IntPtr.Zero, ref g, out o) != 0) return null;
    if (((IImage)o).GetImage(s, 4, out h) != 0) return null;
    try { var b = Imaging.CreateBitmapSourceFromHBitmap(h, IntPtr.Zero, Int32Rect.Empty, BitmapSizeOptions.FromEmptyOptions()); b.Freeze(); return b; } finally { DeleteObject(h); }
  }
  // own identity on the taskbar, so the icon can also be pinned
  public static void Identity(IntPtr hwnd, string id, string cmd, string name, string icon) {
    object o; Guid g = typeof(IStore).GUID; if (SHGetPropertyStoreForWindow(hwnd, ref g, out o) != 0) return; var s = (IStore)o;
    uint[] k = { 2, 4, 3, 5 }; string[] v = { cmd, name, icon, id };
    for (int i = 0; i < 4; i++) { KEY y; y.f = new Guid("9F4C2855-9F79-4B39-A8D0-E1D42DE1D5F3"); y.id = k[i]; var x = new VAR(); x.vt = 31; x.p = Marshal.StringToCoTaskMemUni(v[i]); s.SetValue(ref y, ref x); Marshal.FreeCoTaskMem(x.p); }
    s.Commit();
  }
}
public class App {
  public string Id { get; set; } public string Name { get; set; } public override string ToString() { return Name; } ImageSource icon; bool tried;
  public ImageSource Icon { get { if (!tried) { tried = true; try { icon = Win.Icon(Id); } catch { } } return icon; } }
}
}
'@
# the icon: a dark rounded folder with four small coloured apps
$dv = New-Object Windows.Media.DrawingVisual; $dc = $dv.RenderOpen(); $bc = New-Object Windows.Media.BrushConverter
$dc.DrawRoundedRectangle($bc.ConvertFrom('#FF4A4458'), $null, (New-Object Windows.Rect 12, 12, 232, 232), 52, 52)
$n = 0; foreach ($c in '#FFB18CFF', '#FF6CC7FF', '#FFFF8FB8', '#FF9FD89F') { $dc.DrawRoundedRectangle($bc.ConvertFrom($c), $null, (New-Object Windows.Rect (46 + 88 * ($n % 2)), (46 + 88 * [math]::Floor($n / 2)), 76, 76), 22, 22); $n++ }
$dc.Close(); $bmp = New-Object Windows.Media.Imaging.RenderTargetBitmap 256, 256, 96, 96, ([Windows.Media.PixelFormats]::Pbgra32); $bmp.Render($dv)
if (-not (Test-Path $ico)) {
  $e = New-Object Windows.Media.Imaging.PngBitmapEncoder; $e.Frames.Add([Windows.Media.Imaging.BitmapFrame]::Create($bmp)); $ms = New-Object IO.MemoryStream; $e.Save($ms); $png = $ms.ToArray()
  [IO.File]::WriteAllBytes($ico, [byte[]](@(0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 32, 0) + [BitConverter]::GetBytes([int]$png.Length) + [BitConverter]::GetBytes([int]22) + $png))
}
[xml]$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Title="My apps" WindowStyle="None" ResizeMode="CanMinimize" AllowsTransparency="True" Background="Transparent" Topmost="True" WindowState="Minimized" ShowActivated="False" FontFamily="Segoe UI Variable Text" FontSize="13" UseLayoutRounding="True">
 <Window.Resources>
  <Style x:Key="Tile" TargetType="Button"><Setter Property="Foreground" Value="White"/><Setter Property="Focusable" Value="False"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
   <Border x:Name="b" CornerRadius="8" Background="#01FFFFFF"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
   <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Background" Value="#18FFFFFF"/></Trigger><Trigger Property="IsPressed" Value="True"><Setter TargetName="b" Property="Background" Value="#30FFFFFF"/></Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter></Style>
  <Style x:Key="Row" TargetType="ListBoxItem"><Setter Property="Foreground" Value="White"/><Setter Property="Template"><Setter.Value><ControlTemplate TargetType="ListBoxItem">
   <Border x:Name="b" CornerRadius="8" Background="#01FFFFFF" Padding="10,7" Margin="0,1,6,1"><DockPanel>
    <Border DockPanel.Dock="Right" Width="22" Height="22" CornerRadius="11" BorderBrush="#80FFFFFF" BorderThickness="1.5" x:Name="o"><TextBlock x:Name="t" Text="&#xE73E;" FontFamily="Segoe Fluent Icons" FontSize="12" Foreground="Black" HorizontalAlignment="Center" VerticalAlignment="Center" Visibility="Collapsed"/></Border>
    <Image DockPanel.Dock="Left" Source="{Binding Icon}" Width="28" Height="28" RenderOptions.BitmapScalingMode="HighQuality"/><TextBlock Text="{Binding Name}" Margin="12,0" VerticalAlignment="Center" TextTrimming="CharacterEllipsis"/></DockPanel></Border>
   <ControlTemplate.Triggers><Trigger Property="IsSelected" Value="True"><Setter TargetName="b" Property="Background" Value="#18FFFFFF"/><Setter TargetName="o" Property="Background" Value="#FF9FD89F"/><Setter TargetName="o" Property="BorderBrush" Value="#FF9FD89F"/><Setter TargetName="t" Property="Visibility" Value="Visible"/></Trigger></ControlTemplate.Triggers>
  </ControlTemplate></Setter.Value></Setter></Style>
 </Window.Resources>
 <Border x:Name="Root" Margin="18" CornerRadius="12" Background="#FF202020" BorderBrush="#FF3D3D3D" BorderThickness="1" Opacity="0" RenderTransformOrigin="0.5,1">
  <Border.Effect><DropShadowEffect BlurRadius="18" ShadowDepth="3" Opacity="0.5"/></Border.Effect>
  <Border.RenderTransform><ScaleTransform x:Name="Zoom"/></Border.RenderTransform>
  <Grid Margin="12">
   <ScrollViewer x:Name="Home2" VerticalScrollBarVisibility="Hidden" PanningMode="VerticalOnly"><WrapPanel x:Name="Tiles"/></ScrollViewer>
   <DockPanel x:Name="Pick" Visibility="Collapsed">
    <DockPanel DockPanel.Dock="Top" Margin="8,2,4,10"><Button x:Name="Done" DockPanel.Dock="Right" Style="{StaticResource Tile}" Width="76" Height="34"><TextBlock Text="Done" FontWeight="SemiBold" Foreground="#FF9FD89F" FontSize="14"/></Button><TextBlock Text="Choose apps" FontSize="16" FontWeight="SemiBold" Foreground="White" VerticalAlignment="Center"/></DockPanel>
    <ListBox x:Name="All" SelectionMode="Multiple" Background="Transparent" BorderThickness="0" ItemContainerStyle="{StaticResource Row}" ScrollViewer.HorizontalScrollBarVisibility="Disabled" ScrollViewer.VerticalScrollBarVisibility="Hidden" ScrollViewer.PanningMode="VerticalOnly" VirtualizingPanel.ScrollUnit="Pixel" VirtualizingPanel.VirtualizationMode="Recycling"/>
   </DockPanel>
  </Grid>
 </Border>
</Window>
'@
$w = [Windows.Markup.XamlReader]::Load((New-Object Xml.XmlNodeReader $xaml))
foreach ($k in 'Root', 'Zoom', 'Home2', 'Tiles', 'Pick', 'Done', 'All') { Set-Variable $k $w.FindName($k) }
$w.Icon = $bmp
$script:mine = New-Object Collections.Generic.List[Folder.App]; $script:ready = $false; $script:closedAt = [DateTime]::MinValue
if (Test-Path $save) { foreach ($a in (Get-Content $save -Raw | ConvertFrom-Json)) { $script:mine.Add([Folder.App]@{ Id = $a.Id; Name = $a.Name }) } }
function Note($t) { try { "$(Get-Date -Format 'dd-MM HH:mm:ss') $t" | Add-Content $log } catch { } }
function Save-Mine { ConvertTo-Json @($script:mine | ForEach-Object { @{ Id = $_.Id; Name = $_.Name } }) | Set-Content $save }
function Set-Size([bool]$pick) {
  $rows = [math]::Min(4, [math]::Ceiling(($script:mine.Count + 1) / 4))
  $cols = if ($pick) { 4 } else { [math]::Max(2, [math]::Min(4, $script:mine.Count + 1)) }; $w.Width = 18 * 2 + 30 + $cols * 92; $w.Height = 18 * 2 + 30 + $(if ($pick) { 480 } else { $rows * 92 })
  $dpi = [Windows.Media.VisualTreeHelper]::GetDpi($w).DpiScaleX; $r = New-Object Folder.RECT; $null = [Folder.Win]::GetWindowRect([Folder.Win]::FindWindow('Shell_TrayWnd', $null), [ref]$r)
  $w.Top = $r.t / $dpi - $w.Height + 18 - 10
  $w.Left = [math]::Max(-8, [math]::Min($r.r / $dpi - $w.Width + 8, $script:center / $dpi - $w.Width / 2))
}
function New-Tile($pic, $name, $act) {
  $b = New-Object Windows.Controls.Button; $b.Style = $w.FindResource('Tile'); $b.Width = 88; $b.Height = 88; $b.Margin = 2; $b.ToolTip = $name
  $s = New-Object Windows.Controls.StackPanel; $null = $s.Children.Add($pic)
  $t = New-Object Windows.Controls.TextBlock; $t.Text = $name; $t.FontSize = 12; $t.MaxWidth = 80; $t.Margin = '0,7,0,0'; $t.TextTrimming = 'CharacterEllipsis'; $t.HorizontalAlignment = 'Center'; $null = $s.Children.Add($t)
  $b.Content = $s; $b.Add_Click($act); $null = $Tiles.Children.Add($b); $b
}
function Show-Home {
  $Tiles.Children.Clear()
  foreach ($a in $script:mine) {
    $i = New-Object Windows.Controls.Image; $i.Source = $a.Icon; $i.Width = $i.Height = 40; [Windows.Media.RenderOptions]::SetBitmapScalingMode($i, 'HighQuality')
    (New-Tile $i $a.Name { param($s, $e) $id = $s.Tag; $w.WindowState = 'Minimized'
      try { Start-Process "shell:AppsFolder\$id"; Note "started $id" } catch { Note "could not start ${id}: $_" } }).Tag = $a.Id
  }
  $p = New-Object Windows.Controls.TextBlock; $p.Text = [string][char]0xE710; $p.FontFamily = 'Segoe Fluent Icons'; $p.FontSize = 24; $p.Height = 40; $p.Padding = '0,8,0,0'; $p.HorizontalAlignment = 'Center'
  $null = New-Tile $p $(if ($script:mine.Count) { 'Edit' } else { 'Add apps' }) { Show-Pick }
  $Pick.Visibility = 'Collapsed'; $Home2.Visibility = 'Visible'; Set-Size $false
}
function Show-Pick {
  $script:ready = $false; $All.Items.Clear(); $seen = @{}
  $list = foreach ($i in (New-Object -ComObject Shell.Application).NameSpace('shell:AppsFolder').Items()) {
    if ($i.Path -match '^https?:|\.(html?|txt|chm|url|pdf|rtf)$' -or $i.Name -match '^(uninstall|readme)') { continue }
    [Folder.App]@{ Id = $i.Path; Name = $i.Name }
  }
  foreach ($a in ($list | Sort-Object Name)) { if ($seen[$a.Id]) { continue }; $seen[$a.Id] = 1; $null = $All.Items.Add($a); if ($script:mine.Id -contains $a.Id) { $null = $All.SelectedItems.Add($a) } }
  $Home2.Visibility = 'Collapsed'; $Pick.Visibility = 'Visible'; Set-Size $true; $script:ready = $true
}
$All.Add_SelectionChanged({ param($s, $e)
  if (-not $script:ready) { return }
  foreach ($a in $e.AddedItems) { if ($script:mine.Id -notcontains $a.Id) { $script:mine.Add($a) } }
  foreach ($a in $e.RemovedItems) { $null = $script:mine.RemoveAll([Predicate[Folder.App]] { param($m) $m.Id -eq $a.Id }) }
  Save-Mine })
$Done.Add_Click({ Show-Home })
$rest = New-Object Windows.Threading.DispatcherTimer; $rest.Interval = [TimeSpan]::FromSeconds(3); $rest.Add_Tick({ $rest.Stop(); [Folder.Win]::Trim() }); $rest.Start()
$w.Add_StateChanged({
  try {
    if ($w.WindowState -eq 'Minimized') { $Root.BeginAnimation([Windows.UIElement]::OpacityProperty, $null); $Root.Opacity = 0; $script:closedAt = [DateTime]::Now; $script:ready = $false; $All.Items.Clear(); $rest.Start(); return }
    $rest.Stop()
    $w.WindowState = 'Normal'
    $c = New-Object Folder.PT; $null = [Folder.Win]::GetCursorPos([ref]$c); $r = New-Object Folder.RECT; $null = [Folder.Win]::GetWindowRect([Folder.Win]::FindWindow('Shell_TrayWnd', $null), [ref]$r)
    # a second tap on the icon closes the folder
    if ($c.y -ge $r.t -and ([DateTime]::Now - $script:closedAt).TotalMilliseconds -lt 350) { $w.WindowState = 'Minimized'; return }
    $script:center = if ($c.y -ge $r.t) { $c.x } else { ($r.l + $r.r) / 2 }
    Show-Home; $null = $w.Activate()
    $ease = New-Object Windows.Media.Animation.CubicEase; $ease.EasingMode = 'EaseOut'
    $f = New-Object Windows.Media.Animation.DoubleAnimation 0, 1, ([TimeSpan]::FromMilliseconds(160))
    $z = New-Object Windows.Media.Animation.DoubleAnimation 0.85, 1, ([TimeSpan]::FromMilliseconds(220)); $z.EasingFunction = $ease
    $Root.BeginAnimation([Windows.UIElement]::OpacityProperty, $f)
    $Zoom.BeginAnimation([Windows.Media.ScaleTransform]::ScaleXProperty, $z); $Zoom.BeginAnimation([Windows.Media.ScaleTransform]::ScaleYProperty, $z)
  } catch { Note "ERROR $($_ | Out-String)" }
})
$w.Add_Deactivated({ if ($w.WindowState -ne 'Minimized') { $w.WindowState = 'Minimized' } })
$w.Add_SourceInitialized({
  $exe = "$env:LOCALAPPDATA\Microsoft\WindowsApps\pwsh.exe"; if (-not (Test-Path $exe)) { $exe = "$PSHOME\pwsh.exe" }
  $cmd = "conhost.exe --headless `"$exe`" -NoProfile -STA -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Open"
  [Folder.Win]::Identity((New-Object Windows.Interop.WindowInteropHelper $w).Handle, 'MyApps.AppFolder', $cmd, 'My apps', "$ico,0")
})
"started $(Get-Date)" | Set-Content $log
if ($Open) { $w.Add_ContentRendered({ $w.WindowState = 'Normal' }) }
$null = $w.ShowDialog()
} catch { "ERROR $($_ | Out-String)" | Add-Content $log } finally { $mutex.Dispose() }
}
$to = "$env:LOCALAPPDATA\AppFolder"; $null = New-Item -ItemType Directory -Force $to
$code.ToString().Trim() | Set-Content "$to\appfolder.ps1"
$exe = "$env:LOCALAPPDATA\Microsoft\WindowsApps\pwsh.exe"; if (-not (Test-Path $exe)) { $exe = "$PSHOME\pwsh.exe" }
$l = (New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path ([Environment]::GetFolderPath('Startup')) 'My apps folder.lnk'))
$l.TargetPath = "$env:SystemRoot\System32\conhost.exe"; $l.WindowStyle = 7
$l.Arguments = "--headless `"$exe`" -NoProfile -STA -ExecutionPolicy Bypass -File `"$to\appfolder.ps1`""; $l.Save(); Invoke-Item $l.FullName
'Done. Look for the My apps icon on the taskbar.'
