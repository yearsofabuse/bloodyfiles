# Contributing

Bug reports, ideas and pull requests are welcome.

## Reporting a bug

Open an [issue](../../issues/new/choose) and say what you did, what you expected and what happened. The version is in Settings, under About. A screenshot helps when something looks wrong.

## Changing the code

1. Set up Blood 0.0.28 as the [README](README.md#build-from-source) describes.
2. Make your change.
3. Run the checks:

   ```powershell
   blood check
   blood test
   ```

4. Build it and try the change in the window. The unit tests cover the logic in `model.blood` and `settings.blood`, not the drawing.

A few things that keep the project what it is:

- **Watch the memory.** A folder with 100,000 files should stay under 20 MB.
- **Never block the window.** Anything that touches a disk belongs in `work.blood`, or in the helper process if it loads shell extensions.
- **Add settings in one place.** The table in `settings.blood` drives the settings file, the page, its search and reset.
- **After adding a Win32 function,** run `sh gen_symbols.sh` so `package.blood` lists it.
