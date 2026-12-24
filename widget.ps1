# 打开答案之书，并按页面里图钉的状态让窗口置顶
$sig = @'
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text;
public static class Win {
  delegate bool Proc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] static extern bool EnumWindows(Proc p, IntPtr l);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern bool IsWindow(IntPtr h);
  [DllImport("user32.dll")] static extern bool SetWindowPos(IntPtr h, IntPtr after, int x, int y, int w, int t, uint flags);
  public static string Title(IntPtr h) { var s = new StringBuilder(256); GetWindowText(h, s, 256); return s.ToString(); }
  public static List<IntPtr> All() { var r = new List<IntPtr>(); EnumWindows((h, l) => { if (IsWindowVisible(h)) r.Add(h); return true; }, IntPtr.Zero); return r; }
  // 不移动、不改大小、不抢焦点
  public static void Top(IntPtr h, bool on) { SetWindowPos(h, new IntPtr(on ? -1 : -2), 0, 0, 0, 0, 0x13); }
}
'@
Add-Type -TypeDefinition $sig

function Find-Book { @([Win]::All() | Where-Object { [Win]::Title($_) -match '^(答案之书|Answer book)( · .+)?$' }) }

$old = Find-Book
$url = ([Uri](Join-Path $PSScriptRoot 'index.html')).AbsoluteUri + '?widget=1'
$opts = "--app=`"$url`"", '--window-size=360,480'
try { Start-Process msedge -ArgumentList $opts -ErrorAction Stop }
catch { Start-Process chrome -ArgumentList $opts }

# 等新窗口出现，最多 20 秒
$win = $null
for ($i = 0; $i -lt 100 -and -not $win; $i++) {
  Start-Sleep -Milliseconds 200
  $win = Find-Book | Where-Object { $old -notcontains $_ } | Select-Object -First 1
}
if (-not $win) { exit }

$was = $null
while ([Win]::IsWindow($win)) {
  $on = [Win]::Title($win) -match ' · (置顶|On top)$'
  if ($on -ne $was) { [Win]::Top($win, $on); $was = $on }
  Start-Sleep -Milliseconds 250
}
