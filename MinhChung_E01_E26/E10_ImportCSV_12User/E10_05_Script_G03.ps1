# Script_G03.ps1
# Nhóm 3 | G = 3 | nn = 03
# Nhập người dùng từ DanhSachNguoiDung_G03.csv vào OU=Case-G03.
# Chạy trên DC01 bằng PowerShell quản trị.
# Mật khẩu khởi tạo được nhập khi chạy, không lưu trong script, CSV hoặc log.
# Thứ tự: tạo OU -> tạo nhóm (T18) -> chạy script này.

param(
    [string]$CsvPath = '.\DanhSachNguoiDung_G03.csv',
    [string]$LogPath = '.\Import_G03_Log.csv'
)

Import-Module ActiveDirectory

$base    = 'DC=corp,DC=example,DC=test'
$caseOU  = "OU=Case-G03,$base"
$allowed = @('Operations', 'Sales', 'Finance', 'IT')

if (-not (Test-Path $CsvPath)) { throw "Không tìm thấy CSV: $CsvPath" }
$rows = Import-Csv -Path $CsvPath -Encoding UTF8

# 1. Kiểm tra dữ liệu trước khi tạo bất kỳ tài khoản nào
$required = 'SamAccountName','GivenName','Surname','DisplayName','UPN','Department','Title','Group','Enabled'
$header   = ($rows | Get-Member -MemberType NoteProperty).Name
$missing  = $required | Where-Object { $_ -notin $header }
if ($missing) { throw "CSV thiếu cột: $($missing -join ', ')" }

$dupSam = $rows | Group-Object SamAccountName | Where-Object Count -gt 1
if ($dupSam) { throw "SamAccountName trùng trong CSV: $($dupSam.Name -join ', ')" }

$badDept = $rows | Where-Object { $_.Department -notin $allowed }
if ($badDept) { throw "Department không khớp OU: $($badDept.SamAccountName -join ', ')" }

Write-Host "Kiểm tra CSV OK: $($rows.Count) dòng."

# 2. Nhập mật khẩu khởi tạo (không hiển thị)
$initPassword = Read-Host 'Nhap mat khau khoi tao (khong hien thi)' -AsSecureString

# 3. Tạo tài khoản và ghi log từng dòng
$results = foreach ($r in $rows) {
    $status = 'OK'
    $msg    = ''
    try {
        $existing = Get-ADUser -Filter "SamAccountName -eq '$($r.SamAccountName)'" -ErrorAction SilentlyContinue
        if ($existing) { throw 'WARN: tài khoản đã tồn tại, bỏ qua' }

        $ou = "OU=$($r.Department),OU=Users,$caseOU"
        New-ADUser `
            -Name $r.DisplayName `
            -GivenName $r.GivenName `
            -Surname $r.Surname `
            -DisplayName $r.DisplayName `
            -SamAccountName $r.SamAccountName `
            -UserPrincipalName $r.UPN `
            -Title $r.Title `
            -Path $ou `
            -AccountPassword $initPassword `
            -Enabled ([bool]::Parse($r.Enabled)) `
            -ChangePasswordAtLogon $true

        Add-ADGroupMember -Identity $r.Group -Members $r.SamAccountName
        $msg = "Thêm vào nhóm $($r.Group)"
    }
    catch {
        if ($_.Exception.Message -like 'WARN:*') { $status = 'WARN' } else { $status = 'FAIL' }
        $msg = $_.Exception.Message
    }

    [pscustomobject]@{
        Time           = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
        SamAccountName = $r.SamAccountName
        Department     = $r.Department
        Status         = $status
        Message        = $msg
    }
}

# 4. Ghi log và tóm tắt
$results | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8
$ok   = ($results | Where-Object Status -eq 'OK').Count
$warn = ($results | Where-Object Status -eq 'WARN').Count
$fail = ($results | Where-Object Status -eq 'FAIL').Count
Write-Host "Kết quả: OK=$ok WARN=$warn FAIL=$fail. Log: $LogPath"
