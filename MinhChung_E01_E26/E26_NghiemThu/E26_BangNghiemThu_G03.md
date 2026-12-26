# E26 – Bảng nghiệm thu (nhóm 3, G03)

Đánh dấu theo bằng chứng đã có trong hồ sơ. "Chưa đạt" nghĩa là chưa đủ bằng chứng, không phải chắc chắn sai.

| Mã | Yêu cầu | Phương pháp kiểm tra | Đạt | Bằng chứng (mã E) |
|---|---|---|---|---|
| A01 | DC01, DC02, CL01 đúng tên, IPv4, DNS nội bộ | Baseline, cấu hình mạng | Đạt | E05, E06, Baseline_1, Baseline_2 (kiểm kê IP, DNS client) |
| A02 | Forest và domain corp.example.test hoạt động | Get-ADForest, Get-ADDomain | Đạt | E06, Baseline_2 |
| A03 | Hai DC quảng bá dịch vụ, DNS và GC | Get-ADDomainController, dcdiag | Đạt | E14, E16 (dcdiag /test:dns), Baseline_2 |
| A04 | Nhân bản không còn lỗi chặn và marker hội tụ | repadmin, đọc marker từ DC02 | Đạt | E15 (GUID c24c14f9… đọc được trên DC02, xóa đã nhân bản), Baseline_2 (0/5) |
| A05 | Bản ghi SRV phân giải đúng DC nội bộ | Resolve-DnsName | Đạt | E14, E16 |
| A06 | HCM-Site, Branch-Site và hai subnet đúng | AD Sites and Services, PowerShell | Đạt | E17, Baseline_2, ảnh Get-ADReplicationSiteLink (HCM-BRANCH, cost 100, 180 phút, gồm HCM-Site và Branch-Site), ảnh Get-ADReplicationSubnet (192.168.10.0/24 → HCM-Site, 192.168.20.0/24 → Branch-Site) |
| A07 | FSMO trở về chủ sở hữu theo thiết kế sau thử nghiệm | netdom query fsmo | Đạt | E18, Baseline_2 (5 vai trò ở G03-DC01) |
| A08 | OU Case-G03 và các OU con đúng thiết kế | ADAC, Get-ADOrganizationalUnit | Đạt | E09 |
| A09 | 12 người dùng, nhóm, Helpdesk, service account đúng | CSV, log, lệnh kiểm tra | Đạt | E03, E10, E11, E12 |
| A10 | CL01 thuộc OU đúng, secure channel True, đăng nhập miền | PowerShell, phiên người dùng | Đạt | E08 (secure channel True), E13 (đăng nhập case.user.g03, Domain Users trong token), ảnh Get-ADComputer CL01 (CN=CL01,OU=Computers,OU=Case-G03) |
| A11 | Helpdesk đạt phép thử dương và không vượt phép thử âm | Hai phiên kiểm thử hd.g03 | Đạt | E19 (sự kiện 4738 lúc 18:51:43 ngày 20/12, Subject hd.g03; pwdLastSet về 0 rồi đổi mật khẩu thành công 19:06), E20 (Insufficient access rights) |
| A12 | Nhóm đặc quyền không có thành viên sai | Kiểm kê nhóm | Đạt | E12, Baseline_2, C33–C36 (case.user.g03 vào Domain Admins do nhầm, đã gỡ, kiểm tra hai DC) |
| A13 | INC-G03-01 có nguyên nhân gốc và hồi quy đạt | Biên bản sự cố | Đạt | BienBanSuCo_INC-G03-01.docx, E21, E22, E20 (hồi quy). Người tạo lỗi: Uyên; người chẩn đoán: Yến; người khắc phục: Phúc |
| A14 | case.user.g03 được khôi phục và đối chiếu thuộc tính | Recycle Bin, PowerShell | Đạt | E23 (ObjectGUID e4e72d07…), E24 (DN, Enabled, UPN giữ nguyên, nhóm Domain Users) |
| A15 | Baseline trước sau, hồ sơ E01–E26, checkpoint cuối đầy đủ | Kiểm tra chéo hồ sơ | **Chưa đạt** | Còn thiếu: chữ ký kiểm tra chéo E26 và transcript gốc của Identity/Recovery (hiện chỉ có bản kiểm tra lại 21/12, đã ghi rõ trong tệp), checkpoint G03-CH2-CASE-PASS chưa tạo |

## Việc còn lại để A15 đạt
1. Transcript/Replication_FSMO.txt đã là bản thật. Identity_Deployment.txt và Recovery.txt là bản kiểm tra lại 21/12; nếu còn bản gốc trên VM (C:\Case\Transcript) thì thay vào.
2. Minh chứng E05 (DC02), E09, E10, E16, E20 (OU Privileged) đã có.
3. Ba thành viên ký bảng kiểm tra chéo bên dưới.
4. Tạo checkpoint G03-CH2-CASE-PASS sau khi các mục trên xong.

## Kết quả đối chiếu hồ sơ (soạn sẵn bằng đối chiếu tài liệu, chưa thay cho chữ ký của người kiểm tra chéo)
- Đồng hồ trên 61 ảnh minh chứng đã đối chiếu với chú thích trong ChuThich_Exx.md: khớp. Ảnh thuộc dòng thời gian trước lần revert 19/12 đã loại khỏi hồ sơ.
- Mã C01 đến C43 trong nhật ký đã đối chiếu với báo cáo (mục 5.1, 5.3, 7.3, 8, Phụ lục A) và biên bản INC-G03-01: khớp.
- Giờ sự cố trong biên bản (23:29:33 tạo, 23:30:31 phát hiện, 23:33:24 khắc phục) khớp nhật ký C33, C34 và sự kiện 4728, 4729.
- Điểm cần người kiểm tra chéo xác nhận bằng mắt trên máy thật: C14 (giờ ủy quyền), C15 (ai đặt lại mật khẩu hd.g03), C17 (đổi hostname DC01), C35 và C36 (ai chạy lệnh thêm nhầm).

## Xác nhận kiểm tra chéo và chữ ký (dán ảnh chụp bảng đã ký vào cùng thư mục E26_NghiemThu)

| Người kiểm tra | Kiểm tra phần của | Họ tên | Ngày | Ký |
|---|---|---|---|---|
| Phúc | Uyên (host, DC02, nhân bản, FSMO, sự cố) | Châu Hoàng Phúc | | |
| Uyên | Yến (CL01, CSV, script, nhóm, chẩn đoán, nhật ký) | Nguyễn Thảo Uyên | | |
| Yến | Phúc (DC01, OU, ủy quyền, phục hồi) | Đoàn Lê Hồng Yến | | |

Checkpoint cuối G03-CH2-CASE-PASS: chỉ tạo sau khi A01 đến A15 đạt. Ghi tên và thời điểm tạo: ………………
