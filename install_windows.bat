@echo off
cd /d "%~dp0"
echo ========================================================
echo   Teaching File Toolkit - Windows Installer
echo ========================================================
echo.

REM [1/3] Check Python
set PYTHON_CMD=
where python >nul 2>&1
if %errorlevel%==0 (
    set PYTHON_CMD=python
) else (
    where py >nul 2>&1
    if %errorlevel%==0 (
        set PYTHON_CMD=py -3
    )
)

if "%PYTHON_CMD%"=="" (
    echo [ERROR] Python was not found on your computer.
    echo Please install Python 3.10+ from https://www.python.org/downloads/
    echo IMPORTANT: Check "Add Python to PATH" during installation!
    echo.
    pause
    exit /b 1
)

echo [1/3] Found Python:
%PYTHON_CMD% --version
echo.

REM [2/3] Install packages
echo [2/3] Installing Python packages from requirements.txt...
echo (This may take 1-3 minutes depending on your Wi-Fi...)
echo.
%PYTHON_CMD% -m pip install --upgrade pip
%PYTHON_CMD% -m pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Package installation failed. Please check your internet connection.
    pause
    exit /b 1
)

REM [3/3] Verify imports
echo.
echo [3/3] Verifying installed packages...
%PYTHON_CMD% -c "import docx, docxcompose, openpyxl, xlsxwriter, pandas, pptx, pypdf, fitz, pdfplumber, pdf2image, reportlab, fpdf, PIL, matplotlib, qrcode, markitdown, ocrmypdf, docx2pdf, edge_tts, yt_dlp, youtube_transcript_api, win32com; print('[OK] All packages imported successfully!')"
if %errorlevel% neq 0 (
    echo.
    echo [WARNING] Some packages failed to import. Please ask your AI Agent to check.
    pause
    exit /b 1
)

echo.
echo ========================================================
echo   Done! You can now close this window.
echo ========================================================
pause
