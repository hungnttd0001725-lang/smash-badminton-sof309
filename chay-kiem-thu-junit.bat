@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "MVN_CMD=C:\Program Files\NetBeans-25\netbeans\java\maven\bin\mvn.cmd"
if not exist "%MVN_CMD%" (
    echo [LOI] Khong tim thay Maven tai: %MVN_CMD%
    pause
    exit /b 1
)
echo ============================================================
echo   CHAY KIEM THU TU DONG JUNIT 5 (UNIT & INTEGRATION TESTS)
echo ============================================================
call "%MVN_CMD%" test
echo.
if %ERRORLEVEL% EQU 0 (
    echo [THANH CONG] Toan bo bo kiem thu JUnit 5 da PASS!
) else (
    echo [THAT BAI] Co test case that bai, vui long xem log phia tren.
)
pause
