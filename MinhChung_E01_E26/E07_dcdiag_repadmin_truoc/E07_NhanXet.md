# E07 – Nhận xét dcdiag, DNS, repadmin trước thay đổi (G03-DC01, 18/12/2026 19:55–19:57)

Tệp kết quả đầy đủ: E07_Baseline_1_dcdiag_repadmin.txt (cùng nội dung Baseline/Baseline_1.txt).

| Hạng mục | Kết quả | Phân loại | Nhận xét |
|---|---|---|---|
| Connectivity, Advertising, KnowsOfRoleHolders, MachineAccount, NetLogons, Replications, RidManager, Services, Topology | passed trên cả hai DC | Đạt | Không có lỗi chặn |
| DNS (dcdiag, enterprise) | passed | Đạt | Bản ghi hai DC được quảng bá |
| repadmin /replsummary | fails 0/5, largest delta 41s, hai chiều | Đạt | Nhân bản không lỗi |
| FsmoCheck, LocatorCheck, Intersite | passed | Đạt | Cả năm vai trò ở DC01 |
| DFSREvent (DC01) | failed | Cảnh báo | Có cảnh báo/lỗi DFSR trong 24 giờ sau khi SYSVOL được chia sẻ, là sự kiện khởi tạo sau promote; đã đạt SysVolCheck và FrsSysVol |
| SystemLog (DC01) | failed | Cảnh báo | Cảnh báo NTP (time.windows.com không phân giải, không có Internet trong LAB), WinRM SPN, và lỗi DCOM đến G03-DC02 khi dcdiag chạy; không ảnh hưởng nhân bản |
| DFSREvent, KccEvent, SystemLog (DC02) | failed | Cảnh báo | Lỗi 0x6ba RPC server unavailable khi dcdiag đọc event log từ xa của DC02, không phải lỗi dịch vụ AD |

**Kết luận:** không có lỗi chặn triển khai. Ba cảnh báo trên được ghi vào danh sách giới hạn và so sánh lại ở Baseline_2 (E25).
