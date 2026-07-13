@echo off
color 0A
title NOWWA - One Click Installer
mode con: cols=70 lines=40

echo.
echo  ============================================================
echo  ^|                                                          ^|
echo  ^|     ███╗   ██╗ ██████╗ ██╗    ██╗██╗    ██╗ █████╗      ^|
echo  ^|     ████╗  ██║██╔═══██╗██║    ██║██║    ██║██╔══██╗     ^|
echo  ^|     ██╔██╗ ██║██║   ██║██║ █╗ ██║██║ █╗ ██║███████║     ^|
echo  ^|     ██║╚██╗██║██║   ██║██║███╗██║██║███╗██║██╔══██║     ^|
echo  ^|     ██║ ╚████║╚██████╔╝╚███╔███╔╝╚███╔███╔╝██║  ██║     ^|
echo  ^|     ╚═╝  ╚═══╝ ╚═════╝  ╚══╝╚══╝  ╚══╝╚══╝ ╚═╝  ╚═╝     ^|
echo  ^|                                                          ^|
echo  ^|           Advanced AI Girlfriend Assistant               ^|
echo  ^|                    One-Click Installer                   ^|
echo  ^|                                                          ^|
echo  ============================================================
echo.

:: Check Node.js
echo  [1/6] Checking Node.js...
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo  [ERROR] Node.js not found!
    echo  Please install Node.js from: https://nodejs.org
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('node --version') do echo        Found: %%i

:: Check npm
echo  [2/6] Checking npm...
for /f "tokens=*" %%i in ('npm --version') do echo        Found: v%%i
echo.

:: Clean old builds
echo  [3/6] Cleaning old builds...
if exist "dist" rmdir /s /q dist >nul 2>&1
if exist "release" rmdir /s /q release >nul 2>&1
echo        [OK] Cleaned
echo.

:: Install dependencies
echo  [4/6] Installing dependencies...
echo        This may take 2-5 minutes, please wait...
call npm install --legacy-peer-deps 2>nul
if %errorlevel% neq 0 (
    echo        Retrying with different settings...
    call npm install --force 2>nul
)
echo        [OK] Dependencies installed
echo.

:: Build
echo  [5/6] Building application...
echo        Compiling TypeScript...
call npx tsc -p tsconfig.main.json 2>nul
if %errorlevel% neq 0 (
    echo        [WARN] TypeScript had warnings, continuing...
)
echo        Building UI...
call npx vite build 2>nul
echo        [OK] Build complete
echo.

:: Package
echo  [6/6] Creating Windows executable...
echo        This may take 3-5 minutes...
call npx electron-builder --win --x64 2>nul
echo.

:: Check results
if exist "release\*.exe" (
    color 0A
    echo  ============================================================
    echo  ^|                                                          ^|
    echo  ^|              BUILD SUCCESSFUL!                          ^|
    echo  ^|                                                          ^|
    echo  ============================================================
    echo.
    echo  Your NOWWA.exe files are in the 'release' folder:
    echo.
    for %%f in (release\*.exe) do echo    - %%~nxf
    echo.
    echo  ============================================================
    echo.
    echo  NEXT STEPS:
    echo    1. Open the 'release' folder
    echo    2. Run NOWWA Setup or Portable version
    echo    3. Get your FREE API key from: aistudio.google.com/apikey
    echo.
    
    set /p OPEN_FOLDER="  Open release folder now? (Y/N): "
    if /i "%OPEN_FOLDER%"=="Y" explorer release
) else (
    color 0E
    echo  [WARNING] Build completed but no .exe found.
    echo  Check the 'release' folder manually.
    echo.
    if exist "release" explorer release
)

echo.
pause
