@echo off
setlocal
cd /d "%~dp0"

where xelatex >nul 2>&1
if errorlevel 1 set "PATH=%LOCALAPPDATA%\Programs\MiKTeX\miktex\bin\x64;%PATH%"
where xelatex >nul 2>&1 || goto :missing
where bibtex >nul 2>&1 || goto :missing

call :latex || goto :failed
bibtex main || goto :failed
call :latex || goto :failed
call :latex || goto :failed
echo [OK] Built main.pdf
if /i not "%~1"=="--nopause" pause
exit /b 0

:latex
rem A fresh log distinguishes a completed MiKTeX run from an old PDF.
if exist main.log del /q main.log
if exist main.log exit /b 1
xelatex -interaction=nonstopmode -halt-on-error main.tex
if not errorlevel 1 exit /b 0
if not exist main.pdf exit /b 1
if not exist main.log exit /b 1
findstr /L /C:"Output written on main.pdf" main.log >nul
exit /b %errorlevel%

:missing
echo [ERROR] Install XeLaTeX and BibTeX with TeX Live or MiKTeX.
goto :error
:failed
echo [ERROR] Build failed. Check main.log and main.blg for details.
:error
if /i not "%~1"=="--nopause" pause
exit /b 1
