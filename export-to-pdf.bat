@echo off
REM Export wiki to PDF using pandoc
REM This batch file runs the PowerShell script to generate the PDF

powershell.exe -ExecutionPolicy Bypass -File "%~dp0export-to-pdf.ps1"

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Failed to export wiki to PDF.
    pause
    exit /b %ERRORLEVEL%
)

pause
