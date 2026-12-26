# Chú thích minh chứng E12 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E12_DC01_tao_hd_svc_app_case.png
- **Mã:** E12
- **Nguồn:** G03-DC01, 18/12/2026 8:17 PM
- **Thao tác:** New-ADUser hd.g03, svc_app_g03, case.user.g03; thêm hd.g03 vào GG_G03_Helpdesk_L1
- **Giá trị quan sát:** hd.g03 nằm CN=hd.g03,OU=IT,OU=Users,OU=Case-G03; Enabled True
- **Ý nghĩa:** Tạo đúng OU, mật khẩu nhập ẩn bằng Read-Host -AsSecureString

## E12_DC01_nhom_cua_tai_khoan_va_dsacls.png
- **Mã:** E12
- **Nguồn:** G03-DC01, 18/12/2026 8:18 PM
- **Thao tác:** Get-ADPrincipalGroupMembership ba tài khoản; kiểm kê nhóm đặc quyền; dsacls ghi ACL_Truoc_C05.txt
- **Giá trị quan sát:** hd.g03: Domain Users, GG_G03_Helpdesk_L1; svc_app_g03 và case.user.g03: Domain Users
- **Ý nghĩa:** Không tài khoản đặc thù nào thuộc nhóm cao

## E12_DC01_kiem_ke_nhom_dac_quyen.png
- **Mã:** E12
- **Nguồn:** G03-DC01, 19/12/2026 8:20 PM
- **Thao tác:** Get-ADGroupMember -Recursive cho 5 nhóm đặc quyền
- **Giá trị quan sát:** Domain Admins, Enterprise Admins, Schema Admins, Administrators chỉ có Administrator; Account Operators trống
- **Ý nghĩa:** Kiểm kê nhóm cấp cao sạch trước thử nghiệm

## E12_DC02_ACE_Helpdesk_tren_case_user.png
- **Mã:** E12
- **Nguồn:** G03-DC02, 19/12/2026
- **Thao tác:** Get-Acl AD:\CN=case.user.g03... | lọc Helpdesk
- **Giá trị quan sát:** Ba ACE cho GG_G03_Helpdesk_L1: ExtendedRight 00299570-... (Reset Password), WriteProperty bf967a0a-... (pwdLastSet), WriteProperty 28630ebf-... (lockoutTime), InheritanceType All
- **Ý nghĩa:** Ủy quyền hiệu lực trên đối tượng người dùng từ DC02

