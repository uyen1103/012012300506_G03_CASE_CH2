# E01 – Thông tin nhóm, vai trò và tham số G

**Lớp:** 012012300506

**Học phần:** Quản trị mạng (TS. Lê Quốc Tuấn)
**Bài:** Case Study Chương 2 – Thiết kế và vận hành hệ thống danh tính Active Directory
**Nhóm:** 3 | **G = 3** | **nn = 03**
**Người phụ trách T01:** Uyên | **Người kiểm tra:** Yến

## 1. Tham số nhóm

| Mục | Giá trị |
|---|---|
| Miền | corp.example.test |
| NetBIOS | EXAMPLE |
| Base DN | DC=corp,DC=example,DC=test |
| Mạng LAB | LAB-AD-G03, VMnet5 Host-only, 192.168.10.0/24, tắt DHCP |
| Subnet Branch (thiết kế) | 192.168.20.0/24 |
| DC01 | Windows Server 2022 Desktop Experience, 192.168.10.10/24 |
| DC02 | Windows Server 2022 Server Core, 192.168.10.11/24 |
| CL01 | Windows 11 Pro, 192.168.10.21/24 |
| DNS của ba máy | 192.168.10.10 và 192.168.10.11 |
| OU gốc | OU=Case-G03 |
| Nhóm người dùng | GG_G03_Operations_Users, GG_G03_Sales_Users, GG_G03_Finance_Users, GG_G03_IT_Users |
| Nhóm Helpdesk | GG_G03_Helpdesk_L1 |
| Tài khoản | hd.g03 (Helpdesk), svc_app_g03 (dịch vụ), case.user.g03 (kiểm thử) |
| Mã thay đổi / sự cố | CHG-G03-01 / INC-G03-01 |
| Checkpoint cuối | G03-CH2-CASE-PASS |
| Biến thể sự cố | G mod 5 = 3 (hd.g03 bị thêm vào Domain Admins). Lỗi do nhóm tự mô phỏng, xem biên bản INC-G03-01 |

## 2. Vai trò thành viên

| Thành viên | Phụ trách chính |
|---|---|
| Uyên | Máy host, DC02, nhân bản, FSMO, sự cố; T01; kiểm tra E14–E18 |
| Phúc | DC01, OU, ủy quyền, phục hồi, báo cáo mục 4, 5, 7; T05 |
| Yến | CL01, CSV và script, nhóm, chẩn đoán, nhật ký, báo cáo mục 1, 2, 9 |

Kiểm tra chéo theo T32: Phúc kiểm phần Uyên, Uyên kiểm phần Yến, Yến kiểm phần Phúc.

## 3. Dữ liệu đầu vào (mục 8 của đề), điền từ kết quả lệnh thật

| Trường thông tin | Giá trị | Nguồn kiểm tra |
|---|---|---|
| Lớp và số nhóm | Lớp 012012300506; Nhóm 3 (G = 3, nn = 03) | Danh sách lớp |
| Thành viên và vai trò | Xem mục 2 | Cả nhóm |
| Checkpoint đầu vào | Dựng lại từ đầu, không kế thừa LAB. Snapshot đầu tiên G03-DC01-Promoted | VMware Snapshot Manager (E04) |
| Trạng thái DC01 và DC02 | DC01: Domain Controller đầu tiên, Desktop, GC. DC02: Domain Controller bổ sung, Core, GC | Baseline_1.txt (Get-ADDomainController) |
| Forest và domain functional level | Forest: Windows2016Forest; Domain: Windows2016Domain | Baseline_1.txt (Get-ADForest, Get-ADDomain), 18/12/2026 19:55 |
| Chủ sở hữu 5 vai trò FSMO | Cả năm vai trò: G03-DC01.corp.example.test | Baseline_1.txt (netdom query fsmo) |
| Trạng thái Recycle Bin | EnabledScopes {} lúc 19/12/2026 23:23:54; bật lúc 23:24:35 | E23 |
| DNS mà CL01 đang dùng | 192.168.10.10 và 192.168.10.11 (đo 20/12/2026 19:03) | E05 |
| Biến thể sự cố theo G mod 5 | 3 mod 5 = 3: hd.g03 bị thêm vào Domain Admins | INC-G03-01 |
| Thời điểm nghiệm thu | 03/01/2027 12:00 | Đề bài |

## 4. Lưu ý

Nhóm đã revert hai DC về snapshot G03-PRE-SITE một lần (CHG-G03-02, duyệt nội bộ, không có bản ký) nên các bước sau 22:23 ngày 18/12/2026 được làm lại. Chi tiết ở nhật ký thay đổi (C20 đến C28) và báo cáo mục 5.3.
