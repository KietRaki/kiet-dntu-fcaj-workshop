---
title: "Worklog Tuần 11"
date: 2026-09-14
weight: 11
chapter: false
pre: " <b> 1.11. </b> "
---

### Mục tiêu tuần 11:

* Thực hành quản lý tài nguyên AWS bằng Tags, Resource Groups và CLI.
* Triển khai công việc được giao cho dự án RakiBookery.

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 14/09/2026 | 14/09/2026 |  |
| 3 |  | 15/09/2026 | 15/09/2026 |  |
| 4 |  | 16/09/2026 | 16/09/2026 |  |
| 5 | - Thực hành lab **Quản lý tài nguyên bằng Tag và Resource Groups**<br>&emsp;+ Tạo EC2 Instance với thẻ.<br>&emsp;+ Quản lý thẻ với tài nguyên AWS.<br>&emsp;+ Lọc tài nguyên theo thẻ.<br>&emsp;+ Sử dụng thẻ với CLI.<br>&emsp;+ Tạo Resource Group.<br>&emsp;+ Dọn dẹp tài nguyên. | 17/09/2026 | 17/09/2026 | [Lab 000027](https://000027.awsfcaj.com/vi/) |
| 6 | - Làm công việc được giao cho dự án tên **RakiBookery**<br>&emsp;+ DB Subnet Group: 2 private subnet ở 2 AZ.<br>&emsp;+ Security Group: TCP 3306.<br>&emsp;+ RDS MySQL: MySQL 8.4.11, Single-AZ, Private.<br>&emsp;+ Storage: gp3, 20 GiB, autoscaling tối đa 50 GiB. | 18/09/2026 | 18/09/2026 | [Creating an Amazon RDS DB instance](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_CreateDBInstance.html)<br>[Working with a DB instance in a VPC](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.WorkingWithRDSInstanceinaVPC.html) |

### Kết quả đạt được tuần 11:

&emsp;◉ Thứ 5:
<br>&emsp;&emsp;○ Hiểu cách quản lý và lọc tài nguyên AWS bằng Tag.
<br>&emsp;&emsp;○ Sử dụng Tag với CLI và tạo Resource Group.

&emsp;◉ Thứ 6:
<br>&emsp;&emsp;○ Tạo và cấu hình RDS MySQL private trong VPC RakiBookery.
<br>&emsp;&emsp;○ Sử dụng DB Subnet Group và Security Group để kiểm soát kết nối.