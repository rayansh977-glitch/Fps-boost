@echo off
title FPS Boost - Safe Windows Gaming Setup
color 0B
echo.
echo  FPS Boost - Safe Windows gaming setup
echo  -------------------------------------
echo  This tool opens built-in Windows settings.
echo  It does not disable services or change the registry.
echo.
echo  1. Open Windows Game Mode settings
echo  2. Open Graphics settings
echo  3. Open Power settings
echo  4. Open Startup apps settings
echo  5. Exit
echo.
choice /c 12345 /n /m "Choose an option: "
if errorlevel 5 goto end
if errorlevel 4 start ms-settings:startupapps & goto end
if errorlevel 3 start ms-settings:powersleep & goto end
if errorlevel 2 start ms-settings:display-advancedgraphics & goto end
if errorlevel 1 start ms-settings:gaming-gamemode & goto end
:end
exit /b
