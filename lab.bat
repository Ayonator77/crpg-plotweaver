@echo off
REM lab.bat NAME [args]   debug build of labs\NAME into bin\NAME.exe, then run it.
REM                       Anything after NAME is passed to the lab program.
REM Same as typing:  odin build labs\NAME -debug -vet -out:bin\NAME.exe  then  bin\NAME.exe
REM Works from any folder. Exits with the lab's own exit code, or 1 if the build failed.
setlocal
pushd "%~dp0"

if "%~1"=="" goto :usage
if not exist "labs\%~1\" (
    echo No such lab: labs\%~1
    goto :usage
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

bin\%NAME%.exe%ARGS%
set "CODE=%errorlevel%"
popd
exit /b %CODE%

:usage
echo usage: lab.bat NAME [args]
echo labs:
for /d %%d in (labs\*) do echo   %%~nxd
popd
exit /b 1
