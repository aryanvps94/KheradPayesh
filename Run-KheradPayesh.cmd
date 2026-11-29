@echo off
setlocal
pushd "%~dp0desktop" || goto failed
if exist ".run-venv\Scripts\python.exe" goto packages
py -3.12 -c "import sys" >nul 2>&1
if not errorlevel 1 goto preferred_venv
py -3 -c "import sys; sys.exit(sys.version_info < (3, 11))" >nul 2>&1
if not errorlevel 1 goto py_venv
python -c "import sys; sys.exit(sys.version_info < (3, 11))" >nul 2>&1
if errorlevel 1 goto no_python
python -m venv ".run-venv" || goto failed
goto packages
:preferred_venv
py -3.12 -m venv ".run-venv" || goto failed
goto packages
:py_venv
py -3 -m venv ".run-venv" || goto failed
:packages
".run-venv\Scripts\python.exe" -c "import tkinter, customtkinter" >nul 2>&1
if not errorlevel 1 goto run
".run-venv\Scripts\python.exe" -m pip install -r requirements.txt || goto failed
:run
".run-venv\Scripts\python.exe" app.py || goto failed
popd
exit /b 0
:no_python
echo Python 3.11+ with Tcl/Tk is required.
:failed
echo KheradPayesh did not start. Copy the preceding error.
pause
exit /b 1
