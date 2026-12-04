@echo off
setlocal
cd /d "%~dp0"
title IARE Campus Shuttle
where javac >nul 2>&1
if errorlevel 1 goto nojava
where java >nul 2>&1
if errorlevel 1 goto nojava
if not exist out mkdir out
if not exist data mkdir data
set "HOST=127.0.0.1"
set "PORT=8080"
echo Compiling Java backend...
javac -encoding UTF-8 -d out src\*.java
if errorlevel 1 goto failed
echo Open http://127.0.0.1:8080 in your browser.
echo Keep this window open. Press Ctrl+C to stop.
java -cp out ShuttleServer --open-browser
if errorlevel 1 goto failed
exit /b 0
:nojava
echo Install JDK 17 or 21 and add its bin folder to PATH.
pause
exit /b 1
:failed
echo Startup failed. Check the errors above. Port 8080 may already be in use.
pause
exit /b 1
