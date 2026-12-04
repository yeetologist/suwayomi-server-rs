@echo off
rem Starts the built server the way app record/replay expects: isolated data dir,
rem port from PORT (default 4599; 4567 is used by the installed Tachidesk), no browser/tray/WebUI/CEF.
rem Local-source fixtures (ADR-017) are copied into the fresh data dir, keeping their timestamps.
setlocal
if "%PORT%"=="" set "PORT=4599"
if not exist "%~dp0data-record\local" robocopy "%~dp0rust\app-cases\fixtures\local" "%~dp0data-record\local" /E /COPY:DT /DCOPY:T /NFL /NDL /NJH /NJS /NP >nul
set "JAVA_TOOL_OPTIONS=-Dsuwayomi.tachidesk.config.server.rootDir=./data-record -Dsuwayomi.tachidesk.config.server.port=%PORT% -Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -Dsuwayomi.tachidesk.config.server.systemTrayEnabled=false -Dsuwayomi.tachidesk.config.server.webUIEnabled=false -Dsuwayomi.tachidesk.config.server.kcefEnabled=false"
java -jar "%~dp0server\build\Suwayomi-Server-v2.4.2512.jar"
