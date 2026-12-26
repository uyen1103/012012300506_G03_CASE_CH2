# Chú thích minh chứng E20 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E20_hd_g03_them_Domain_Admins_23h40.png
- **Mã:** E20
- **Nguồn:** G03-DC01, 19/12/2026 11:40:59 PM
- **Thao tác:** Get-Credential EXAMPLE\hd.g03; Add-ADGroupMember "Domain Admins" case.user.g03 -Credential
- **Giá trị quan sát:** Insufficient access rights to perform the operation
- **Ý nghĩa:** Phép thử âm: Helpdesk không quản trị được Domain Admins


## Phép thử âm trên OU Privileged (ngày 21/12/2026, G03-DC01)

## E20_OU_Privileged_tao_va_bi_tu_choi_21-12_2100.png
- **Mã:** E20
- **Nguồn:** G03-DC01, 21/12/2026, 20:59 đến 21:00:49
- **Thao tác:** Administrator tạo test.priv.g03 (Enabled False) trong OU=Privileged,OU=Case-G03; sau đó Set-ADUser trên tài khoản này với -Credential EXAMPLE\hd.g03
- **Giá trị quan sát:** tài khoản được tạo lúc 21:00:30; lệnh Set-ADUser của hd.g03 lúc 21:00:49 báo "Insufficient access rights" (ADException 8344)
- **Ý nghĩa:** Helpdesk không sửa được tài khoản trong OU Privileged (không có ủy quyền ở đó)

## E20_OU_Privileged_su_kien_4768_hd_g03_21-12_2100.png
- **Mã:** E20
- **Nguồn:** G03-DC01, 21/12/2026, ảnh chụp lúc 21:04:25
- **Thao tác:** đọc Security log, sự kiện 4768 của hd.g03
- **Giá trị quan sát:** sự kiện 4768 lúc 21:00:55 cho hd.g03
- **Ý nghĩa:** Xác nhận hd.g03 đã xác thực Kerberos tại thời điểm thử

## E20_hd_g03_badPwdCount_LockoutThreshold_21-12_2103.png
- **Mã:** E20
- **Nguồn:** G03-DC01, 21/12/2026 9:03:03 PM
- **Thao tác:** Get-ADUser hd.g03 -Properties badPwdCount, LockedOut, lastBadPasswordAttempt; Get-ADDefaultDomainPasswordPolicy
- **Giá trị quan sát:** hai lần thử thêm lúc khoảng 21:02 thất bại do xác thực (nhập sai mật khẩu, lỗi từ chối thông tin đăng nhập), KHÔNG phải do thiếu quyền; badPwdCount = 4, LockedOut = False, lastBadPasswordAttempt 21:02:33; LockoutThreshold = 0 (khóa tài khoản đang tắt), LockoutDuration và ObservationWindow 00:30:00
- **Ý nghĩa:** Ghi trung thực các lần nhập sai; phát hiện chính sách khóa tài khoản đang tắt (đề xuất xử lý ở báo cáo mục 7)

## E20_OU_Privileged_don_dep_test_priv_21-12_2105.png
- **Mã:** E20
- **Nguồn:** G03-DC01, 21/12/2026, 21:05:54
- **Thao tác:** Remove-ADUser test.priv.g03; Get-ADUser -Filter test.priv.g03
- **Giá trị quan sát:** lệnh xóa chạy lúc 21:05:54; truy vấn lại không trả về đối tượng
- **Ý nghĩa:** Dọn tài khoản thử, hồ sơ trở về trạng thái trước phép thử
