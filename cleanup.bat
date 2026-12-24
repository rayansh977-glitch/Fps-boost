@echo off
title FPS Boost - Temporary File Cleanup
color 0A
echo.
echo  This removes temporary files only.
echo  Close games and apps first. Some files may be in use and will be skipped.
echo.
choice /c YN /m "Continue with cleanup"
if errorlevel 2 exit /b
echo.
echo Cleaning current user's temporary folder...
del /q /f "%TEMP%\*" 2>nul
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" 2>nul
echo.
echo Cleaning Windows temporary folder where permission allows...
del /q /f "%WINDIR%\Temp\*" 2>nul
for /d %%D in ("%WINDIR%\Temp\*") do rd /s /q "%%D" 2>nul
echo.
echo Finished. Files currently in use may have been skipped.
pause
