@echo off
:: CHANGE THIS: The exact registry path you want to delete
set "TARGET_KEY=HKEY_LOCAL_MACHINE\SOFTWARE\Windhawk"
:: 1. Define the target folder
set "target=C:\ProgramData\Windhawk\ModsSource"

:: 2. Delete all .cpp files in that folder
del /q "%target%\*.cpp

echo WARNING: You are about to delete: %TARGET_KEY%
echo This action is permanent and cannot be undone.
pause

:: /f forces deletion without asking for confirmation for every sub-key
reg delete "%TARGET_KEY%" /f

if %ERRORLEVEL% EQU 0 (
    echo Successfully deleted the registry folder.
) else (
    echo Error: Could not delete the key. Check if the path exists or run as Admin.
)

pause