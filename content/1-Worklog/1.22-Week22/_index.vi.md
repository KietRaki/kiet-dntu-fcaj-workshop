---
title: "Worklog Tuần 22"
date: 2026-11-30
weight: 22
chapter: false
pre: " <b> 1.22. </b> "
---

### Mục tiêu tuần 22:

* Thực hành lab để làm quen.
* Thêm tính năng bản đồ cho chức năng cập nhật địa chỉ trong dự án RakiBookery.

### Các công việc đã làm trong tuần này:
| Thứ | Công việc | Ngày bắt đầu | Ngày hoàn thành | Nguồn tài liệu |
|:---:|---|:---:|:---:|---|
| 2 |  | 30/11/2026 | 30/11/2026 |  |
| 3 | - Thực hành lab **Kiến trúc Hướng sự kiện với Amazon EventBridge**<br>&emsp;+ Tạo Custom Event Bus và cấu hình Subscriber để lọc sự kiện.<br>&emsp;+ Kết nối EventBridge với Amazon SNS để gửi thông báo qua email.<br>&emsp;+ Tạo AWS Lambda bằng Python và cấu hình Subscriber để chuyển sự kiện đến Lambda.<br>&emsp;+ Gửi sự kiện JSON thử nghiệm, kiểm tra email, CloudWatch Monitoring và CloudWatch Logs.<br>&emsp;+ Dọn dẹp tài nguyên. | 01/12/2026 | 01/12/2026 | [EventBridge Custom Event Bus là gì?](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-custom-bus-what-is.html)<br>[Đăng ký nhận sự kiện trên Custom Event Bus](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-custom-bus-subscribers.html)<br>[Gửi log hàm Lambda đến CloudWatch Logs](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-cloudwatchlogs.html) |
| 4 |  | 02/12/2026 | 02/12/2026 |  |
| 5 | - Thực hiện công việc được giao cho dự án RakiBookery<br>&emsp;+ Thêm chức năng bản đồ cho việc cập nhật địa chỉ trong trang /my-account và /checkout.<br>&emsp;+ Điều chỉnh trình tự trả kết quả địa chỉ sau khi lưu. | 03/12/2026 | 03/12/2026 | [Leaflet Quick Start Guide](https://leafletjs.com/examples/quick-start/)<br>[Nominatim Reverse Geocoding API](https://nominatim.org/release-docs/latest/api/Overview/) |
| 6 |  | 04/12/2026 | 04/12/2026 |  |

### Kết quả đạt được tuần 22:

&emsp;◉ Thứ 3:
<br>&emsp;&emsp;○ Hiểu cách EventBridge tiếp nhận, lọc và định tuyến sự kiện.
<br>&emsp;&emsp;○ Nắm được cách tích hợp EventBridge với SNS và Lambda.
<br>&emsp;&emsp;○ Biết cách theo dõi hoạt động và kiểm tra log bằng CloudWatch.

&emsp;◉ Thứ 5:
<br>&emsp;&emsp;○ Có thể chọn một địa điểm bất kỳ trên bản đồ thì sẽ cập nhật vào ô địa chỉ.
<br>&emsp;&emsp;○ Ô điền `số nhà, tổ` phải tự điền.