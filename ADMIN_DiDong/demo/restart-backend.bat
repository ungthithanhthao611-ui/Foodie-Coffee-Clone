@echo off
echo ========================================
echo   AUTO RESTART BACKEND SPRING BOOT
echo ========================================
echo.

cd /d "d:\DIDONG\ADMIN_DiDong\demo"

echo [1/3] Dang dung server hien tai...
taskkill /F /IM java.exe 2>nul
timeout /t 2 /nobreak >nul

echo [2/3] Dang clean va build lai project...
call mvn clean package -DskipTests
if errorlevel 1 (
    echo.
    echo [ERROR] Build that bai! Kiem tra lai code.
    pause
    exit /b 1
)

echo [3/3] Dang khoi dong server...
echo.
echo ========================================
echo   SERVER DANG CHAY TAI: http://localhost:8080
echo   Nhan Ctrl+C de dung server
echo ========================================
echo.

call mvn spring-boot:run
