@echo off
:: 1. Define the destination folder
set "destination=C:\ProgramData\Windhawk\ModsSource"
set "MY_FOLDER=%~dp0"
:: 2. Create the folder if it doesn't exist
if not exist "%destination%" mkdir "%destination%"

:: 3. Move .cpp and .h files from the current folder
copy "%MY_FOLDER%Backup\modSource\*.cpp" "%destination%"

regedit.exe /s "%MY_FOLDER%Backup\registryBackup\Registry_Backup.reg"

pause