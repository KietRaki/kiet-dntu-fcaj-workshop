---
title : "Theo dõi và cảnh báo chi phí"
date : 2026-11-29
weight : 4
chapter : false
pre : " <b> 5.6.4. </b> "
---

## Thiết lập AWS Budget và Ngân sách hàng tháng

Mở **AWS Billing and Cost Management Console** → chọn **Budgets** và chọn **Create budget**, sau đó chọn loại **Cost budget** và thiết lập các thông số sau:

**Budget name:** Nhập tên `My-200$-budget`.

**Period:** Chọn **Monthly** để theo dõi ngân sách theo chu kỳ từng tháng.

**Budget renewal type:** Chọn **Recurring budget** (ngân sách tự động làm mới vào ngày đầu tiên của mỗi tháng).

**Start month:** Chọn tháng bắt đầu áp dụng (ví dụ: `Jul 2026`).

**Budgeting method:** Chọn **Fixed** để theo dõi dựa trên một số tiền cố định hàng tháng.

**Enter your budgeted amount ($):** Nhập `200.00` (đặt hạn mức ngân sách $200.00/tháng).

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image045.jpg" alt="image045.jpg" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image046.png" alt="Chọn loại Cost budget" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image047.png" alt="Đặt ngân sách định kỳ hằng tháng" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image048.png" alt="image048.jpg" >}}

## Cấu hình Phạm vi Ngân sách (Budget Scope) và Thẻ Tag

**Budget scope:** Chọn **All AWS services (Recommended)** để lọc chi phí theo dõi toàn bộ tài khoản AWS.

<!-- **Filters:** Chọn lọc theo **Tag: Project included (1)** với giá trị `RakiBookery`.

**Advanced options:** Giữ **Aggregate costs by** là **Unblended costs**. -->

<!-- **Tags (optional):** Khai báo các thẻ quản lý tài nguyên cho Budget:

- **Key:** `Project` | **Value - optional:** `RakiBookery`
- **Key:** `ManagedBy` | **Value - optional:** `CloudFormation` -->

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image049.png" alt="image049.jpg" >}}

## Thiết lập Cảnh báo (Alerts) và Kiểm tra Trang Chi tiết Ngân sách

Mở **Budgets** → chọn `raki-monthly-budget` để xem thông tin chi tiết và kiểm tra trạng thái **Budget health** cũng như cấu hình các ngưỡng cảnh báo (**Alerts**):

**Budget health:** Trạng thái hiển thị **Healthy** khi chi phí hiện tại (**Current vs. budgeted**) chưa vượt quá hạn mức $40.00.

**Cấu hình 3 ngưỡng cảnh báo (Alerts):**

&emsp;&#8211; **Actual cost > 12.5%:** Kích hoạt cảnh báo khi chi phí thực tế vượt quá **12.5%** ($25.00) so với ngân sách $200.00.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image050.png" alt="image050.jpg" >}}

&emsp;&#8211; **Actual cost > 25%:** Kích hoạt cảnh báo khi chi phí thực tế vượt quá **25%** ($50.00) so với ngân sách $200.00.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image051.png" alt="image051.jpg" >}}

&emsp;&#8211; **Actual cost > 50%:** Kích hoạt cảnh báo khi chi phí thực tế vượt quá **50%** ($100.00) so với ngân sách $200.00.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image052.png" alt="image052.jpg" >}}

&emsp;&#8211; **Actual cost > 75%:** Kích hoạt cảnh báo khi chi phí thực tế vượt quá **75%** ($150.00) so với ngân sách $200.00.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image053.png" alt="image053.jpg" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image054.png" alt="image054.jpg" >}}