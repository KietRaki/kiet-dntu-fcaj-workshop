---
title: "Worklog Tuần 23"
date: 2026-12-07
weight: 23
chapter: false
pre: " <b> 1.23. </b> "
---

### Mục tiêu tuần 23:

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 07/12/2026 | 07/12/2026 |  |
| 3 | - Thực hành lab **Phục hồi sau thảm họa với AWS Elastic Disaster Recovery**<br>&emsp;+ Triển khai CloudFormation stack tại `us-west-2` từ `drs-workshop-infra.yaml`.<br>&emsp;+ Kết nối cả hai máy chủ nguồn qua SSM Session Manager.<br>&emsp;+ Khởi tạo AWS Elastic Disaster Recovery.<br>&emsp;+ Tạo credentials cho DRS agent.<br>&emsp;+ Cài AWS Replication Agent lên cả hai máy chủ.<br>&emsp;+ Cấu hình launch settings, chạy recovery drill và kiểm tra WordPress trong recovery VPC.<br>&emsp;+ Dọn dẹp tài nguyên. | 08/12/2026 | 08/12/2026 | [Lab 000100](https://000100.awsfcaj.com/vi) |
| 4 |  | 09/12/2026 | 09/12/2026 |  |
| 5 |  | 10/12/2026 | 10/12/2026 |  |
| 6 |  | 11/12/2026 | 11/12/2026 |  |

### Kết quả đạt được tuần 23:

&emsp;◉ Thứ 3:
<br>&emsp;&emsp;○ Mô phỏng thành công môi trường on-premises và đồng bộ liên tục hai máy chủ WordPress/MariaDB sang AWS DRS tại `us-west-2`.
<br>&emsp;&emsp;○ Chạy drill thành công, khởi chạy hai recovery instance giữ nguyên private IP và xác nhận WordPress kết nối database nội bộ trong recovery VPC.