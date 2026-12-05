@echo off
rem Starts the Rust server (no Java) the way app record/replay expects: same isolated data dir,
rem port from PORT (default 4599; 4567 is used by the installed Tachidesk), no browser/tray/WebUI/CEF.
rem Local-source fixtures (ADR-017) are copied into the fresh data dir, keeping their timestamps.
setlocal
set "RUST_ANYTHING_UNIT_HENTAIFOX=original"
set "RUST_ANYTHING_UNIT_COMIX=original"
if "%PORT%"=="" set "PORT=4599"
if "%CARGO_TARGET_DIR%"=="" set "CARGO_TARGET_DIR=D:\cargo-target"
if not exist "%~dp0data-record\local" robocopy "%~dp0rust\app-cases\fixtures\local" "%~dp0data-record\local" /E /COPY:DT /DCOPY:T /NFL /NDL /NJH /NJS /NP >nul
"%CARGO_TARGET_DIR%\release\suwayomi-server.exe" -Dsuwayomi.tachidesk.config.server.rootDir=./data-record -Dsuwayomi.tachidesk.config.server.port=%PORT% -Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -Dsuwayomi.tachidesk.config.server.systemTrayEnabled=false -Dsuwayomi.tachidesk.config.server.webUIEnabled=false -Dsuwayomi.tachidesk.config.server.kcefEnabled=false
