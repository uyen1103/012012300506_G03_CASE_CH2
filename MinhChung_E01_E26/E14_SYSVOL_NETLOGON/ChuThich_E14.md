# Chú thích minh chứng E14 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E14_DC01_SYSVOL_NETLOGON_hash_GPT.png
- **Mã:** E14
- **Nguồn:** G03-DC01, 19/12/2026 8:16 PM
- **Thao tác:** Get-SmbShare NETLOGON, SYSVOL; Get-FileHash GPT.INI
- **Giá trị quan sát:** Share SYSVOL \\?\...\SYSVOL\sysvol, SHA256 4CAC1457...
- **Ý nghĩa:** SYSVOL, NETLOGON tồn tại trên DC01

## E14_DC02_SYSVOL_NETLOGON_hash_GPT.png
- **Mã:** E14
- **Nguồn:** G03-DC02, 19/12/2026 khoảng 8:16 PM
- **Thao tác:** Cùng lệnh trên DC02
- **Giá trị quan sát:** SHA256 GPT.INI trùng với DC01 (4CAC1457...)
- **Ý nghĩa:** SYSVOL nhân bản nhất quán giữa hai DC


## Tệp transcript (*.txt)
- **Mã:** E14
- **Nguồn:** transcript PowerShell thật trên DC01/DC02, ngày 19/12 đến 20/12/2026, chép nguyên văn từ C:\Case\Transcript
- **Ý nghĩa:** Văn bản đối chiếu cho ảnh cùng mã; cũng nằm trong Transcript/Replication_FSMO.txt
