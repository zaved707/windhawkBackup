@echo off
:: This variable identifies the folder where this batch file is currently sitting
set "MY_FOLDER=%~dp0"

set "source=C:\ProgramData\Windhawk\ModsSource"
set "OUTPUT_FOLDER_REG=%MY_FOLDER%\Backup\registryBackup"
set "OUTPUT_FOLDER_MOD_SOURCE=%MY_FOLDER%\Backup\modSource"

:: create folders if they don't exist 
if not exist "%OUTPUT_FOLDER_MOD_SOURCE%" mkdir "%OUTPUT_FOLDER_MOD_SOURCE%"
if not exist "%OUTPUT_FOLDER_REG%" mkdir "%OUTPUT_FOLDER_REG%"
:: 2. Copy only .cpp files from the source to the current folder
copy "%source%\*.cpp" "%OUTPUT_FOLDER_MOD_SOURCE%"


:: CHANGE THIS: The registry key you want to back up
set "REG_PATH=HKEY_LOCAL_MACHINE\SOFTWARE\Windhawk"

:: Define the output filename inside the script's folder
set "OUTPUT=%OUTPUT_FOLDER_REG%\Registry_Backup.reg"

echo Exporting: %REG_PATH%
echo Saving to: %OUTPUT%

:: The /y flag overwrites the file if it already exists
reg export "%REG_PATH%" "%OUTPUT%" /y

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Done! The file is in the same folder as this script.
) else (
    echo.
    echo Error: Could not export. Check if the Registry path is correct.
)

pause