# Chú thích minh chứng E09 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E09_DC01_cay_OU_Case-G03.png
- **Mã:** E09
- **Nguồn:** G03-DC01, 18/12/2026 8:03 PM
- **Thao tác:** Chuyển 4 OU phòng ban vào Users, đổi ServiceAccounts thành Service Accounts, bật ProtectedFromAccidentalDeletion, liệt kê OU
- **Giá trị quan sát:** Case-G03 có Users (Operations, Sales, Finance, IT), Computers, Service Accounts, Privileged
- **Ý nghĩa:** Cây OU đúng thiết kế E03


## E09_DC01_ProtectedFromAccidentalDeletion_21-12_20h59.png
- **Mã:** E09
- **Nguồn:** G03-DC01, 21/12/2026 8:59:05 PM
- **Thao tác:** Get-ADOrganizationalUnit -Filter * | Select Name, ProtectedFromAccidentalDeletion (OU Case-G03 và các OU con)
- **Giá trị quan sát:** cả 9 OU đều ProtectedFromAccidentalDeletion = True
- **Ý nghĩa:** Xác nhận cờ chống xóa nhầm của cây OU (kiểm tra lại ngày 21/12, sau khi dựng ngày 18/12)
