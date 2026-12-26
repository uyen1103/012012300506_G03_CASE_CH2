# Chú thích minh chứng E05 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E05_DC01_lenh_xuat_Baseline_1.png
- **Mã:** E05
- **Nguồn:** G03-DC01, 18/12/2026 khoảng 19:58
- **Thao tác:** Chạy các lệnh Get-NetIPConfiguration, Get-DnsClientServerAddress, w32tm, Get-ADDomain, netdom, dcdiag, repadmin ghi vào Baseline_1.txt
- **Giá trị quan sát:** Dãy lệnh ghi file C:\Baseline\Baseline_1.txt, có Get-Date và $env:COMPUTERNAME
- **Ý nghĩa:** Cách thu thập baseline có dấu thời gian và tên máy

## E05_DC01_DNS_thoi_gian_truoc_sua.png
- **Mã:** E05
- **Nguồn:** G03-DC01, 18/12/2026 7:54 PM
- **Thao tác:** Đọc DNS client và w32tm; sau đó Set-DnsClientServerAddress 192.168.10.10,192.168.10.11
- **Giá trị quan sát:** Trước sửa DNS Ethernet0 = {127.0.0.1}; nguồn thời gian Local CMOS Clock, stratum 1
- **Ý nghĩa:** Ghi nhận DNS ban đầu và thay đổi DNS về hai DNS nội bộ (C05). Giá trị sau sửa nằm trong Baseline_1.txt

## E05_CL01_IP_DNS_ping_DC01.png
- **Mã:** E05
- **Nguồn:** G03-CL01, 20/12/2026 7:03:05 PM
- **Thao tác:** Get-DnsClientServerAddress, ping DC01, nltest /sc_verify
- **Giá trị quan sát:** DNS CL01 = {192.168.10.10, 192.168.10.11}; ping 192.168.10.10 trả lời 2/2; Trusted DC \\G03-DC01, NERR_Success
- **Ý nghĩa:** Nhận dạng và DNS của CL01 (một trong ba máy của E05)


## E05_DC02_hostname_IP_DNS.png
- **Mã:** E05
- **Nguồn:** G03-DC02, 21/12/2026 khoảng 20:31 (giờ theo Get-Date ở ảnh E05_DC02_w32tm_Get-Date.png)
- **Thao tác:** hostname; Get-NetIPConfiguration; Get-DnsClientServerAddress -AddressFamily IPv4; w32tm /query /status; Get-Date
- **Giá trị quan sát:** hostname G03-DC02; Ethernet0 IPv4 192.168.10.11, không có gateway; DNSServer ::1, 192.168.10.10, 192.168.10.11, 127.0.0.1
- **Ý nghĩa:** Nhận dạng và IP của DC02, DNS client gồm hai DC nội bộ cùng địa chỉ loopback

## E05_DC02_DNS_ServerAddresses.png
- **Mã:** E05
- **Nguồn:** G03-DC02, cùng phiên 21/12/2026 khoảng 20:31
- **Thao tác:** Get-DnsClientServerAddress -AddressFamily IPv4 (không lọc cột)
- **Giá trị quan sát:** Ethernet0 (InterfaceIndex 5): ServerAddresses {192.168.10.10, 192.168.10.11, 127.0.0.1}; Loopback Pseudo-Interface 1: {}
- **Ý nghĩa:** Xác nhận DNS client của DC02 trên card mạng thật

## E05_DC02_w32tm_Get-Date.png
- **Mã:** E05
- **Nguồn:** G03-DC02, 21/12/2026 20:31:32 (Get-Date)
- **Thao tác:** w32tm /query /status; Get-Date
- **Giá trị quan sát:** Leap Indicator 3 (not synchronized), Stratum 0, Source Local CMOS Clock; Get-Date: Monday, December 21, 2026 8:31:32 PM
- **Ý nghĩa:** Thời gian DC02 ở thời điểm đo; DC02 chưa đồng bộ với nguồn nào, đang dùng đồng hồ CMOS (LAB không có Internet)
