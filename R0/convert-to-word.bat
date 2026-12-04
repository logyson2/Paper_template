@echo off
REM ============================================
REM LaTeX to Word Conversion Script
REM ============================================
REM
REM Prerequisites:
REM - Pandoc must be installed
REM   Download: https://pandoc.org/installing.html
REM
REM Usage:
REM   Double-click this file or run: convert-to-word.bat
REM
REM Output:
REM   main.docx (Microsoft Word format)
REM ============================================

echo ========================================
echo LaTeX to Word Converter
echo ========================================
echo.

REM Check if Pandoc is installed
where pandoc >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Pandoc is not installed!
    echo.
    echo Please install Pandoc from:
    echo https://pandoc.org/installing.html
    echo.
    echo After installation, restart this script.
    pause
    exit /b 1
)

echo [1/3] Checking Pandoc version...
pandoc --version | findstr /C:"pandoc"
echo.

echo [2/3] Converting main.tex to main.docx...
echo This may take a few moments...
echo.

REM Convert LaTeX to Word
REM Options:
REM   --bibliography: Include references from BibTeX
REM   --citeproc: Process citations
REM   --number-sections: Number sections automatically
REM   --toc: Include table of contents
pandoc main.tex ^
    --bibliography=endnote/references.bib ^
    --citeproc ^
    --number-sections ^
    -o main.docx

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Conversion failed!
    echo Please check the error messages above.
    pause
    exit /b 1
)

echo.
echo [3/3] Success!
echo.
echo Output file: main.docx
echo Location: %cd%\main.docx
echo.
echo Note: Please review the Word document and adjust:
echo   - Formatting (fonts, spacing)
echo   - Figure positions
echo   - Table layouts
echo   - Equation formatting (if needed)
echo.
echo ========================================

pause
