@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
rem Otvori prezentaciu v samostatnom okne na celu obrazovku.
set "P=%~dp0index.html"
set "U=!P:\=/!"
set "U=file:///!U: =%%20!"
set "EDGE1=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
set "EDGE2=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
set "CHROME1=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
set "CHROME2=%LocalAppData%\Google\Chrome\Application\chrome.exe"
for %%B in ("%EDGE1%" "%EDGE2%" "%CHROME1%" "%CHROME2%") do (
  if exist %%B (
    start "" %%B --app="!U!" --start-fullscreen
    exit /b
  )
)
start "" "%P%"
