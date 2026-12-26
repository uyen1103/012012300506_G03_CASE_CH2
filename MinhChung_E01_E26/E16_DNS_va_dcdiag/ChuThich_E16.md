# Chú thích minh chứng E16 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E16_DC01_SRV_va_FSMO.png
- **Mã:** E16
- **Nguồn:** G03-DC01, 19/12/2026 8:01 PM
- **Thao tác:** Resolve-DnsName _ldap._tcp.dc._msdcs.corp.example.test -Type SRV; netdom query fsmo
- **Giá trị quan sát:** Hai SRV: g03-dc01 và g03-dc02 cổng 389 (A 192.168.10.10 và .11); năm vai trò FSMO ở G03-DC01
- **Ý nghĩa:** SRV phân giải đúng hai DC nội bộ

## E16_DC01_dcdiag_test_dns_20-12_1907.png
- **Mã:** E16
- **Nguồn:** G03-DC01, 20/12/2026 7:07:46 PM
- **Thao tác:** dcdiag /test:dns /e > E16_dcdiag_dns.txt; Select-String "failed test|passed test"
- **Giá trị quan sát:** G03-DC01 passed Connectivity; G03-DC02 passed Connectivity; G03-DC02 passed test DNS
- **Ý nghĩa:** Kiểm tra DNS sau revert, không có dòng failed

## E16_DC01_dcdiag_test_dns_ket_qua.png
- **Mã:** E16
- **Nguồn:** G03-DC01, 20/12/2026 7:08 PM
- **Thao tác:** Tiếp tục Select-String kết quả
- **Giá trị quan sát:** G03-DC01 passed test DNS (dòng 55); corp.example.test passed test DNS (dòng 77)
- **Ý nghĩa:** Kết luận: DNS đạt trên cả hai DC và mức enterprise

## E16_DC01_dcdiag_Intersite_PASS.png
- **Mã:** E16
- **Nguồn:** G03-DC01, 19/12/2026 8:07 PM
- **Thao tác:** dcdiag /v, Select-String "Intersite"
- **Giá trị quan sát:** corp.example.test passed test Intersite; ISTG của HCM-Site là G03-DC01
- **Ý nghĩa:** Topology liên site không có bridgehead lỗi

## E16_DC01_dcdiag_repadmin_dich_vu.png
- **Mã:** E16
- **Nguồn:** G03-DC01, 19/12/2026 8:01 PM
- **Thao tác:** dcdiag, repadmin /replsummary, Get-Service
- **Giá trị quan sát:** repadmin fails 0/5 hai chiều; DFSR, DNS, KDC, Netlogon, NTDS Running. Các test DFSREvent, KccEvent, SystemLog của DC02 báo RPC server unavailable khi đọc log từ xa
- **Ý nghĩa:** Không có lỗi chặn nhân bản. Cảnh báo đọc log từ xa được ghi nhận là giới hạn

## E16_DC02_dcdiag_repadmin_dich_vu.png
- **Mã:** E16
- **Nguồn:** G03-DC02, 19/12/2026 8:02 PM
- **Thao tác:** dcdiag, repadmin /replsummary, Get-Service chạy trên DC02
- **Giá trị quan sát:** fails 0/5 hai chiều; dịch vụ Running; cùng kiểu cảnh báo đọc log từ xa
- **Ý nghĩa:** Kết quả nhất quán nhìn từ DC02


## E16_dcdiag_dns.txt, E16_dcdiag_DC02_transcript.txt
- **Mã:** E16
- **Nguồn:** G03-DC01 (C:\Baseline\E16_dcdiag_dns.txt) và G03-DC02 (transcript dcdiag, 19/12/2026 20:02)
- **Thao tác:** dcdiag /test:dns /e và dcdiag trên DC02, tệp văn bản chép nguyên văn
- **Giá trị quan sát:** văn bản gốc; bản DC02 chạy trước lần tắt đột ngột 20:47 (C29) nên có DFSREvent và Intersite failed tại thời điểm đó
- **Ý nghĩa:** Bản văn bản đối chiếu cho các ảnh E16
