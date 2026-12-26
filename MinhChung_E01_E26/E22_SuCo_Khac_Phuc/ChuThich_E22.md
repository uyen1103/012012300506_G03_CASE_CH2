# Chú thích minh chứng E22 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E22_Remove_hd_g03_khoi_Domain_Admins_23h33.png
- **Mã:** E22
- **Nguồn:** G03-DC01, 19/12/2026 11:33:24 PM
- **Thao tác:** Remove-ADGroupMember "Domain Admins" hd.g03; Get-ADGroupMember
- **Giá trị quan sát:** Domain Admins chỉ còn Administrator
- **Ý nghĩa:** Khắc phục bằng một thay đổi tối thiểu

## E22_DC02_Domain_Admins_chi_con_Administrator_23h34.png
- **Mã:** E22
- **Nguồn:** G03-DC02, 19/12/2026 11:34 PM
- **Thao tác:** Get-ADGroupMember "Domain Admins" -Server G03-DC02
- **Giá trị quan sát:** Chỉ còn Administrator
- **Ý nghĩa:** Thay đổi đã nhân bản sang DC02

## E22_hoi_quy_am_hd_g03_23h40.png
- **Mã:** E22
- **Nguồn:** G03-DC01, 19/12/2026 11:40:59 PM
- **Thao tác:** Phép thử hồi quy âm bằng hd.g03
- **Giá trị quan sát:** Insufficient access rights
- **Ý nghĩa:** Hồi quy: Helpdesk vẫn không được thêm vào nhóm đặc quyền

