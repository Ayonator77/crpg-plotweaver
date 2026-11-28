@echo off
REM labdebug.bat NAME [args]   debug build of labs\NAME, then open it in RAD Debugger (F5 to start).
REM                            Anything after NAME is passed to the lab program.
REM Same as typing:  odin build labs\NAME -debug -vet -out:bin\NAME.exe
REM             then  raddbg "--project:<repo>\labs.raddbg_project" "<repo>\bin\NAME.exe"
REM All labs share one debugger project file, separate from the engine's.
setlocal
pushd "%~dp0"

if "%~1"=="" (
    echo usage: labdebug.bat NAME [args]
    popd
    exit /b 1
)
if not exist "labs\%~1\" (
    echo No such lab: labs\%~1
    popd
    exit /b 1
)

set "NAME=%~1"
REM Everything after NAME, untouched. (Using shift instead would split --fps=30 at the =.)
set "ALL=%*"
call set "ARGS=%%ALL:*%~1=%%"

if not exist bin mkdir bin
if not exist bin\SDL3.dll copy /y "F:\odin\vendor\sdl3\SDL3.dll" bin\ >nul

odin build labs\%NAME% -debug -vet -out:bin\%NAME%.exe
if errorlevel 1 (
    echo Build failed.
    popd
    exit /b 1
)

set "RADDBG=raddbg.exe"
where raddbg.exe >nul 2>nul || set "RADDBG=F:\raddbg\raddbg.exe"

REM start "" : the empty quotes are the window title (see debug.bat).
start "" "%RADDBG%" "--project:%~dp0labs.raddbg_project" "%~dp0bin\%NAME%.exe"%ARGS%

popd
exit /b 0
