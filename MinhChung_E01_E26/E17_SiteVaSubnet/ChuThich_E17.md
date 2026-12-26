# Chú thích minh chứng E17 (nhóm G03)

Mỗi ảnh có: mã, nguồn (máy và giờ), thao tác, giá trị quan sát, ý nghĩa.

## E17_site_link_HCM-BRANCH.png
- **Mã:** E17
- **Nguồn:** G03-DC01, 19/12/2026 7:48 PM
- **Thao tác:** Get-ADReplicationSite; Get-ADReplicationSiteLink HCM-BRANCH
- **Giá trị quan sát:** Ba site: Default-First-Site-Name, HCM-Site, Branch-Site; HCM-BRANCH cost 100, 180 phút, gồm Branch-Site và HCM-Site
- **Ý nghĩa:** Site link đúng yêu cầu

## E17_Move_DC_sang_HCM-Site.png
- **Mã:** E17
- **Nguồn:** G03-DC01, 19/12/2026 7:49 PM
- **Thao tác:** Move-ADDirectoryServer G03-DC01, G03-DC02 -Site HCM-Site; Get-ADDomainController; repadmin /replsummary
- **Giá trị quan sát:** Hai DC Site = HCM-Site (192.168.10.10 và .11); fails 0/5
- **Ý nghĩa:** Hai DC ở HCM-Site, nhân bản không lỗi sau khi chuyển site

## E17_site_link_va_subnet_20-12_1915.png
- **Mã:** E17
- **Nguồn:** G03-DC01, 20/12/2026 7:14:58 PM
- **Thao tác:** Get-ADReplicationSiteLink; Get-ADReplicationSubnet
- **Giá trị quan sát:** HCM-BRANCH cost 100, 180 phút; subnet 192.168.10.0/24 → HCM-Site, 192.168.20.0/24 → Branch-Site
- **Ý nghĩa:** Subnet khớp site

