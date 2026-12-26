# T01 và T02 – Chốt tham số và kiểm tra máy host (Nhóm G03)

**Người làm T01:** Uyên (kiểm tra chéo: Yến)
**Người làm T02:** Uyên
**Ngày kiểm tra:** 18/12/2026

## T01 – Dữ liệu đầu vào (mục 8 đề)

| Trường thông tin | Giá trị | Cách kiểm tra | Xác nhận |
|---|---|---|---|
| Lớp và số nhóm | Lớp: ………… ; Nhóm 3 (G=3, nn=03) | Theo danh sách lớp | ☐ |
| Thành viên và vai trò | Phúc: DC01, OU, ủy quyền. Uyên: máy host, DC02, nhân bản, FSMO. Yến: CL01, CSV, script, nhóm | Cả nhóm | ☐ |
| Checkpoint đầu vào | Dựng lại từ đầu (không kế thừa LAB). Snapshot đầu tiên: G03-DC01-Promoted | VMware Snapshot Manager | ☐ |
| Trạng thái DC01 và DC02 | DC01: đã lên, Domain Controller. DC02: đã lên, Global Catalog | dcdiag /q, Get-ADDomainController | ☐ |
| Forest và domain functional level | Forest: ………… ; Domain: ………… (điền khi chạy Get-ADForest, Get-ADDomain) | Get-ADForest, Get-ADDomain | ☐ |
| Chủ sở hữu 5 vai trò FSMO | Schema: ………… ; Domain Naming: ………… ; PDC: ………… ; RID: ………… ; Infrastructure: ………… | netdom query fsmo | ☐ |
| Trạng thái Recycle Bin | EnabledScopes: ………… (chưa bật, sẽ bật ở T30) | Get-ADOptionalFeature | ☐ |
| DNS mà CL01 đang dùng | Mục tiêu: 192.168.10.10 và 192.168.10.11. Hiện tại: ………… | Get-DnsClientServerAddress | ☐ |
| Biến thể sự cố theo G mod 5 | 3 mod 5 = 3 (hd.g03 bị thêm vào Domain Admins). Chỉ ghi sau khi giảng viên xác nhận | Giảng viên | ☐ |
| Thời điểm nghiệm thu | 03/01/2027 12:00 | Theo T33 | ☐ |

Lưu ý: các ô còn "…………" phải điền bằng kết quả lệnh thật, không điền theo dự đoán.

## T01 – Phân công và kiểm tra chéo

| Vai trò | Người | Phụ trách | Kiểm tra chéo |
|---|---|---|---|
| Máy host, DC02, nhân bản, FSMO, sự cố | Uyên | T01, T02, T10, T11, T21–T24, T27 | Phúc |
| DC01, OU, ủy quyền, phục hồi, báo cáo 4, 5, 7 | Phúc | T05, T06, T08, T12, T13, T14, T16, T19, T25, T26, T29–T31 | Yến |
| CL01, CSV, script, nhóm, chẩn đoán, nhật ký, báo cáo 1, 2, 9 | Yến | T04, T07, T09, T15, T17, T18, T20, T28, T34, T35, T38, T39 | Uyên |

## T02 – Kiểm tra tài nguyên máy host (ảnh Task Manager, 18/12/2026)

| Mục | Kết quả đọc được | Đánh giá |
|---|---|---|
| CPU | Intel Core i7-1255U, 10 nhân, 12 luồng, ảo hóa Enabled | Đủ cho 3 VM |
| RAM | 16.0 GB DDR4; lúc chụp đang dùng 11.8 GB (75%), còn trống 3.9 GB | **Không đủ chạy đồng thời cả 3 VM** |
| Ổ đĩa | SSD NVMe, dung lượng dùng 8–15% khi chụp | Đủ cho 3 VM (60 + 60 + 64 GB) |
| Mạng | 3 adapter VMware Network Adapter | Cần kiểm tra VMnet5 có trong ncpa.cpl |

### Kết luận và cách xử lý

1. Mỗi VM 4 GB, cộng với hệ điều hành host (ước khoảng 3.5–4 GB), tổng vượt 16 GB nếu chạy cả ba. Vì vậy:
   - Có thể chạy đồng thời DC01 và DC02 (lúc chụp đang chạy đúng hai máy này).
   - CL01 chỉ bật khi tắt bớt một DC, hoặc khi cần đăng nhập miền ở T20.
2. Ghi giới hạn này vào báo cáo (mục 5 đề): lập lịch bật máy và kiểm tra nhân bản sau khi khởi động lại.
3. Trước khi cài VMware Workstation và AnyDesk: đóng ứng dụng không cần thiết, kiểm tra ổ đĩa còn trống tối thiểu 200 GB cho 3 VM và snapshot.
4. Tắt Sleep, cắm sạc, bật Unattended Access trong AnyDesk (theo kế hoạch của nhóm).

Không ghi mật khẩu hoặc ID AnyDesk vào file này.
