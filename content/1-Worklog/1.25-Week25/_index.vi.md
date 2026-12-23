---
title: "Worklog Tuần 25"
date: 2026-12-21
weight: 25
chapter: false
pre: " <b> 1.25. </b> "
---

### Mục tiêu tuần 25:

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 | - Thực hành lab **Triển khai container với Amazon Lightsail Containers**<br>&emsp;+ Tạo Lightsail container service `fcaj-container` tại `ap-southeast-1`.<br>&emsp;+ Triển khai `nginx:stable-alpine`.<br>&emsp;+ Dùng CloudShell cài `lightsailctl`.<br>&emsp;+ Build image `fcaj-nginx:v1` kèm `index.html` tùy chỉnh.<br>&emsp;+ Push lên service.<br>&emsp;+ Cập nhật deployment lên version 2 với image vừa push và kiểm tra public domain.<br>&emsp;+ Dọn dẹp tài nguyên. | 21/12/2026 | 21/12/2026 | [Lab 000046](https://000046.awsfcaj.com/vi) |
| 3 |  | 22/12/2026 | 22/12/2026 |  |
| 4 | - Thực hành lab **Hạ tầng dưới dạng mã với AWS CloudFormation**<br>&emsp;+ Cài `cfn-lint` và `taskcat` trên CloudShell.<br>&emsp;+ Sửa lỗi tham chiếu template rồi triển khai stack `asg-cloudformation-stack`.<br>&emsp;+ Tạo IAM role `ssh-key-gen-role` và Lambda `ssh-key-gen` làm custom resource sinh khóa SSH lưu vào SSM Parameter Store.<br>&emsp;+ Triển khai stack `ssh-key-gen-cr` và SSH vào EC2 qua SSH Client.<br>&emsp;+ Dựng IAM role cho StackSets bằng `mapping-stacksets-iam.yaml`.<br>&emsp;+ Triển khai StackSet sang Region Seoul bằng `mapping-stacksets-ec2.yml`.<br>&emsp;+ Kiểm tra Drift Detection trên stack `drift-lab-with-sqs`.<br>&emsp;+ Dọn dẹp tài nguyên. | 23/12/2026 | 23/12/2026 | [Lab 000037](https://000037.awsfcaj.com/vi) |
| 5 |  | 24/12/2026 | 24/12/2026 |  |
| 6 |  | 25/12/2026 | 25/12/2026 |  |

### Kết quả đạt được tuần 25:

&emsp;◉ Thứ 2:
<br>&emsp;&emsp;○ Vận hành thành công container `web` trên public domain HTTPS của Lightsail.
<br>&emsp;&emsp;○ Chuyển đổi từ bản nginx mặc định sang trang tùy chỉnh không gián đoạn.

&emsp;◉ Thứ 4:
<br>&emsp;&emsp;○ Triển khai thành công EC2 qua CloudFormation CLI.
<br>&emsp;&emsp;○ Tự động hóa tạo SSH key pair qua Lambda custom resource và xác nhận kết nối mạng trên instance.
<br>&emsp;&emsp;○ Triển khai đa vùng StackSet thành công và phát hiện chính xác trạng thái `DRIFTED` sau khi sửa hàng đợi SQS.