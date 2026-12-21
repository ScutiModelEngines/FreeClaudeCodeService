@echo off
rem FreeClaudeCodeService menu. Deploy copies the build files only and starts nothing.
cd /d "%~dp0"
set HOST=lex@scutiserver1.local
set DEST=/media/ZimaOS-HD/Apps/ModelEngines/FreeClaudeCodeService
if /i "%~1"=="deploy" goto deploy

:menu
echo.
echo FreeClaudeCodeService
echo.
echo   1  Deploy ^(copy build files to the server, starts nothing^)
echo   Q  Quit
echo.
choice /c 1Q /n /m "What do you want to do? "
if errorlevel 2 exit /b 0

:deploy
echo Copying build files to %HOST%:%DEST% ...
ssh %HOST% "mkdir -p %DEST%" || goto fail
scp Dockerfile docker-compose.yml nginx.conf.template %HOST%:%DEST%/ || goto fail
echo Done. On the server: docker compose up -d --build
pause
exit /b 0

:fail
echo Copy failed.
pause
exit /b 1
