@echo off
echo Building Smooth (Custom Windows 11 Build)...
where cargo >nul 2>nul
if errorlevel 1 (
  echo Rust / Cargo not found. Install from https://rustup.rs and re-run this script.
  pause
  exit /b 1
)
cargo build --release -p smooth-shell
if errorlevel 1 (
  echo Build failed. See errors above.
  pause
  exit /b 1
)
echo.
echo Build succeeded! Executable is at:
echo   target\release\smooth.exe
echo.
echo To test safely alongside the Windows taskbar first:
echo   target\release\smooth.exe --try
echo.
pause
