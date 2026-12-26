# Chú thích minh chứng E15 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E15_DC01_tao_marker_Marker-G03_7h09.png
- **Mã:** E15
- **Nguồn:** G03-DC01, 20/12/2026 7:09:08 PM
- **Thao tác:** Start-Transcript E15_Marker_Tao.txt; New-ADOrganizationalUnit Marker-G03; repadmin /syncall
- **Giá trị quan sát:** Marker-G03, ObjectGUID c24c14f9-c909-4a34-9d0d-8250295f9b0f; SyncAll terminated with no errors
- **Ý nghĩa:** Marker tạo trên DC01 và nhân bản

## E15_DC02_doc_marker_7h09.png
- **Mã:** E15
- **Nguồn:** G03-DC02, 20/12/2026 7:09:47 PM
- **Thao tác:** Get-ADOrganizationalUnit "OU=Marker-G03,..." -Server G03-DC02
- **Giá trị quan sát:** Name Marker-G03; ObjectGUID c24c14f9-c909-4a34-9d0d-8250295f9b0f (trùng DC01)
- **Ý nghĩa:** Marker đọc được từ DC02, nhân bản DC01 → DC02 thành công

## E15_DC01_xoa_marker_7h10.png
- **Mã:** E15
- **Nguồn:** G03-DC01, 20/12/2026 7:10:22 PM
- **Thao tác:** Start-Transcript E15_Marker_Xoa.txt; bỏ chống xóa; Remove-ADOrganizationalUnit; repadmin /syncall
- **Giá trị quan sát:** SyncAll terminated with no errors
- **Ý nghĩa:** Xóa marker và nhân bản

## E15_DC02_marker_da_bi_xoa_7h11.png
- **Mã:** E15
- **Nguồn:** G03-DC02, 20/12/2026 7:11:10 PM
- **Thao tác:** Get-ADOrganizationalUnit Marker-G03 -Server G03-DC02
- **Giá trị quan sát:** Directory object not found
- **Ý nghĩa:** Việc xóa đã nhân bản sang DC02


## Tệp transcript (*.txt)
- **Mã:** E15
- **Nguồn:** transcript PowerShell thật trên DC01/DC02, ngày 19/12 đến 20/12/2026, chép nguyên văn từ C:\Case\Transcript
- **Ý nghĩa:** Văn bản đối chiếu cho ảnh cùng mã; cũng nằm trong Transcript/Replication_FSMO.txt
