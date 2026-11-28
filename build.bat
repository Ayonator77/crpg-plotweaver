@echo off
REM build.bat            debug build: -debug -vet, into bin\plotweaver.exe
REM build.bat release    release build: -o:speed -vet, no debug info, same exe name
REM Works from any folder. Exits with code 1 if the build fails, so callers can stop.
setlocal
pushd "%~dp0"

if not exist bin mkdir bin

REM SDL3.dll has to sit next to the exe, or Windows can't start it (exit code 0xC0000135).
REM bin\ is ignored by git, so a fresh checkout doesn't have it.
if not exist bin\SDL3.dll copy /y "F:\odin\vendor\sdl3\SDL3.dll" bin\ >nul

set "MODE=-debug"
if /i "%~1"=="release" set "MODE=-o:speed"

odin build src -collection:pw=src %MODE% -vet -out:bin\plotweaver.exe
if errorlevel 1 (
    echo Build failed.
    popd
    exit /b 1
)

popd
exit /b 0
