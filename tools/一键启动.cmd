@echo off
chcp 65001 >nul
title PetStore Launcher
setlocal

echo ================================================
echo  Pet Store System - starting up
echo ================================================
echo.

rem ---- helper: is a port already listening? ----
set "DB_UP="
set "BE_UP="
set "FE_UP="
netstat -ano | findstr /R /C:":3307 .*LISTENING" >nul && set "DB_UP=1"
netstat -ano | findstr /R /C:":8080 .*LISTENING" >nul && set "BE_UP=1"
netstat -ano | findstr /R /C:":5173 .*LISTENING" >nul && set "FE_UP=1"

if defined DB_UP (echo [1/3] MySQL already listening on 3307 - skip.) else (
  echo [1/3] Starting MySQL, wait 6s ...
  start "PetStore MySQL" "%~dp0start-mysql.cmd"
  timeout /t 6 >nul
)

if defined BE_UP (echo [2/3] Backend already listening on 8080 - skip.) else (
  echo [2/3] Starting backend, wait 12s ...
  start "PetStore Backend" "%~dp0start-backend.cmd"
  timeout /t 12 >nul
)

if defined FE_UP (echo [3/3] Frontend already listening on 5173 - just open browser.) else (
  echo [3/3] Starting frontend ...
)
call "%~dp0start-frontend.cmd"

echo.
echo Services:
echo   MySQL    : 127.0.0.1:3307
echo   Backend  : http://127.0.0.1:8080/api
echo   Frontend : http://127.0.0.1:5173
echo.
echo Accounts: admin / staff / owner   password: 123456
echo If the page still cannot open, check the three console windows for errors.
timeout /t 8 >nul
