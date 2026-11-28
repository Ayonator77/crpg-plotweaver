@echo off
REM run.bat [engine options]    debug build, then run it. Options are passed to the engine.
REM run.bat --fps=30            for example (command-line options arrive in Lesson 0.6)
REM For a release build, run build.bat release, then bin\plotweaver.exe yourself.
setlocal
pushd "%~dp0"

call "%~dp0build.bat"
if errorlevel 1 (
    popd
    exit /b 1
)

bin\plotweaver.exe %*
set "CODE=%errorlevel%"
popd
exit /b %CODE%
