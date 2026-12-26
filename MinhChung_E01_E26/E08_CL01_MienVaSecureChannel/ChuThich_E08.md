# Chú thích minh chứng E08 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E08_CL01_nltest_sc_verify_20-12_1903.png
- **Mã:** E08
- **Nguồn:** G03-CL01, 20/12/2026 7:03:05 PM
- **Thao tác:** nltest /sc_verify:corp.example.test
- **Giá trị quan sát:** Trusted DC Connection Status = 0x0 NERR_Success; Trust Verification Status = 0x0
- **Ý nghĩa:** Kênh bảo mật CL01 với DC01 hoạt động

## E08_CL01_Test-ComputerSecureChannel_19-12_2022.png
- **Mã:** E08
- **Nguồn:** G03-CL01, 19/12/2026 khoảng 8:22 PM
- **Thao tác:** Test-ComputerSecureChannel -Verbose, nltest /sc_query, /sc_verify, /dsgetdc
- **Giá trị quan sát:** Lần đầu trả False ("secure channel ... is broken"); các lần sau trả True ("in good condition"). Ghi nhận cả hai kết quả để trung thực
- **Ý nghĩa:** Sau lần revert snapshot, secure channel được kiểm tra lại và đạt True

## E08_CL01_site_HCM-Site_dsgetdc.png
- **Mã:** E08
- **Nguồn:** G03-CL01, 19/12/2026 8:21 PM
- **Thao tác:** Get-TimeZone, nltest /dsgetsite, /dsgetdc
- **Giá trị quan sát:** Site của CL01 = HCM-Site; DC tìm được \\G03-DC02 (192.168.10.11), Our Site Name HCM-Site; múi giờ SE Asia (UTC+7)
- **Ý nghĩa:** CL01 thuộc site đúng và định vị DC trong site

## E08_Get-ADComputer_CL01_OU_Computers.png
- **Mã:** E08
- **Nguồn:** Máy quản trị (tab G03-DC01), 20/12/2026 7:15 PM
- **Thao tác:** Get-ADComputer CL01 -Properties DistinguishedName, Enabled
- **Giá trị quan sát:** CN=CL01,OU=Computers,OU=Case-G03,DC=corp,DC=example,DC=test; Enabled True
- **Ý nghĩa:** CL01 nằm trong OU Computers đúng thiết kế

