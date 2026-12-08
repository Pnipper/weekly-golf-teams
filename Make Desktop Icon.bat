@echo off
title Golf Teams - Make Desktop Icon
rem Weekly Golf Teams - developed by Paul Nipper
rem Puts a "Golf Teams" icon with the golf logo on the Desktop.
rem Keep this file in the same folder as "Weekly Golf Teams.html" and "Golf Teams Icon.ico".

set "DIR=%~dp0"
set "APP=Weekly Golf Teams.html"
if not exist "%DIR%%APP%" set "APP=Weekly-Golf-Teams.html"
if not exist "%DIR%%APP%" goto missing
if not exist "%DIR%Golf Teams Icon.ico" goto missing

powershell -NoProfile -Command "$d=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -ComObject WScript.Shell).CreateShortcut($d+'\Golf Teams.lnk'); $s.TargetPath=$env:DIR+$env:APP; $s.IconLocation=$env:DIR+'Golf Teams Icon.ico,0'; $s.WorkingDirectory=$env:DIR; $s.Description='Weekly Golf Teams'; $s.Save()"
if errorlevel 1 goto failed

echo.
echo  Done! Look on your Desktop for the "Golf Teams" icon.
echo  Double-click it any time to open the program.
echo.
pause
exit /b

:missing
echo.
echo  This file needs to be in the same folder as
echo  "Weekly Golf Teams.html" and "Golf Teams Icon.ico".
echo  Move them all into one folder and try again.
echo.
pause
exit /b

:failed
echo.
echo  Sorry, the icon could not be made. Follow the
echo  "Putting the golf logo on your desktop" steps in the READ ME instead.
echo.
pause
