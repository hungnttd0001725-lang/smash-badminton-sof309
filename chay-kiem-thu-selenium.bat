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
echo   CHAY KIEM THU TU DONG SELENIUM UI (CHROME)
echo   Luu y: Web http://localhost:8080/badmintonshop.vn phai dang mo!
echo ============================================================
call "%MVN_CMD%" test -Pselenium -Dheadless=false
echo.
if %ERRORLEVEL% EQU 0 (
    echo [THANH CONG] Tat ca test case Selenium da PASS!
) else (
    echo [THAT BAI] Co loi khi chay kiem thu. Kiem tra Tomcat port 8080 hoac xem log phia tren.
)
pause
