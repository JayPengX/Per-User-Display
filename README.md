<p align="center">
  <img src="docs/icon.svg" width="96" height="96" alt="">
</p>

<h1 align="center">Per-User-Display</h1>

<p align="center">
  <b>Your own resolution, whoever used the PC last.</b><br>
  <a href="https://github.com/JayPengX/Per-User-Display/archive/refs/heads/main.zip"><b>Download (zip)</b></a> · Windows, no admin needed
</p>

<p align="center">
  <img alt="Windows" src="https://img.shields.io/badge/Windows-Task_Scheduler-0078D4?logo=windows&logoColor=fff"> <img alt="C#" src="https://img.shields.io/badge/C%23-built_on_your_PC-239120"> <img alt="PowerShell" src="https://img.shields.io/badge/PowerShell-installer-5391FE?logo=powershell&logoColor=fff">
</p>

Windows keeps one resolution and refresh rate for the whole PC, so whoever changed it last wins. This small tool gives each account its own: when you sign in, or switch back to your account, it puts the main screen at *your* resolution and refresh rate.

## Features

- **Per account:** each person saves their own resolution and refresh rate, for example 3840 × 2160 on one account and 1920 × 1080 at 144 Hz on another.
- **At sign-in and after a switch:** it also runs when you come back with **Switch user**, and when you unlock.
- **Nothing on screen:** a tiny windowless program, so there is no console window at sign-in.
- **Careful:** it uses only a mode the screen itself lists, and asks the graphics driver to test it first.
- **No admin:** it installs for your account alone, and one double-click removes it.

## Install

Each person does this once, from their own account.

1. Download the zip above. Right-click it › **Properties** › tick **Unblock** › OK, then **Extract All**. Put the folder somewhere every account can reach, for example `C:\Users\Public\per-user-display`.
2. Set the screen the way you want it: **Settings › System › Display** (resolution) and **Advanced display** (refresh rate).
3. Double-click **Install.cmd**. It remembers what the screen is set to right now.
4. Switch to the other account and do steps 2 and 3 there.

Sign out and back in to see it work. Once everyone has installed it you can delete the folder, since each account has its own copy of what it needs. Keep it if you want **Change my resolution.cmd** and **Uninstall.cmd** handy.

## Change your setting later

Pick the resolution in Settings, then double-click **Change my resolution.cmd**. Check the account and the previous setting, then press **S** to save or **C** to cancel. Running **Install.cmd** again does the same.

To edit the numbers by hand, open `%LOCALAPPDATA%\PerUserDisplay\` (paste that into File Explorer's address bar), change **settings.txt**, save, and double-click **Apply now.cmd** there.

```
Width=1920
Height=1080
RefreshRate=144
```

`RefreshRate=0` means the highest this resolution allows. To see every mode your screen supports, press Win+R, run `%LOCALAPPDATA%\PerUserDisplay\PerUserDisplay.exe list`, and open `modes.txt` in that folder.

## How it works

```
Install.cmd ─► Install.ps1   builds PerUserDisplay.exe with the C# compiler Windows already has,
                             saves the screen's mode to settings.txt, adds a task for this account
sign-in, switch back, unlock ─► the task ─► PerUserDisplay.exe watch
                                             reads settings.txt, tests the mode, applies it
```

- **The first minute:** right after Windows starts, the screen often isn't ready yet, or Windows puts its own mode back a few seconds later. So the tool keeps checking for the first minute and sets your mode again if needed. If you change the resolution in Settings during that minute it may switch back: wait a minute, then change it.
- **A different monitor:** if your resolution isn't supported, it leaves the screen alone. If your refresh rate isn't offered, it uses the closest one below it.
- **Main screen only.** Every run writes what it did to `%LOCALAPPDATA%\PerUserDisplay\log.txt`.
- **Without the task:** on the rare PC where Windows won't allow it, Install.cmd uses a Startup shortcut instead. It still works at sign-in; after a switch, double-click **Apply now.cmd**.

## Project structure

```
Install.cmd, Install.ps1    set it up for the account signed in now
Change my resolution.cmd    save what the screen shows now
Uninstall.cmd               remove it for this account
PerUserDisplay.cs           the program: apply, watch, save, list
```

## Uninstall

Double-click **Uninstall.cmd** from each account that installed it. It removes that account's task and settings. The screen stays as it is; change it in Settings if you want.

By hand: open Task Scheduler, delete "Per-user display (your name)", and delete the folder `%LOCALAPPDATA%\PerUserDisplay`.
