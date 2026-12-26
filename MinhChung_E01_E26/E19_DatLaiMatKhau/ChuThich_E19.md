# Chú thích minh chứng E19 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E19_truoc_pwdLastSet_0_18h56.png
- **Mã:** E19
- **Nguồn:** G03-DC01, 20/12/2026 6:56:53 PM
- **Thao tác:** Get-ADUser case.user.g03 -Properties pwdLastSet, LastLogonDate, badPwdCount
- **Giá trị quan sát:** pwdLastSet = 0; badPwdCount 0; chưa đăng nhập
- **Ý nghĩa:** Trạng thái bắt buộc đổi mật khẩu sau khi hd.g03 đặt lại

## E19_su_kien_4738_hd_g03_18h51.png
- **Mã:** E19
- **Nguồn:** G03-DC01, 20/12/2026 6:52:51 PM
- **Thao tác:** Get-WinEvent Security Id 4724,4738 từ 18:45 (kết quả đầu tiên hiển thị 4738)
- **Giá trị quan sát:** Sự kiện 4738 lúc 6:51:43 PM: Subject = hd.g03 (EXAMPLE), Target Account = case.user.g03, Password Last Set = <never> (pwdLastSet = 0)
- **Ý nghĩa:** hd.g03 đặt lại mật khẩu và buộc đổi mật khẩu cho case.user.g03 (nhật ký bảo mật DC01)

## E19_su_kien_4625_bat_doi_mat_khau.png
- **Mã:** E19
- **Nguồn:** G03-DC01, 20/12/2026 7:01:06 PM
- **Thao tác:** Get-WinEvent Id 4624, 4625, 4723, 4724, 4738 lọc case.user.g03
- **Giá trị quan sát:** Có các sự kiện 4625 lúc 6:55:17 PM và 6:55:40 PM cho case.user.g03
- **Ý nghĩa:** Đăng nhập bằng mật khẩu tạm bị yêu cầu đổi mật khẩu

## E19_sau_doi_mat_khau_pwdLastSet_19h06.png
- **Mã:** E19
- **Nguồn:** G03-DC01, 20/12/2026 7:06:54 PM
- **Thao tác:** Get-ADUser case.user.g03 -Properties pwdLastSet, PrimaryGroupID; Get-ADPrincipalGroupMembership
- **Giá trị quan sát:** pwdLastSet = 134422419110284599 (khác 0); PrimaryGroupID 513
- **Ý nghĩa:** Người dùng đã đổi mật khẩu, yêu cầu buộc đổi được thực thi

