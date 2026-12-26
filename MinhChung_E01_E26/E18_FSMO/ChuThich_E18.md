# Chú thích minh chứng E18 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E18_snapshot_G03-PRE-FSMO-2_DC01.png
- **Mã:** E18
- **Nguồn:** G03-DC01, Snapshot Manager, 19/12/2026 8:09:33 PM
- **Thao tác:** Mở Snapshot Manager
- **Giá trị quan sát:** Snapshot G03-PRE-FSMO-2
- **Ý nghĩa:** Điểm hoàn tác trước khi chuyển PDC

## E18_truoc_chuyen_repadmin_netdom.png
- **Mã:** E18
- **Nguồn:** G03-DC01, 19/12/2026 8:08 PM
- **Thao tác:** repadmin /replsummary; netdom query fsmo; Test-Connection G03-DC02
- **Giá trị quan sát:** fails 0/5; năm vai trò ở G03-DC01; DC02 trả lời ping
- **Ý nghĩa:** Điều kiện đủ để chuyển có kế hoạch

## E18_chuyen_PDC_sang_DC02.png
- **Mã:** E18
- **Nguồn:** G03-DC01, 19/12/2026 8:10:23 PM
- **Thao tác:** Start-Transcript E18_FSMO_PDC.txt; Move-ADDirectoryServerOperationMasterRole G03-DC02 PDCEmulator; netdom query fsmo
- **Giá trị quan sát:** Trước: PDC = G03-DC01; sau: PDC = G03-DC02.corp.example.test
- **Ý nghĩa:** PDC Emulator đã chuyển sang DC02 (chuyển có kế hoạch, không seize)

## E18_chuyen_PDC_ve_DC01.png
- **Mã:** E18
- **Nguồn:** G03-DC01, 19/12/2026 8:11–8:12 PM
- **Thao tác:** Move-ADDirectoryServerOperationMasterRole G03-DC01 PDCEmulator; netdom query fsmo; repadmin; Stop-Transcript 8:11:38 PM
- **Giá trị quan sát:** Năm vai trò đều về G03-DC01; fails 0/5; Test-Path transcript True
- **Ý nghĩa:** Hoàn tác thành công, có transcript


## Tệp transcript (*.txt)
- **Mã:** E18
- **Nguồn:** transcript PowerShell thật trên DC01/DC02, ngày 19/12 đến 20/12/2026, chép nguyên văn từ C:\Case\Transcript
- **Ý nghĩa:** Văn bản đối chiếu cho ảnh cùng mã; cũng nằm trong Transcript/Replication_FSMO.txt
