---
title: "Worklog Tuần 15"
date: 2026-10-12
weight: 15
chapter: false
pre: " <b> 1.15. </b> "
---

### Mục tiêu tuần 15:

* Triển khai website RakiBookery trên AWS Elastic Beanstalk.
* Thực hành lab Hosting website tĩnh với Amazon S3 và CloudFront.

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 12/10/2026 | 12/10/2026 |  |
| 3 | - Tìm cách triển khai website RakiBookery lên AWS Elastic Beanstalk<br>&emsp;+ Tạo file zip gồm các tệp và thư mục cần thiết để tải lên Elastic Beanstalk.<br>&emsp;+ Tạo environment **rakibookery-web-env** với nền tảng Docker và cấu hình triển khai.<br>&emsp;+ Thiết lập Security Group, cho phép truy cập website qua HTTP.<br>&emsp;+ Truy cập website qua URL Elastic Beanstalk. | 13/10/2026 | 13/10/2026 | [Create an Elastic Beanstalk application source bundle](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/applications-sourcebundle.html)<br>[Creating an Elastic Beanstalk environment](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/using-features.environments.html)<br>[Deploying with Docker containers to Elastic Beanstalk](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/create_deploy_docker.html)<br>[Your Elastic Beanstalk environment's Domain name](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/customdomains.html) |
| 4 | - Làm nội dung báo cáo các task của dự án<br>&emsp;+ Tạo các S3 bucket.<br>&emsp;+ Host trang web Rakibookery trên AWS Elastic Beanstalk. | 14/10/2026 | 14/10/2026 | [Getting started with Amazon S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/GetStartedWithS3.html)<br>[Your Elastic Beanstalk environment's Domain name](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/customdomains.html) |
| 5 | - Thực hành lab **Hosting website tĩnh với Amazon S3** và **CloudFront**<br>&emsp;+ Tạo S3 Bucket, tải mã nguồn và tài nguyên website lên S3.<br>&emsp;+ Cấu hình Static website hosting, quyền truy cập công khai và kiểm tra website.<br>&emsp;+ Cấu hình CloudFront với https và Origin Access Control - OAC để bảo vệ S3 khỏi truy cập trực tiếp.<br>&emsp;+ Thực hành quản lý phiên bản object, di chuyển object và sao chép dữ liệu sang region khác. | 15/10/2026 | 15/10/2026 | [Lab 000057](https://000057.awsfcaj.com/vi) |
| 6 |  | 16/10/2026 | 16/10/2026 |  |

### Kết quả đạt được tuần 15:

&emsp;◉ Thứ 3:
<br>&emsp;&emsp;○ Website RakiBookery đã được triển khai thành công trên AWS Elastic Beanstalk.
<br>&emsp;&emsp;○ Giao diện trang chủ, banner, thanh tìm kiếm và thanh điều hướng đã hiển thị trên trình duyệt.

&emsp;◉ Thứ 4:
<br>&emsp;&emsp;○ Đã hoàn thành một phần nội dung của báo cáo dự án.

&emsp;◉ Thứ 5:
<br>&emsp;&emsp;○ Nắm được quy trình hosting website tĩnh trên S3.
<br>&emsp;&emsp;○ Phân phối nội dung qua CloudFront bằng https, bảo vệ nguồn dữ liệu bằng OAC và thực hiện các thao tác quản lý, sao chép Object.