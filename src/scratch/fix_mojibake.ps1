[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$files = Get-ChildItem -Path "src\main\webapp\views" -Filter "*.jsp" -Recurse
$search = "123 Nguy" + [char]0x00E1 + [char]0x00BB + [char]0x0085 + "n V" + [char]0x0102 + [char]0x0103 + "n Linh, " + [char]0x0102 + " N"
$replace = "123 Nguyễn Văn Linh, ĐN"

$count = 0
foreach ($f in $files) {
    $raw = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    if ($raw.Contains($search)) {
        $raw = $raw.Replace($search, $replace)
        [System.IO.File]::WriteAllText($f.FullName, $raw, [System.Text.Encoding]::UTF8)
        $count++
        Write-Host "Fixed mojibake in: $($f.FullName)"
    }
}
Write-Host "Total files fixed: $count"
