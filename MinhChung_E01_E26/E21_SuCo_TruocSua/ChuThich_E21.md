# Chú thích minh chứng E21 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E21_snapshot_G03-PRE-FAULT_DC01.png
- **Mã:** E21
- **Nguồn:** G03-DC01, Snapshot Manager, 19/12/2026 11:28:24 PM
- **Thao tác:** Mở Snapshot Manager
- **Giá trị quan sát:** Snapshot G03-PRE-FAULT
- **Ý nghĩa:** Điểm hoàn tác trước khi tạo lỗi T27

## E21_snapshot_G03-PRE-FAULT_DC02.png
- **Mã:** E21
- **Nguồn:** G03-DC02, Snapshot Manager, 19/12/2026 11:29:08 PM
- **Thao tác:** Mở Snapshot Manager
- **Giá trị quan sát:** Snapshot G03-PRE-FAULT
- **Ý nghĩa:** Điểm hoàn tác trên DC02

## E21_Domain_Admins_co_hd_g03_23h30.png
- **Mã:** E21
- **Nguồn:** G03-DC01, 19/12/2026 11:30:31 PM
- **Thao tác:** Get-ADGroupMember "Domain Admins"; Get-ADPrincipalGroupMembership hd.g03; Get-ADGroupMember GG_G03_Helpdesk_L1
- **Giá trị quan sát:** Domain Admins gồm Administrator và hd.g03
- **Ý nghĩa:** Triệu chứng chụp trước khi sửa

## E21_su_kien_4728_23h31.png
- **Mã:** E21
- **Nguồn:** G03-DC01, 19/12/2026 11:31:26 PM
- **Thao tác:** Get-WinEvent Id 4728 từ 23:25
- **Giá trị quan sát:** Sự kiện 4728 lúc 11:29:42 PM
- **Ý nghĩa:** Giả thuyết 1: thêm trực tiếp vào Domain Admins

## E21_chi_tiet_4728_Subject_Administrator.png
- **Mã:** E21
- **Nguồn:** G03-DC01, 19/12/2026
- **Thao tác:** Đọc chi tiết 4728
- **Giá trị quan sát:** Subject Administrator; Member CN=hd.g03,OU=IT,OU=Users,OU=Case-G03; Group Domain Admins
- **Ý nghĩa:** Xác định người thực hiện và đối tượng bị thêm

## E21_ACL_OU_Users_Helpdesk_23h31.png
- **Mã:** E21
- **Nguồn:** G03-DC01, 19/12/2026 11:31:43 PM
- **Thao tác:** Get-ACL OU Users, lọc Helpdesk
- **Giá trị quan sát:** ACE của EXAMPLE\GG_G03_Helpdesk_L1: WriteProperty, Allow, Descendents
- **Ý nghĩa:** Giả thuyết 3: kiểm tra ACL

## E21_ACL_ObjectType_23h32.png
- **Mã:** E21
- **Nguồn:** G03-DC01, 19/12/2026 11:32:47 PM
- **Thao tác:** Get-ACL, hiển thị ObjectType và InheritedObjectType
- **Giá trị quan sát:** ObjectType 28630ebf..., bf967a0a..., 00299570...; InheritedObjectType bf967aba... (user)
- **Ý nghĩa:** ACL đúng thiết kế, loại trừ giả thuyết 3

