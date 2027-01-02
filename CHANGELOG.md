# Changelog

## 1.0.1 (2027-01-01)

- Fixed icons showing as empty boxes on Windows 10, which doesn't have the font they came from. It uses Windows 10's own icons and text font there now
- Fixed a black box behind the minimize, maximize and close buttons on Windows 10

## 1.0.0 (2027-01-01)

- Fixed files not arriving when you drag them out of WinRAR, or any other program that unpacks them only for the drag. bloodyfiles copied them in the background, and by then the program had deleted them. It waits for the copy to finish now
- With WinRAR installed, right-click an archive for Open in WinRAR, Extract here and Extract to its own folder. Before, that took Windows' full menu
- Dropping files with the right mouse button always asks whether to copy or move them, even when Windows reports the wrong button at the start of the drag

## 0.9.0 (2027-01-01)

- Folders that other apps open can show up in bloodyfiles, like Browse local files in Steam. Turn it on with "Open folders from other apps here" in Settings, or in the installer. It's off at first, and turning it off or removing bloodyfiles puts File Explorer back

## 0.8.0 (2027-01-01)

- Icon view, in two sizes, with thumbnails of pictures, videos and anything else Windows has one for. Switch with the new View button, Ctrl and the mouse wheel, or Ctrl+Shift+2, 3 and 6. Every folder remembers its view, and a new setting picks the one they start with
- Search inside files: text and code, Word, Excel and PowerPoint, OpenDocument and e-books. Turn it on with "Look inside files too" in the menu beside the search box, or in Settings. The preview opens at the line that was found
- Fixed an empty box covering a name that's cut off, where its tip with the whole name should be. Tips in the list are dark in the dark themes now

## 0.7.0 (2026-12-31)

- Android phones show up in the sidebar when you plug them in, under their own name, and leave when you unplug them. Look through their folders, copy files both ways, rename, delete and make folders ([#1](https://github.com/yearsofabuse/bloodyfiles/issues/1))
- A phone that's locked or only charging says what to tap, and opens by itself once you've done it ([#1](https://github.com/yearsofabuse/bloodyfiles/issues/1))
- An installer, `bloodyfiles-setup.exe`. It adds bloodyfiles to the Start menu and to folders' right-click menu, updates the version you have, and can be removed in Windows' settings. `bloodyfiles.exe` still runs without installing
- Fixed copying doing nothing now and then, when another program was using the clipboard at that moment

## 0.6.0 (2026-12-31)

- The Recycle Bin opens in a tab, with where each file was and when it was deleted. Restore files, delete them for good or empty it, all without File Explorer ([#3](https://github.com/yearsofabuse/bloodyfiles/issues/3))
- Properties has its own window that matches the app: size, dates, owner, what you're allowed to do, and switches for read-only and hidden. It works for files, folders, drives, several things at once and files in the Recycle Bin ([#3](https://github.com/yearsofabuse/bloodyfiles/issues/3))
- Ctrl+N opens a new window

## 0.5.0 (2026-12-31)

- Menus match the app: its colors, corners, icons and accent, in every theme ([#2](https://github.com/yearsofabuse/bloodyfiles/issues/2))
- Shift+right-click opens Windows' full menu, which "More options…" still does too

## 0.4.1 (2026-12-31)

- Fixed the minimize, restore and close buttons doing nothing in a maximized window ([#4](https://github.com/yearsofabuse/bloodyfiles/issues/4))

## 0.4.0 (2026-12-31)

Search.

- Type keywords like `bloodyfiles.exe` in the search box and press Enter to look inside every folder below, or on the whole PC
- Words match in any order, quotes keep them together, and `*` and `?` work
- The search box and the path bar both take a path or keywords. Paths can start from the folder you're in, like `Downloads\new`
- Results show the folder each file is in, and "Show in its folder" goes there
- Searches open in a tab, so Back, Refresh and restored sessions work on them
- A new setting for where Enter searches
- Enter in the search box used to move to the files. The Down key still does

## 0.3.0 (2026-12-30)

The first release on GitHub.

- Tabs, with reopening, jumping by number and restoring the last session
- A sidebar with pinned folders, drives and OneDrive
- A preview pane for pictures, thumbnails and text
- Drag and drop between tabs, folders and other programs
- Sorting remembered for each folder, and grouping by date
- Light, dark and black themes on glass, Mica or a solid background
- A Settings tab with 75 settings on 12 pages, search and undo
- Portable use, with a `settings.txt` beside the program
