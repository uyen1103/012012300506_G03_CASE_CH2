# E03 – Thiết kế cây OU, nhóm và danh sách người dùng

**Nhóm 3 | G = 3 | nn = 03**
**Người thực hiện:** Yến | **Người kiểm tra:** Phúc

## 1. Cây OU

```
corp.example.test
└── OU=Case-G03
    ├── OU=Users
    │   ├── OU=Operations
    │   ├── OU=Sales
    │   ├── OU=Finance
    │   └── OU=IT
    ├── OU=Computers
    ├── OU=Service Accounts
    └── OU=Privileged
```

Tất cả OU bật **ProtectedFromAccidentalDeletion**.

### Giải thích thiết kế

- **OU là ranh giới ủy quyền và áp dụng chính sách.** OU Users là nơi Helpdesk được đặt lại mật khẩu và mở khóa (E19). Vì vậy mọi tài khoản người dùng thường nằm dưới OU Users.
- **Bốn OU phòng ban nằm dưới Users** để cùng một phạm vi ủy quyền bao phủ toàn bộ người dùng, nhưng vẫn tách được theo phòng ban để tổ chức và áp dụng chính sách sau này.
- **Computers** chứa CL01. **Service Accounts** chứa svc_app_g03. **Privileged** chứa tài khoản đặc quyền (không chứa hd.g03). Helpdesk không có quyền trên OU Privileged.
- **Không thiết kế OU theo sơ đồ chức danh** vì chức danh thay đổi thường xuyên, trong khi phòng ban ổn định hơn. Quyền được gán qua nhóm, không gán qua cấu trúc OU.

## 2. Nhóm

| Nhóm | Scope | Thành viên | Ghi chú |
|---|---|---|---|
| GG_G03_Operations_Users | Global | 3 người Operations | Gán quyền truy cập theo vai trò |
| GG_G03_Sales_Users | Global | 3 người Sales | |
| GG_G03_Finance_Users | Global | 3 người Finance | |
| GG_G03_IT_Users | Global | 3 người IT | |
| GG_G03_Helpdesk_L1 | Global | hd.g03 | Không thuộc nhóm đặc quyền |

**Lý do chọn Global:** nhóm Global chứa người dùng cùng domain và dùng để gán vai trò. Không dùng Domain Local cho nhóm chứa người dùng vì nhóm này chỉ có ý nghĩa trong domain cục bộ khi cấp quyền tài nguyên.

**Lý do gán qua nhóm:** khi người dùng chuyển phòng, chỉ cần đổi thành viên nhóm và đổi OU. Không phải sửa từng quyền trên từng tài nguyên.

## 3. Tài khoản

| Tài khoản | OU | Mục đích | Không được thuộc |
|---|---|---|---|
| hd.g03 | OU=IT,OU=Users,OU=Case-G03 | Tài khoản Helpdesk tác nghiệp (không đặt trong Privileged) | Domain Admins, Enterprise Admins, Schema Admins, Administrators |
| svc_app_g03 | Service Accounts | Tài khoản dịch vụ | Nhóm đặc quyền |
| case.user.g03 | Users/IT | Người dùng kiểm thử | Nhóm đặc quyền |

## 4. Danh sách 12 người dùng

Xem file `DanhSachNguoiDung_G03.csv` ở thư mục gốc hồ sơ. Mỗi dòng có: họ tên, SamAccountName, UPN, phòng ban, chức danh, nhóm, trạng thái Enabled, và bắt buộc đổi mật khẩu ở lần đăng nhập đầu.

Quy ước:
- Tên phòng ban trong CSV phải khớp đúng: Operations, Sales, Finance, IT.
- SamAccountName dạng `họ.tên`, không dấu, không khoảng trắng.
- Mỗi phòng 3 người.

## 5. Vòng đời joiner – mover – leaver

- **Joiner:** tạo tài khoản đúng OU phòng ban, thêm vào nhóm phòng ban, bật đổi mật khẩu lần đầu.
- **Mover:** đổi nhóm phòng ban (xóa nhóm cũ, thêm nhóm mới), đưa sang OU phòng ban mới. Không giữ quyền cũ.
- **Leaver:** tắt tài khoản (Enabled = False), gỡ khỏi các nhóm, chuyển vào OU chờ xử lý, sau đó xóa theo quy trình. Có thể khôi phục trong thời hạn Recycle Bin.

## 6. Kiểm tra sau khi lập bảng (trước khi nộp)

- [ ] 12 dòng, 4 phòng, mỗi phòng 3 người
- [ ] Tên phòng khớp OU
- [ ] Nhóm khớp phòng
- [ ] Không có tên trùng SamAccountName hoặc UPN
- [ ] Không có mật khẩu trong file
- [ ] Phúc đã kiểm tra và ký

| Vai trò | Họ tên | Ngày | Ký xác nhận |
|---|---|---|---|
| Người lập | Yến | | |
| Người kiểm tra | Phúc | | |
