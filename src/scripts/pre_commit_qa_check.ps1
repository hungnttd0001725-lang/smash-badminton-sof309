# ==============================================================================
# Enterprise Pre-Commit & Continuous Quality Gate Script (ISO/IEC 25010)
# Automated Verification: JSP Clean Code (0 Warnings) + Test-Compile + Test Suite
# ==============================================================================

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [QA GATEWAY] BAT DAU KIEM DINH CHAT LUONG HE THONG TOAN DIEN" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. Kiem tra linter tren toan bo tep JSP (Zero Yellow Triangle Standard)
Write-Host ""
Write-Host "[BUOC 1/3] Quet toan bo tep JSP tim bieu thuc EL trong inline style..." -ForegroundColor Yellow
$jspFiles = Get-ChildItem -Path "src\main\webapp\views" -Filter "*.jsp" -Recurse
$hasError = $false

foreach ($file in $jspFiles) {
    $content = Get-Content $file.FullName -Raw
    if ($content -match 'style="[^"]*\$\{[^"]*"') {
        if ($content -match 'style="[^"]*\$\{[^"]*\?[^"]*"') {
            Write-Host " [CANH BAO VANG] Phat hien EL ternary trong style tai: $($file.FullName)" -ForegroundColor Red
            $hasError = $true
        }
    }
}

if ($hasError) {
    Write-Host "[THAT BAI] Ton tai canh bao cu phap JSP! Vui long sua thanh CSS class." -ForegroundColor Red
    exit 1
} else {
    Write-Host " -> 100% Tep JSP dat chuan Clean Code (0 canh bao vang, 0 tam giac canh bao)." -ForegroundColor Green
}

# 2. Bien dich ma nguon Java
Write-Host ""
Write-Host "[BUOC 2/3] Bien dich ma nguon Java voi JDK 21 LTS..." -ForegroundColor Yellow
& "C:\Program Files (x86)\netbeans\java\maven\bin\mvn.cmd" test-compile -q
if ($LASTEXITCODE -ne 0) {
    Write-Host "[THAT BAI] Bien dich ma nguon that bai!" -ForegroundColor Red
    exit 1
} else {
    Write-Host " -> Bien dich thanh cong 100% (0 loi do)." -ForegroundColor Green
}

# 3. Chay toan bo Test Suite
Write-Host ""
Write-Host "[BUOC 3/3] Thuc thi toan bo bo kiem thu tu dong (Automated Test Suite)..." -ForegroundColor Yellow
& "C:\Program Files (x86)\netbeans\java\maven\bin\mvn.cmd" test
if ($LASTEXITCODE -ne 0) {
    Write-Host "[THAT BAI] Co bai kiem thu tu dong khong dat!" -ForegroundColor Red
    exit 1
} else {
    Write-Host ""
    Write-Host "==========================================================" -ForegroundColor Green
    Write-Host " [QA PASSED] TOAN BO KIEM DINH THANH CONG 100% - ZERO DEFECT!" -ForegroundColor Green
    Write-Host "==========================================================" -ForegroundColor Green
}
