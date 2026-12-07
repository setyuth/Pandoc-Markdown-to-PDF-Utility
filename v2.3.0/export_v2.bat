@echo off
setlocal EnableDelayedExpansion

REM ============================
REM Pandoc PDF Export v2.3.0
REM Khmer font: Kantumruy Pro | modern header/footer
REM ============================

REM Configuration
set "VERSION=2.3.0"
set "DEFAULT_AUTHOR=Mr. SET Yuth"
set "DEFAULT_THEME=professional"

REM Force UTF-8 Encoding
chcp 65001 >nul

REM ============================
REM PARSE ARGUMENTS
REM ============================
set "INPUT="
set "THEME=%DEFAULT_THEME%"
set "AUTHOR=%DEFAULT_AUTHOR%"
set "NO_TOC="
set "NO_HIGHLIGHT="

:parse_args
if "%~1"=="" goto :check_input
if /i "%~1"=="--theme" (
  set "THEME=%~2"
  shift
  shift
  goto :parse_args
)
if /i "%~1"=="--author" (
  set "AUTHOR=%~2"
  shift
  shift
  goto :parse_args
)
if /i "%~1"=="--no-toc" (
  set "NO_TOC=1"
  shift
  goto :parse_args
)
if /i "%~1"=="--no-highlight" (
  set "NO_HIGHLIGHT=1"
  shift
  goto :parse_args
)
if "%~1" NEQ "" (
  set "INPUT=%~1"
  shift
  goto :parse_args
)

:check_input
if "%INPUT%"=="" (
  echo Pandoc PDF Export Utility v%VERSION%
  echo.
  echo Usage: export_v2.bat "filename.md" [OPTIONS]
  echo        or drag and drop a .md file onto export_v2.bat
  echo.
  echo Options:
  echo   --theme THEME      Choose theme: professional, academic, modern, minimal
  echo   --author NAME      Set author name for header
  echo   --no-toc           Skip table of contents
  echo   --no-highlight     Disable syntax highlighting
  echo.
  echo Example:
  echo   export_v2.bat "document.md" --theme modern --author "John Doe"
  echo.
  pause
  exit /b 1
)

if not exist "%INPUT%" (
  echo [ERROR] File not found: %INPUT%
  pause
  exit /b 1
)

if not exist "%~dp0themes\%THEME%.css" (
  echo [ERROR] Unknown theme: %THEME%
  echo         Available: professional, academic, modern, minimal
  pause
  exit /b 1
)

REM ============================
REM SETUP PATHS AND FILES
REM The PDF is saved next to the .md file.
REM All tool files (themes, fonts.css) are read from this script's folder.
REM ============================
for %%F in ("%INPUT%") do (
  set "INPUT=%%~fF"
  set "BASENAME=%%~nF"
  set "INPUT_DIR=%%~dpF"
  set "OUTPUT=%%~dpnF.pdf"
)
set "TITLE=%BASENAME:_= %"
cd /d "%~dp0"

REM Get Date and Time
for /f %%D in ('powershell -NoProfile -Command "Get-Date -Format 'dd/MM/yyyy'"') do set "TODAY=%%D"
for /f %%T in ('powershell -NoProfile -Command "Get-Date -Format 'HH:mm'"') do set "TIME=%%T"

REM ============================
REM THEME COLORS FOR HEADER / FOOTER
REM ============================
set "ACCENT=#1f4fd8"
set "ACCENT2=#0d47a1"
if /i "%THEME%"=="academic" (
  set "ACCENT=#8b0000"
  set "ACCENT2=#4a4a4a"
)
if /i "%THEME%"=="modern" (
  set "ACCENT=#6366f1"
  set "ACCENT2=#ec4899"
)
if /i "%THEME%"=="minimal" (
  set "ACCENT=#111827"
  set "ACCENT2=#6b7280"
)

REM ============================
REM CHECK KHMER FONT (warning only)
REM ============================
set "FONT_OK="
if exist "fonts\KantumruyPro*.ttf" set "FONT_OK=1"
for /f %%A in ('powershell -NoProfile -Command "if ((Get-ChildItem 'C:\Windows\Fonts','%LOCALAPPDATA%\Microsoft\Windows\Fonts' -Filter 'Kantumruy*' -ErrorAction SilentlyContinue).Count -gt 0) {1} else {0}"') do if "%%A"=="1" set "FONT_OK=1"

REM ============================
REM GENERATE METADATA AND HEADER/FOOTER
REM ============================
echo ^<div id="doc-title-val" style="display:none;"^>%TITLE%^</div^> > "_date_stamp.html"
echo ^<div id="doc-date-val" style="display:none;"^>%TODAY%^</div^> >> "_date_stamp.html"
echo ^<div id="doc-author-val" style="display:none;"^>%AUTHOR%^</div^> >> "_date_stamp.html"
echo ^<div id="doc-theme-val" style="display:none;"^>%THEME%^</div^> >> "_date_stamp.html"

powershell -NoProfile -Command "$t=[IO.File]::ReadAllText('header-footer.html'); $t=$t.Replace('__ACCENT__','%ACCENT%').Replace('__ACCENT2__','%ACCENT2%'); [IO.File]::WriteAllText('_header-footer.html',$t,(New-Object Text.UTF8Encoding $false))"

REM ============================
REM DISPLAY EXPORT INFO
REM ============================
echo.
echo ========================================================
echo   Pandoc PDF Export Utility v%VERSION%
echo ========================================================
echo.
echo   Input      : %INPUT%
echo   Output     : %OUTPUT%
echo   Theme      : %THEME%
echo   Author     : %AUTHOR%
echo   Date       : %TODAY% %TIME%
echo   Font       : Kantumruy Pro
if defined NO_TOC echo   TOC        : Disabled
if defined NO_HIGHLIGHT echo   Highlight  : Disabled
if not defined FONT_OK (
  echo.
  echo   [WARNING] Kantumruy Pro was not found on this computer.
  echo             Install it from Google Fonts, or copy the .ttf files into
  echo             the "fonts" folder. Khmer text may look different until then.
)
echo.
echo   Converting...
echo.

REM ============================
REM BUILD PANDOC COMMAND
REM ============================

set "CMD=pandoc "%INPUT%" -o "%OUTPUT%" --pdf-engine=pagedjs-cli.cmd"
set "CMD=%CMD% --from markdown+hard_line_breaks"
set "CMD=%CMD% --markdown-headings=atx"
set "CMD=%CMD% --wrap=preserve"
set "CMD=%CMD% --resource-path="%INPUT_DIR%;.""
set "CMD=%CMD% --css fonts.css"
set "CMD=%CMD% --css themes/%THEME%.css"
set "CMD=%CMD% --include-in-header=_header-footer.html"
set "CMD=%CMD% --include-before-body=_date_stamp.html"

if not defined NO_TOC (
  set "CMD=%CMD% --toc --toc-depth=3"
)

if not defined NO_HIGHLIGHT (
  set "CMD=%CMD% --syntax-highlighting=pygments"
)

REM ============================
REM EXECUTE CONVERSION
REM ============================
%CMD%
set "RC=%errorlevel%"

REM Cleanup
if exist "_date_stamp.html" del "_date_stamp.html"
if exist "_header-footer.html" del "_header-footer.html"

if not "%RC%"=="0" (
  echo.
  echo [ERROR] Export failed. Please check:
  echo   - Pandoc is installed and in PATH
  echo   - pagedjs-cli is installed globally: npm install -g pagedjs-cli
  echo   - Theme file exists: themes\%THEME%.css
  echo.
  pause
  exit /b 1
)

echo.
echo [SUCCESS] PDF created successfully: %OUTPUT%
echo.
pause
