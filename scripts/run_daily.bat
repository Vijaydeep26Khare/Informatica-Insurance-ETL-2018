@echo off
setlocal

if "%~1"=="" (
  echo Usage: run_daily.bat ^<environment^>
  exit /b 2
)

set ENV=%~1
set WORKDIR=%~dp0..
set LOGDIR=%WORKDIR%\logs
if not exist "%LOGDIR%" mkdir "%LOGDIR%"

set LOGFILE=%LOGDIR%\insurance-etl-%DATE:~-4%%DATE:~-7,2%%DATE:~-10,2%.log

echo Starting Insurance ETL for %ENV% at %DATE% %TIME% > "%LOGFILE%"
echo Set -ParamsFile config\%ENV%.params.txt and execute pmcmd startworkflow here. >> "%LOGFILE%"

echo Placeholder batch completed. Configure pmcmd and SQL Server credentials before production use.
exit /b 0
