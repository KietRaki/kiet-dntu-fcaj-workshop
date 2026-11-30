---
title : "Thông báo qua SNS"
date : 2026-11-29
weight : 1
chapter : false
pre : " <b> 5.5.1. </b> "
---

## Mục tiêu

Nhóm em dùng Amazon SNS để gửi thông báo nội bộ từ RakiBookery, chẳng hạn khi có đơn hàng mới hoặc khi ứng dụng cần báo lỗi. Nhóm kiểm tra đường gửi đến email trước, rồi mới gắn Lambda để xử lý thông báo theo sự kiện. Toàn bộ phần này dùng Region Singapore (`ap-southeast-1`).

## Chuẩn bị topic, bên gửi và bên nhận

Dùng một hộp thư thử mà nhóm có thể xác nhận đăng ký. Topic là nơi nhận bản tin chung. Publisher gửi bản tin vào topic. Địa chỉ email và hàm Lambda đăng ký để nhận bản tin. Với cách này, nhóm có thể bổ sung bên nhận mà không cần sửa publisher.

## Triển khai

### Bước 1. Tạo topic `raki-noti-sns`

Trong **Amazon SNS → Topics → Create topic**, chọn loại **Standard** và đặt tên `raki-noti-sns`. Nhóm chọn Standard vì cần gửi trực tiếp tới email và hỗ trợ đăng ký Lambda. Sau khi tạo, lấy **Topic ARN** từ màn hình chi tiết để dùng lại khi tạo subscription hoặc cấu hình hàm gửi. [AWS về SNS email subscription](https://docs.aws.amazon.com/sns/latest/dg/sns-email-notifications.html).

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/01-topic-create.png" alt="Chọn Standard và đặt tên topic raki-noti-sns" >}}

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/02-topic-list.png" alt="Topic raki-noti-sns xuất hiện trong danh sách SNS" >}}

### Bước 2. Đăng ký email nhóm

Trong topic vừa tạo, chọn **Create subscription**, đặt **Protocol** là `Email` và nhập địa chỉ nhận ở **Endpoint**. Nhóm mở thư xác nhận từ AWS Notifications, chọn **Confirm subscription**, rồi quay lại Console để kiểm tra trạng thái `Confirmed`. Sau bước này, địa chỉ đã sẵn sàng nhận thông báo từ topic.

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/03-email-subscribe.png" alt="Tạo subscription với giao thức Email" >}}

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/04-email-confirmation-message.png" alt="Thư xác nhận subscription do AWS Notifications gửi cho topic raki-noti-sns" >}}

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/05-email-confirmed.png" alt="Subscription email ở trạng thái Confirmed" >}}

### Bước 3. Kết nối Lambda với topic

Nhóm tạo đăng ký nhận thông báo (subscription) với giao thức **AWS Lambda** và chọn hàm `raki-sns-handler` làm đích. Khi có bản tin mới, SNS gọi Lambda theo cơ chế bất đồng bộ, tức là không chờ hàm chạy xong. Hàm xử lý đọc tiêu đề và nội dung bản tin rồi ghi vào CloudWatch Logs. Cấu hình thực tế của hàm nhận được trình bày ở [mục 5.5.2]({{< relref "/5-Workshop/5.5-Serverless/5.5.2-Lambda-Functions/" >}}).

Ở chiều gửi, tài liệu của nhóm có mẫu Lambda publisher đọc ARN qua biến `SNS_TOPIC_ARN`, gọi `sns.publish()` và ghi `MessageId`. Với publisher, quyền cần thiết là `sns:Publish` trên ARN của `raki-noti-sns`. Giữ luồng gửi riêng với handler nhận để một thông báo không bị publish ngược lại chính topic đã kích hoạt hàm. [AWS về Lambda nhận sự kiện SNS](https://docs.aws.amazon.com/lambda/latest/dg/with-sns.html).

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/06-lambda-subscribe.png" alt="Chọn AWS Lambda và endpoint raki-sns-handler" >}}

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/07-lambda-confirmed.png" alt="Subscription Lambda ở trạng thái Confirmed" >}}

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/11-topic-confirmed-subscriptions.png" alt="Topic SNS có hai subscription Email và Lambda ở trạng thái Confirmed" >}}

## Kiểm thử và kết quả

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/08-publish-console.png" alt="Nút Publish message trên trang topic raki-noti-sns" >}}

1. **Gửi nội dung riêng theo giao thức.** Trong topic, chọn **Publish message**, dùng chế độ payload theo giao thức và điền nội dung cho `email`. Hộp thư trong ảnh đã nhận được nội dung mẫu dành cho email.

2. **Gửi cùng nội dung đến các subscription.** Ở chế độ payload giống nhau, nhóm em gửi thông báo giả lập đơn hàng `#1001`. Ảnh hộp thư ghi nhận nội dung đã đến người nhận.

3. **Kiểm tra luồng Lambda publisher.** Với một đơn hàng thử, đối chiếu thời điểm gọi hàm, `MessageId` trả về hoặc ghi trong CloudWatch Logs và thư nhận được. Đây là kết quả mong đợi của lượt thử publisher. Hai ảnh email dưới đây ghi lại lượt gửi trực tiếp qua SNS Console.

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/09-email-protocol-test.png" alt="Email nhận được nội dung mẫu dành riêng cho giao thức Email" >}}

{{< img src="images/5-Workshop/5.5-Serverless/5.5.1-SNS-Notification/10-email-order-test.png" alt="Email nhận được thông báo thử nghiệm cho đơn hàng #1001" >}}

## Kết luận

Nhóm em đã xác nhận topic Standard chuyển được thông báo thử đến email và đã gắn subscription cho Lambda. Kết quả này xác nhận đường **SNS → email**. Để xác nhận luồng **ứng dụng → publisher → SNS → email**, nhóm cần đối chiếu log của hàm gửi với email có cùng mã đơn hàng thử nghiệm. 