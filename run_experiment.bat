@echo off
chcp 65001 >nul
set PY=D:\PsychoPy\python.exe
if not exist "%PY%" (
  echo ERROR: PsychoPy python not found at %PY%
  echo Edit this file and set PY to your PsychoPy python.exe path.
  pause
  exit /b 1
)
echo Starting focus judgment task...
echo Participant ID / version / fullscreen will be asked in the dialog.
echo Close the window or press ESC to quit.
echo.
"%PY%" "%~dp0focus_judgment.py" %*
echo.
echo Task finished. Data files are in the "data" folder next to this file.
pause
