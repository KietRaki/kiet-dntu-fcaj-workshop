---
title: "Worklog Tuần 24"
date: 2026-12-14
weight: 24
chapter: false
pre: " <b> 1.24. </b> "
---

### Mục tiêu tuần 24:

* Thực hành làm sạch dữ liệu thô bằng **AWS Glue DataBrew** và truy vấn kết quả trên **Amazon Athena**.
* Sử dụng **AWS Service Screener** để quét và đánh giá mức độ tuân thủ best practice trên các dịch vụ AWS.
* Triển khai và quản lý ứng dụng web trên **Amazon Lightsail**, bao gồm nâng cấp instance và cấu hình bảo mật.

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 14/12/2026 | 14/12/2026 |  |
| 3 |  | 15/12/2026 | 15/12/2026 |  |
| 4 | - Thực hành lab **Làm sạch dữ liệu xe cũ bằng DataBrew**<br>&emsp;+ Tạo bucket S3 riêng tư với các thư mục `raw/`, `clean/` và `athena-results/`.<br>&emsp;+ Tạo hai IAM role riêng cho DataBrew và Glue Crawler.<br>&emsp;+ Tạo VPC và cấu hình S3 Gateway Endpoint cho route table của private subnet.<br>&emsp;+ Dùng DataBrew để chạy job xuất Parquet sang `clean/`.<br>&emsp;+ Chạy Glue Crawler tạo bảng trong database `car_lab` và truy vấn bằng SQL trên Athena.<br>&emsp;+ Dọn dẹp tài nguyên. | 16/12/2026 | 16/12/2026 | [DataBrew projects](https://docs.aws.amazon.com/databrew/latest/dg/projects.html)<br>[recipe jobs](https://docs.aws.amazon.com/databrew/latest/dg/jobs.recipe.html)<br>[Tạo S3 bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/create-bucket-overview.html)<br>[Tạo VPC](https://docs.aws.amazon.com/vpc/latest/userguide/create-vpc.html)<br>[S3 Gateway Endpoint](https://docs.aws.amazon.com/vpc/latest/privatelink/vpc-endpoints-s3.html)<br>[AWS Glue Crawler](https://docs.aws.amazon.com/glue/latest/dg/tutorial-add-crawler.html)<br>[Athena query results](https://docs.aws.amazon.com/athena/latest/ug/querying.html) |
| 5 | - Thực hành lab **AWS Service Screener**<br>&emsp;+ Mở CloudShell, cài Python 3.13 *(nếu có thì không cần)*, tải `service-screener-v2`, build Cloudscape UI và tạo alias `screener`.<br>&emsp;+ Tạo S3 bucket demo gắn tag `Project=fcj-screener` và quét `s3`, `ec2`.<br>&emsp;+ Tải `output.zip`, giải nén và xem báo cáo HTML (`index.html`).<br>&emsp;+ Quét lại có tích hợp Well-Architected Tool và kiểm tra kết quả.<br>&emsp;+ Dọn dẹp tài nguyên. | 17/12/2026 | 17/12/2026 | [Lab 000101](https://000101.awsfcaj.com/vi) |
| 6 | - Thực hành lab **Đơn giản hóa điện toán với Amazon Lightsail**<br>&emsp;+ Tạo managed MySQL 8.4 database tại Singapore và triển khai WordPress trên Ubuntu 24.04 kèm launch script và static IP.<br>&emsp;+ Cấu hình WordPress qua CloudShell, đồng thời triển khai PrestaShop với static IP và cập nhật domain.<br>&emsp;+ Siết firewall rule SSH thành `Lightsail browser SSH only`, tạo snapshot, nâng cấp lên instance với gói lớn hơn, chuyển static IP và xóa instance cũ.<br>&emsp;+ Tạo cảnh báo CPU utilization.<br>&emsp;+ Dọn dẹp tài nguyên. | 18/12/2026 | 18/12/2026 | [Lab 000045](https://000045.awsfcaj.com/vi) |

### Kết quả đạt được tuần 24:

&emsp;◉ Thứ 4:
<br>&emsp;&emsp;○ Xuất được dữ liệu xe cũ dạng Parquet tại `clean/` với đầy đủ 4.340 dòng.
<br>&emsp;&emsp;○ Truy vấn thành công bảng dữ liệu trong `car_lab` trên Athena theo `fuel` và xác nhận tổng 4.340 dòng.

&emsp;◉ Thứ 5:
<br>&emsp;&emsp;○ Xuất `output.zip` ghi nhận 19 finding trên 2 dịch vụ và mức tuân thủ 89% trên 9 framework.
<br>&emsp;&emsp;○ Phát hiện finding trên S3 kèm gợi ý Quick Win và lệnh CLI.
<br>&emsp;&emsp;○ Cập nhật workload `fcj-screener` và lưu milestone.

&emsp;◉ Thứ 6:
<br>&emsp;&emsp;○ Vận hành thành công blog WordPress kết nối managed MySQL trên static IP riêng tại `ap-southeast-1`.
<br>&emsp;&emsp;○ Bảo mật truy cập SSH qua browser client, di chuyển WordPress sang gói 2 GB RAM không mất dữ liệu và thiết lập alarm CPU ở trạng thái OK.