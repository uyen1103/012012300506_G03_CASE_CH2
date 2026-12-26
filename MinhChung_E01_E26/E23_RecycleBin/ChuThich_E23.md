# Chú thích minh chứng E23 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E23_truoc_bat_EnabledScopes_trong_23h23.png
- **Mã:** E23
- **Nguồn:** G03-DC01, 19/12/2026 11:23:54 PM
- **Thao tác:** Get-ADOptionalFeature trên DC01, DC02; netdom query fsmo; repadmin /replsummary
- **Giá trị quan sát:** EnabledScopes {} trên cả hai DC; năm vai trò ở DC01
- **Ý nghĩa:** Trạng thái trước khi bật Recycle Bin

## E23_bat_Recycle_Bin_23h24.png
- **Mã:** E23
- **Nguồn:** G03-DC01, 19/12/2026 11:24:35 PM
- **Thao tác:** Start-Transcript RB_Enable.txt; Enable-ADOptionalFeature "Recycle Bin Feature" ForestOrConfigurationSet corp.example.test
- **Giá trị quan sát:** Cảnh báo irreversible; EnabledScopes {CN=Partitions,CN=Configuration,DC=corp,DC=example,DC=test}
- **Ý nghĩa:** Bật Recycle Bin có transcript

## E23_DC02_thay_EnabledScopes_23h26.png
- **Mã:** E23
- **Nguồn:** G03-DC02, 19/12/2026 11:26:35 PM
- **Thao tác:** Get-ADOptionalFeature -Server G03-DC02; repadmin /replsummary
- **Giá trị quan sát:** EnabledScopes có CN=NTDS Settings,CN=G03-DC02,...
- **Ý nghĩa:** Thay đổi đã nhân bản sang DC02

## E23_truoc_xoa_case_user_23h42.png
- **Mã:** E23
- **Nguồn:** G03-DC01, 19/12/2026 11:42:22 PM
- **Thao tác:** Get-ADUser case.user.g03 | Select DistinguishedName, Enabled, UPN, Groups
- **Giá trị quan sát:** CN=case.user.g03,OU=IT,OU=Users,OU=Case-G03; Enabled True; UPN case.user.g03@corp.example.test
- **Ý nghĩa:** Thuộc tính trước khi xóa (để đối chiếu E24)

## E23_xoa_va_Deleted_Objects_23h42.png
- **Mã:** E23
- **Nguồn:** G03-DC01, 19/12/2026 11:42:41 PM
- **Thao tác:** Remove-ADUser case.user.g03; Get-ADObject isDeleted -eq $true -IncludeDeletedObjects
- **Giá trị quan sát:** Có đối tượng case.user.g03 trong CN=Deleted Objects, LastKnownParent OU=IT,OU=Users,OU=Case-G03
- **Ý nghĩa:** Người dùng xuất hiện trong Deleted Objects

