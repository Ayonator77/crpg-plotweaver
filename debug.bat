@echo off
REM debug.bat [engine options]   debug build, then open it in RAD Debugger (press F5 to start).
REM Options after debug.bat go to the engine, not the debugger. Debugger options go in RADDBG_OPTS.
REM Targets and breakpoints are saved in plotweaver.raddbg_project in the project root.
setlocal
pushd "%~dp0"

call "%~dp0build.bat"
if errorlevel 1 (
    popd
    exit /b 1
)

REM Prefer raddbg on PATH, else the install folder.
set "RADDBG=raddbg.exe"
where raddbg.exe >nul 2>nul || set "RADDBG=F:\raddbg\raddbg.exe"

REM Add --auto_run here to start the engine as soon as the debugger opens.
set "RADDBG_OPTS="

REM Full path to the exe, so the debugger never resolves it against its own folder.
REM start "" : the empty quotes are the window title. Without them, start would treat
REM the quoted debugger path as a title and open an empty terminal instead.
REM The debugger inherits this folder (the project root) as the engine's working directory.
start "" "%RADDBG%" "--project:%~dp0plotweaver.raddbg_project" %RADDBG_OPTS% "%~dp0bin\plotweaver.exe" %*

popd
exit /b 0
