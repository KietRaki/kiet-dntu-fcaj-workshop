---
title: "Worklog Tuần 26"
date: 2026-12-28
weight: 26
chapter: false
pre: " <b> 1.26. </b> "
---

### Mục tiêu tuần 26:

* Xây dựng kiến trúc hướng sự kiện với **Amazon SNS và SQS**, bao gồm Fan-Out, lọc tin nhắn và Dead Letter Queue.
* Vận hành **Amazon RDS for PostgreSQL** bao gồm nâng cấp engine, benchmark hiệu năng, backup, khôi phục PITR và Multi-AZ failover.

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 28/12/2026 | 28/12/2026 |  |
| 3 | - Thực hành lab **Xây dựng kiến trúc Hướng sự kiện với Amazon SNS và SQS**<br>&emsp;+ Triển khai stack CloudFormation khởi tạo S3 bucket, Lambda `order-publisher`, SNS topic `CoffeeOrders`, các hàng đợi SQS và IAM role.<br>&emsp;+ Tải file `index.html` lên S3 Static Website Hosting và kết nối `OrderApiUrl` trên giao diện web.<br>&emsp;+ Đăng ký và xác nhận Email subscription trên `CoffeeOrders`, đặt đơn tiêu chuẩn để kiểm chứng luồng Fan-Out sang email và `BaristaQueue`.<br>&emsp;+ Kiểm tra bộ lọc số học của `VIPExpressQueue` qua đơn hàng VIP và kịch bản loại trừ.<br>&emsp;+ Tạo hàng đợi `ColdBrewExpressQueue`, gắn chính sách lọc AND rồi chạy 3 kịch bản kiểm thử.<br>&emsp;+ Dọn dẹp tài nguyên. | 29/12/2026 | 29/12/2026 | [Lab 000077](https://000077.awsfcaj.com/vi) |
| 4 |  | 30/12/2026 | 30/12/2026 |  |
| 5 | - Thực hành lab **Vận hành Amazon RDS for PostgreSQL**<br>&emsp;+ Khởi tạo hạ tầng mạng VPC, EC2 và RDS PostgreSQL 17.9.<br>&emsp;+ Nâng cấp phụ RDS instance từ `17.9` thành `17.11` và nâng cấp chính thành `18.6`.<br>&emsp;+ Benchmark bằng `pgbench`, theo dõi Database Insights, scale up lên `xlarge` để so sánh hiệu năng rồi thu nhỏ lại `micro`.<br>&emsp;+ Chỉnh backup, chụp manual snapshot và khôi phục `rdspg-lab-db-restored`.<br>&emsp;+ Giả lập `DROP TABLE important_data` và khôi phục PITR.<br>&emsp;+ Thiết lập AWS Backup.<br>&emsp;+ Thực hành khả năng mở rộng và HA.<br>&emsp;+ Tạo và xóa Multi-AZ DB cluster read replica.<br>&emsp;+ Tạo parameter group tùy chỉnh, bật Multi-AZ, kiểm thử failover và chuyển lại Single-AZ.<br>&emsp;+ Dọn dẹp tài nguyên. | 31/12/2026 | 31/12/2026 | [Lab 000115](https://000115.awsfcaj.com/vi) |

### Kết quả đạt được tuần 26:

&emsp;◉ Thứ 3:
<br>&emsp;&emsp;○ Kết nối web đặt hàng trên S3 với Lambda `order-publisher`.
<br>&emsp;&emsp;○ Xác minh luồng Fan-Out từ SNS topic `CoffeeOrders` sang email xác nhận và `BaristaQueue` có cấu hình `BaristaDLQ`.

&emsp;◉ Thứ 5:
<br>&emsp;&emsp;○ Hoàn tất nâng cấp engine lên PostgreSQL 18.6, kiểm chứng cải thiện hiệu năng từ ~337 tps lên ~2.780 tps khi scale up và xác minh khôi phục đủ 1.000 dòng của `important_data` qua PITR.
<br>&emsp;&emsp;○ Vận hành thành công các kịch bản giám sát, backup tập trung, replication, custom parameter group và Multi-AZ failover.