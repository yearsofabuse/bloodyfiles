<div align="center">

<img src="docs/images/logo.png" width="112" alt="">

# bloodyfiles

**A small, native file explorer for Windows 11, written in [Blood](https://github.com/anomalyco/blood).**

Tabs, icons, search inside files, glass, a preview pane, Android phones and 78 settings, in one 1.2 MB program that uses about 3.5 MB of memory.

[![Version 1.0.1](https://img.shields.io/badge/version-1.0.1-e5484d?style=flat-square)](CHANGELOG.md)
[![Windows 11, 64-bit](https://img.shields.io/badge/Windows_11-64--bit-0078d4?style=flat-square)](#install)
[![1.2 MB](https://img.shields.io/badge/size-1.2_MB-2ea043?style=flat-square)](#small-on-purpose)
[![Written in Blood 0.0.28](https://img.shields.io/badge/Blood-0.0.28-8b1a2b?style=flat-square)](https://github.com/anomalyco/blood)
[![MIT license](https://img.shields.io/badge/license-MIT-6e7781?style=flat-square)](LICENSE)

[Install](#install) · [Features](#features) · [Search](#search) · [Settings](#settings) · [Shortcuts](#shortcuts) · [Build](#build-from-source) · [Contribute](CONTRIBUTING.md)

<img src="docs/images/film.webp" alt="A short silent film: the title dripping blood, the whole program fitting on a floppy, 3.5 MB of memory, 100,000 files opening in 0.30 seconds, then the real app searching, switching tabs, showing previews and changing looks">

<img src="docs/images/hero.png" alt="bloodyfiles showing a folder grouped by date, with a picture in the preview pane">

</div>

## Small on purpose

| | bloodyfiles 1.0.1 |
|:--|--:|
| Memory in a normal folder | **3.5 MB** |
| Memory with 600 photos shown as icons | **5 to 11 MB** |
| Memory in a folder of 100,000 files | **12.3 MB** |
| Memory while searching the whole PC | **5 to 8 MB** |
| Time to open those 100,000 files | **0.2 to 0.35 s** |
| Time to search inside 12,000 text files, 102 MB in all | **0.2 to 0.35 s** |
| CPU while idle | **0 ms** |
| Program size | **1.2 MB** |

Measured on one Windows 11 PC. Memory is the private working set. The highest readings were about 30 MB, after refreshing those 100,000 files 18 times with every one of them selected, and about 55 MB for a moment, while searching inside Word files with up to 100 MB of text.

The time for searching inside files is for ones Windows has read before. The first time takes longer and depends on your disk and virus scanner: the 9,500 files in Git's program folder took 12 seconds.

## Install

The [latest release](../../releases/latest) has two downloads. Pick one:

| Download | What it does |
|:--|:--|
| `bloodyfiles-setup.exe` | Installs bloodyfiles, or updates the version you have. It can add a Start menu entry, a desktop shortcut and **Open in bloodyfiles** to the right-click menu of folders, and open folders from other apps. |
| `bloodyfiles.exe` | Runs from any folder, with nothing to install. |

<img src="docs/images/installer.png" width="440" alt="The installer, with the folder it installs to and switches for the Start menu, a desktop shortcut, the right-click menu and folders from other apps">

It installs for your account only, so it never asks for administrator rights. To remove it, go to **Settings > Apps > Installed apps** in Windows. Your files stay as they are, and you choose whether your settings go too.

Neither file is signed yet, so Windows may warn you the first time. They're the same program under two names, and each release lists its SHA-256 so you can check it:

```powershell
Get-FileHash bloodyfiles-setup.exe
```

To open a folder straight away, pass its path:

```powershell
bloodyfiles.exe "C:\Projects"
```

## Features

- **Tabs.** Reopen the last one you closed, jump to one by number, or pick up where you left off next time.
- **List, icons or large icons.** Pictures and videos show what's in them. Hold <kbd>Ctrl</kbd> and turn the mouse wheel to switch. Every folder remembers its view.
- **Drag and drop.** Works between tabs, folders and other programs. Hold files over a tab and it opens, so you can drop them inside.
- **WinRAR, if you have it.** Drag files out of an archive into any folder, or right-click one to open it in WinRAR or extract it.
- **Preview pane.** Pictures, thumbnails and the start of text files, with optional line numbers.
- **Groups by date.** Today, Yesterday, This week and so on, each of which folds away.
- **Search by keywords, or go to a path.** One box does both, for this folder or the whole PC, and it can look inside files too. [More below](#search).
- **Recycle Bin in a tab.** See where each file was and when you deleted it, then restore it, delete it for good or empty the bin.
- **Android phones.** Plug one in and it's in the sidebar under its own name. Copy files both ways, rename, delete and make folders. If it's locked or only charging, bloodyfiles says what to tap.
- **Properties that match.** Size, dates, owner, what you're allowed to do, and switches for read-only and hidden. Folders are counted while you watch.
- **A sidebar that's yours.** Pin folders, see how full each drive is, and hide what you don't use.
- **Stays up to date.** Changes from other programs show up as they happen.
- **Menus that match.** Right-click for the things you use most. Hold <kbd>Shift</kbd> for Windows' full menu, with everything other programs add.
- **Looks at home on Windows 11.** Glass, Mica or solid, in light, dark or black, with any accent color.
- **Stays on your PC.** There's no networking code, so no telemetry and no update checks.

<img src="docs/images/icons.png" alt="A folder of photos as large icons, with one of them in the preview pane">

<table>
<tr>
<td width="50%"><img src="docs/images/light.png" alt="The light theme, with a text file in the preview pane"></td>
<td width="50%"><img src="docs/images/black.png" alt="The black theme, with a folder of photos as icons"></td>
</tr>
<tr>
<td align="center">Light, with a text preview</td>
<td align="center">Black, for OLED screens, with icons</td>
</tr>
</table>

<div align="center">
<img src="docs/images/properties.png" width="440" alt="The Properties window for a picture, with its size, dates, owner and switches">
<br>
Properties, in the app's own colors
</div>

## Search

Press <kbd>Ctrl</kbd> + <kbd>F</kbd> and type part of a name, like `bloodyfiles.exe`. The folder you're in narrows down as you type. Press <kbd>Enter</kbd> to look inside all of its folders too.

<img src="docs/images/search.png" alt="Search results for the word lake. A packing list is among them for what's in it, and the preview shows the line with the word">

| Type | To get |
|:--|:--|
| `bloodyfiles.exe` | Names with that in them |
| `tax 2026` | Names with both words, in any order |
| `"tax 2026"` | Names with exactly that |
| `*.pdf` | Names that end in .pdf. `?` stands for one character |
| `C:\Users` or `Downloads\new` | That folder, right away |

- **Where it looks:** the magnifying glass in the box switches between this folder and the whole PC, and remembers which.
- **Inside files too:** turn on **Look inside files too** in the same menu. It reads text and code, Word, Excel and PowerPoint files, OpenDocument files and e-books. Each word can be in the name or in the text, so `*.docx "rent increase"` finds Word files that say that. The preview opens at the line it found.
- **The path bar works the same way.** Press <kbd>Ctrl</kbd> + <kbd>L</kbd> and type a path or keywords.
- **Results are files like any others.** Open, rename, copy, drag or delete them, or right-click one and pick **Show in its folder**.
- **It keeps the first 50,000 or so matches,** and <kbd>Esc</kbd> stops a search that takes too long.

## Settings

Press <kbd>Ctrl</kbd> + <kbd>,</kbd>. There are 78 settings on 12 pages, a search box that finds any of them, and an arrow beside each one you've changed that puts it back. Changes apply right away in every open window.

<img src="docs/images/settings.png" alt="The Appearance page in Settings: theme, background, accent color, corners, font and size">

| Page | What you can change |
|:--|:--|
| **General** | What opens first, folders from other apps, window size, tips |
| **Appearance** | Theme, background, accent color, corners, font, size from 80% to 150% |
| **Layout** | Toolbar, status bar, row height, scroll bar, sidebar width |
| **Sidebar** | Which folders and drives show, free space |
| **Files and folders** | List or icons, hidden files, extensions, sorting, grouping, columns, dates and sizes |
| **Tabs** | Where new tabs open, close buttons, tab width |
| **Preview** | Width, pictures, text, line numbers, details |
| **Mouse and keys** | One click or two, Backspace, where to search and whether to look inside files, typing in the list, right-click menu |
| **File actions** | Moving or copying when you drag, deleting, warnings, which terminal opens |

Shortcuts, Advanced and About make up the other three.

**Portable use:** settings live in `%LOCALAPPDATA%\bloodyfiles\settings.txt`, as plain text. Put a `settings.txt` beside `bloodyfiles.exe` and it uses that one instead.

## Shortcuts

| Keys | What they do |
|:--|:--|
| <kbd>Ctrl</kbd> + <kbd>N</kbd> | New window |
| <kbd>Ctrl</kbd> + <kbd>T</kbd> / <kbd>W</kbd> | New tab, close tab |
| <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>T</kbd> | Reopen the last tab you closed |
| <kbd>Ctrl</kbd> + <kbd>Tab</kbd> | Next tab |
| <kbd>Alt</kbd> + <kbd>←</kbd> / <kbd>→</kbd> / <kbd>↑</kbd> | Back, forward, up |
| <kbd>Ctrl</kbd> + mouse wheel | List, icons or large icons |
| <kbd>Ctrl</kbd> + <kbd>L</kbd> | Type a path or keywords |
| <kbd>Ctrl</kbd> + <kbd>F</kbd>, then <kbd>Enter</kbd> | Narrow down this folder, then search the ones inside it |
| <kbd>Esc</kbd> | Stop a search |
| <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>N</kbd> | New folder |
| <kbd>F2</kbd> | Rename |
| <kbd>Ctrl</kbd> + <kbd>H</kbd> | Show or hide hidden files |
| <kbd>Alt</kbd> + <kbd>P</kbd> | Show or hide the preview |
| <kbd>Alt</kbd> + <kbd>Enter</kbd> | Properties |
| <kbd>Shift</kbd> + right-click | Windows' full right-click menu |

The rest are in Settings, under Shortcuts.

## Build from source

You need [Blood 0.0.28](https://github.com/anomalyco/blood/releases/tag/v0.0.28) and what its [Windows guide](https://github.com/anomalyco/blood/blob/v0.0.28/docs/windows-bootstrap.md) lists: LLVM, and the Visual Studio Build Tools with a Windows SDK. Then, from this folder:

```powershell
blood check
blood test
blood build bloodyfiles.main -o out/bloodyfiles.exe
```

<details>
<summary><b>How it's put together</b></summary>

<br>

bloodyfiles talks to Win32 directly, with no UI framework and no browser engine. Three choices keep it small:

- **Rows are drawn only when they're on screen.** Windows' own list control handles scrolling, selecting and the keyboard, and asks for each row as it needs it.
- **Slow work stays off the window's thread.** Folders, icons, text previews and folder sizes are read in the background, so a slow disk doesn't hold up the window.
- **Shell extensions run in a helper process.** Copying, deleting, thumbnails and the full right-click menu load other programs' code. That happens in a short-lived second process, so its memory and crashes stay out of the window.

| File | What's in it |
|:--|:--|
| `main.blood` | Starts the window, a helper job or the installer |
| `app.blood` | Messages, navigation, selection, commands and keys |
| `menus.blood` | How menus look, and typing a letter in one |
| `view.blood` | Layout and everything around the file list |
| `rows.blood` | How the list's rows look |
| `tiles.blood` | Icon view, and fetching the pictures for it |
| `draw.blood` | Shapes, text and icons with real transparency |
| `page.blood`, `settings.blood` | The Settings tab, and the table that drives it |
| `model.blood` | Listing, sorting, filtering, paths and formatting |
| `search.blood` | Keywords, and searching folders in the background |
| `inside.blood` | Searching inside text and Office files |
| `drag.blood` | Drag and drop |
| `shellops.blood` | File jobs in the helper process |
| `work.blood` | Background threads |
| `places.blood` | Sidebar folders and drives |
| `bin.blood` | Reading the Recycle Bin |
| `props.blood`, `facts.blood` | The Properties window, and what it finds out in the background |
| `phones.blood` | Finding phones, listing their folders and changing files on them |
| `install.blood`, `setup.blood` | Installing and removing, and the window for it |
| `win.blood` | The Win32 functions it uses |

</details>

## Good to know

- Search reads the disk each time instead of keeping an index, so the whole PC can take half a minute or more, and a good deal longer when it looks inside files.
- PDFs and the older .doc, .xls and .ppt files are only found by name. So are files that are only in the cloud, as reading them would download them all.
- Whole-PC searches skip network drives and discs, and Windows' own protected folders unless you show those.
- Phones have only been tested with a USB drive standing in for one, not with a real phone yet. If yours doesn't work, [open an issue](../../issues/new/choose) and say which one it is.
- Files are copied to and from a phone, never moved. They show as icons without thumbnails. Search doesn't look inside a phone's folders, and dragging from a phone only works within bloodyfiles.
- It works side by side with File Explorer. To have apps like Steam open folders here, install it and turn on **Open folders from other apps here** in Settings. Double-clicked folders on the desktop, <kbd>Win</kbd> + <kbd>E</kbd> and **Show in folder** buttons still use File Explorer. Turning it off or removing bloodyfiles puts everything back.
- It's made for Windows 11. On Windows 10 it has plain backgrounds, as glass and Mica need Windows 11, and it's had little testing there.
- Setups with several monitors haven't been tested.

## Thanks

To [Blood](https://github.com/anomalyco/blood), the language it's written in, and to [rustyfiles](https://github.com/gelenmedya/rustyfiles), which gave the idea.

## License

[MIT](LICENSE). Use it, change it and share it, as long as you keep the copyright notice.
