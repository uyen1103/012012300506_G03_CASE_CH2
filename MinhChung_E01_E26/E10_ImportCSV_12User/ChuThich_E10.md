# Chú thích minh chứng E10 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E10_DC01_CSV_va_chay_Script_OK12.png
- **Mã:** E10
- **Nguồn:** G03-DC01, 18/12/2026 8:15 PM
- **Thao tác:** Tạo CSV 12 dòng, Import-Csv, chạy Script_G03.ps1
- **Giá trị quan sát:** Số dòng: 12; kết quả: OK=12 WARN=0 FAIL=0; Log: .\Import_G03_Log.csv
- **Ý nghĩa:** Nhập đủ 12 người dùng bằng script

## E10_DC01_dem_12_user_trong_OU_Users.png
- **Mã:** E10
- **Nguồn:** G03-DC01, 18/12/2026 8:16 PM
- **Thao tác:** Get-ADUser trong OU Users | Measure-Object
- **Giá trị quan sát:** Count = 12
- **Ý nghĩa:** Xác nhận đúng 12 người dùng trong OU


## E10_Import_G03_Log.csv
- **Mã:** E10
- **Nguồn:** G03-DC01, nhật ký do Script_G03.ps1 ghi ngày 18/12/2026 (20:15:42)
- **Thao tác:** Script ghi từng dòng Time, SamAccountName, Department, Status, Message
- **Giá trị quan sát:** 12 dòng, đều Status OK
- **Ý nghĩa:** Nhật ký nhập 12 người dùng, không chứa mật khẩu
