---
title: "Worklog Tuần 17"
date: 2026-10-26
weight: 17
chapter: false
pre: " <b> 1.17. </b> "
---

### Mục tiêu tuần 17:

* Hoàn thiện triển khai dự án RakiBookery trên AWS, kết nối ứng dụng PHP với Amazon RDS MySQL thông qua ECS Fargate.
* Thực hành Docker, ECR, Secrets Manager và CloudWatch để triển khai, quản lý và kiểm tra hoạt động của website.

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 26/10/2026 | 26/10/2026 |  |
| 3 |  | 27/10/2026 | 27/10/2026 |  |
| 4 | - Kiểm tra tài nguyên AWS trước khi thực hiện kết nối PHP web với RDS<br>&emsp;+ Kiểm tra ECS Task Definition: Tạo revision mới cho RakiBookery-task.<br>&emsp;+ Cập nhật ECS Service: Tạo revision mới hơn.<br>&emsp;+ Kiểm tra trạng thái ECS: Xác nhận task đã chạy.<br>&emsp;+ Kiểm tra Target Group: Xác nhận trạng thái Healthy.<br>&emsp;+ Kiểm tra website: Truy cập website thông qua DNS name của ALB. | 28/10/2026 | 28/10/2026 | [Updating an Amazon ECS task definition using the console](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/update-task-definition-console-v2.html)<br>[Updating an Amazon ECS service using the console](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/update-service-console-v2.html)<br>[Health checks for Application Load Balancer target groups](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html) |
| 5 |  | 29/10/2026 | 29/10/2026 |  |
| 6 | - Triển khai quá trình kết nối PHP Web với RDS cho dự án RakiBookery<br>&emsp;+ Chỉnh sửa lỗi CSS trong trang web bằng đường link CloudFront.<br>&emsp;+ Sử dụng Docker và Amazon ECR để chuẩn bị công cụ import dữ liệu SQL.<br>&emsp;+ Tạo ECS Task để import dữ liệu vào database thông qua AWS Secrets Manager.<br>&emsp;+ Sử dụng CloudWatch Logs để kiểm tra dữ liệu sau khi import.<br>&emsp;+ Cập nhật Docker image, cấu hình PHP kết nối RDS và triển khai lên ECS Fargate.<br>&emsp;+ Kiểm tra website qua CloudFront và thử các chức năng tìm kiếm, lọc và sắp xếp sản phẩm. | 30/10/2026 | 30/10/2026 | [Pushing a Docker image to an Amazon ECR private repository](https://docs.aws.amazon.com/AmazonECR/latest/userguide/docker-push-ecr-image.html)<br>[Pass Secrets Manager secrets through Amazon ECS environment variables](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)<br>[Restrict access to Application Load Balancers](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/restrict-access-to-load-balancer.html) |
| 7 | - Tham gia trực tiếp sự kiện **FCAJ - Community Day 31/10**. | 31/10/2026 | 31/10/2026 | [Community Day 31/10](https://youtu.be/qRSxBAPYttM) |

### Kết quả đạt được tuần 17:

&emsp;◉ Thứ 4:
<br>&emsp;&emsp;○ Website RakiBookery đã hiển thị qua ALB, ECS task hoạt động và Target Group đạt trạng thái Healthy.
<br>&emsp;&emsp;○ Đây là bước chuẩn bị để tiếp tục kiểm tra kết nối giữa ứng dụng PHP và cơ sở dữ liệu RDS.

&emsp;◉ Thứ 6:
<br>&emsp;&emsp;○ Kết nối thành công PHP Web với Amazon RDS MySQL.
<br>&emsp;&emsp;○ Hiển thị được 20 sản phẩm từ database lên website.
<br>&emsp;&emsp;○ Các chức năng tìm kiếm, lọc theo thể loại, khoảng giá và sắp xếp sản phẩm hoạt động bình thường.