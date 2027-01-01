@echo off
rem Baut den Firmware-Test am PC und laesst ihn laufen. Braucht die Visual Studio Build Tools (C++).
setlocal
for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set VS=%%i
if not defined VS echo Visual Studio Build Tools nicht gefunden& exit /b 1
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul 2>nul
cd /d "%~dp0"
if not exist build mkdir build
cl /nologo /std:c++20 /utf-8 /EHsc /O2 /W3 /wd4244 /wd4305 /wd4267 /D_CRT_SECURE_NO_WARNINGS /I..\..\firmware\include test.cpp /Fobuild\test.obj /Febuild\test.exe >build\test.log || (type build\test.log & exit /b 1)
build\test.exe
exit /b %errorlevel%
