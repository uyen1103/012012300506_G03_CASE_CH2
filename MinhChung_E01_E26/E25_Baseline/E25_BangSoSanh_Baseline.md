# E25 – Bảng so sánh Baseline_1 và Baseline_2 và giải thích khác biệt

Baseline_1: G03-DC01, 18/12/2026 19:55:21. Baseline_2: G03-DC01, 19/12/2026 23:46:50 (kiểm kê bổ sung 23:57:48).

| Hạng mục | Baseline_1 | Baseline_2 | Giải thích |
|---|---|---|---|
| Site của DC01, DC02 | Default-First-Site-Name | HCM-Site | Chủ đích: tạo HCM-Site, Branch-Site và chuyển hai DC (C23, C24) |
| Danh sách site | {Default-First-Site-Name} | {Default-First-Site-Name, HCM-Site, Branch-Site} | Chủ đích. Default-First-Site-Name còn tồn tại nhưng không có DC |
| Subnet | Chưa ghi | 192.168.10.0/24 → HCM-Site; 192.168.20.0/24 → Branch-Site | Chủ đích (C23) |
| Site link | Chỉ DEFAULTIPSITELINK | Thêm HCM-BRANCH (cost 100, 180 phút) | Chủ đích (E17) |
| Recycle Bin EnabledScopes | Trống (xem E23, 23:23:54) | Có Partitions và NTDS Settings của DC01, DC02 | Chủ đích: bật lúc 23:24:35 (C31), không thể tắt |
| DNS client trên DC01 | ::1, 192.168.10.10, 192.168.10.11 | 192.168.10.10, 192.168.10.11 | Chỉnh DNS về hai máy nội bộ (C05) |
| repadmin /replsummary | fails 0/5, largest delta 41s | fails 0/5, largest delta 01m25s | Không lỗi. Độ trễ lớn nhất khác nhau do thời điểm đo |
| FSMO | Cả năm vai trò ở DC01 | Cả năm vai trò ở DC01 | Không đổi. PDC chuyển thử sang DC02 rồi hoàn tác (E18) |
| Forest/domain level | Windows2016 | Windows2016 | Không đổi |
| Nguồn thời gian DC01 | Local CMOS Clock | Local CMOS Clock | Không đổi (LAB không có Internet), ghi trong giới hạn |
| dcdiag DFSREvent DC01 | failed (cảnh báo DFSR sau promote) | failed | Chưa hết. Cần ghi là cảnh báo còn lại, không chặn nhân bản |
| dcdiag SystemLog DC01 | failed (NTP, WinRM SPN, DCOM) | failed (sự kiện 0x80001778 tắt không đúng cách 8:47:51 PM, 0x422 đọc gpt.ini 23:03, NTP) | Khác biệt mới: hai DC bị tắt đột ngột lúc 20:47:51 ngày 19/12 (C29) và DNS chưa đăng ký lại trong 23:00–23:19 (C30) |
| dcdiag DFSREvent, KccEvent, SystemLog DC02 | failed RPC 0x6ba | failed RPC 0x6ba | Giống nhau: đọc event log từ xa DC02 không được |
| dcdiag Replications, Services, FsmoCheck, Intersite, DNS | passed | passed | Không đổi |

**Kết luận:** hai khác biệt về site và Recycle Bin là chủ đích và có nhật ký. Khác biệt không chủ đích duy nhất là sự cố tắt máy đột ngột lúc 20:47 (C29), nguyên nhân chưa xác định, không làm mất đối tượng sau khi bật Recycle Bin. Các test failed còn lại giống Baseline_1, thuộc cảnh báo đọc event log, không phải lỗi nhân bản.
