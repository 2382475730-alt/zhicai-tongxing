@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "PYTHON=python"
if exist ".venv\Scripts\python.exe" set "PYTHON=.venv\Scripts\python.exe"
"%PYTHON%" -m zensical build --clean --strict
if errorlevel 1 (
    echo Build failed. See README.md for setup instructions.
    if not "%~1"=="--build-only" pause
    popd
    exit /b 1
)
if not "%~1"=="--build-only" start "" "%CD%\dist\index.html"
popd
endlocal
