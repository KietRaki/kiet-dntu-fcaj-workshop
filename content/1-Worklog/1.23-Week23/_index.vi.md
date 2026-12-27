---
title: "Worklog Tuần 23"
date: 2026-12-07
weight: 23
chapter: false
pre: " <b> 1.23. </b> "
---

### Mục tiêu tuần 23:

* Thực hành phục hồi sau thảm họa với **AWS Elastic Disaster Recovery**.
* Bảo vệ dữ liệu nhạy cảm bằng **Amazon Macie**.

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 07/12/2026 | 07/12/2026 |  |
| 3 | - Thực hành lab **Phục hồi sau thảm họa với AWS Elastic Disaster Recovery**<br>&emsp;+ Triển khai CloudFormation stack tại `us-west-2` từ `drs-workshop-infra.yaml`.<br>&emsp;+ Kết nối cả hai máy chủ nguồn qua SSM Session Manager.<br>&emsp;+ Khởi tạo AWS Elastic Disaster Recovery.<br>&emsp;+ Tạo credentials cho DRS agent.<br>&emsp;+ Cài AWS Replication Agent lên cả hai máy chủ.<br>&emsp;+ Cấu hình launch settings, chạy recovery drill và kiểm tra WordPress trong recovery VPC.<br>&emsp;+ Dọn dẹp tài nguyên. | 08/12/2026 | 08/12/2026 | [Lab 000100](https://000100.awsfcaj.com/vi) |
| 4 | - Thực hành lab **Bảo vệ dữ liệu với Amazon Macie**<br>&emsp;+ Tạo S3 bucket và tải lên tệp dữ liệu mẫu `pii.csv`.<br>&emsp;+ Kích hoạt dịch vụ Amazon Macie.<br>&emsp;+ Tạo custom data identifier với biểu thức chính quy `[a-z]{2}-[0-9]{4}`.<br>&emsp;+ Cấu hình job quét một lần - áp dụng cả managed identifier và custom identifier cho tệp `.csv`.<br>&emsp;+ Theo dõi tiến trình chạy job qua CloudWatch Logs, kiểm tra kết quả và xuất báo cáo JSON.<br>&emsp;+ Dọn dẹp tài nguyên. | 09/12/2026 | 09/12/2026 | [Lab 000090](https://000090.awsfcaj.com/vi) |
| 5 |  | 10/12/2026 | 10/12/2026 |  |
| 6 |  | 11/12/2026 | 11/12/2026 |  |

### Kết quả đạt được tuần 23:

&emsp;◉ Thứ 3:
<br>&emsp;&emsp;○ Mô phỏng thành công môi trường on-premises và đồng bộ liên tục hai máy chủ WordPress/MariaDB sang AWS DRS tại `us-west-2`.
<br>&emsp;&emsp;○ Chạy drill thành công, khởi chạy hai recovery instance giữ nguyên private IP và xác nhận WordPress kết nối database nội bộ trong recovery VPC.

&emsp;◉ Thứ 4:
<br>&emsp;&emsp;○ Phát hiện thành công dữ liệu nhạy cảm trong `macie-fcaj-2026/pii.csv`.
<br>&emsp;&emsp;○ Xuất được file findings JSON chi tiết.