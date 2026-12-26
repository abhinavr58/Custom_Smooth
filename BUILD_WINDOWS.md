# Building Smooth (Custom Edition) on Windows 11

## Option 1: Build Locally (Recommended)
1. Install Rust from [rustup.rs](https://rustup.rs) (with Visual Studio Build Tools C++ workload when prompted).
2. Double-click **`build-windows.bat`** (or run `cargo build --release -p smooth-shell` in this folder).
3. Test safely beside your existing taskbar first:
   ```cmd
   target\release\smooth.exe --try
   ```
4. When happy, run `target\release\smooth.exe` (or `target\release\smooth.exe --install`).
5. If you ever need the default Windows taskbar back immediately:
   ```cmd
   target\release\smooth.exe --restore
   ```

## Option 2: Build Automatically via GitHub Actions (No Local Install)
1. Create a new repository (or fork) on GitHub and upload these files.
2. Open the **Actions** tab → **Build Custom Smooth (Windows)**.
3. Click **Run workflow** — GitHub builds `smooth.exe` on `windows-latest` and attaches it as a downloadable artifact.
