# Chú thích minh chứng E13 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E13_CL01_man_hinh_dang_nhap_EXAMPLE_case.user.g03.png
- **Mã:** E13
- **Nguồn:** G03-CL01
- **Thao tác:** Đăng nhập Other user EXAMPLE\case.user.g03
- **Giá trị quan sát:** Màn hình đăng nhập domain EXAMPLE
- **Ý nghĩa:** Đăng nhập bằng tài khoản miền

## E13_CL01_bat_buoc_doi_mat_khau.png
- **Mã:** E13
- **Nguồn:** G03-CL01, phiên đăng nhập lần đầu của case.user.g03 (20/12/2026, trước 7:06 PM)
- **Thao tác:** Đăng nhập lần đầu bằng mật khẩu tạm
- **Giá trị quan sát:** Thông báo "password must be changed before signing in"
- **Ý nghĩa:** pwdLastSet = 0 buộc đổi mật khẩu

## E13_CL01_doi_mat_khau_thanh_cong.png
- **Mã:** E13
- **Nguồn:** G03-CL01
- **Thao tác:** Đổi mật khẩu
- **Giá trị quan sát:** "Your password has been changed"
- **Ý nghĩa:** Người dùng đổi mật khẩu thành công

## E13_CL01_whoami_all_20-12_1906.png
- **Mã:** E13
- **Nguồn:** G03-CL01, 20/12/2026 7:06:19 PM
- **Thao tác:** Get-Date; whoami /all
- **Giá trị quan sát:** User example\case.user.g03, SID ...-1123; nhóm Everyone, BUILTIN\Users, INTERACTIVE, Authenticated Users
- **Ý nghĩa:** Phiên đăng nhập và token hiệu lực

