---
title : "Bảng điều khiển CloudWatch"
date : 2026-11-29
weight : 3
chapter : false
pre : " <b> 5.6.3. </b> "
---

Sau khi hoàn thành phần này, hệ thống sẽ đáp ứng các yêu cầu sau:

&emsp;&#8211; Dashboard hiển thị trong CloudWatch
<br>&emsp;&#8211; Tất cả các chỉ số (Metrics) được cập nhật theo thời gian thực
<br>&emsp;&#8211; Các cảnh báo (Alarms) đã được cấu hình và kiểm thử
<br>&emsp;&#8211; Thông báo alarm qua Email hoạt động bình thường
<br>&emsp;&#8211; Các truy vấn CloudWatch Log Insights đã được chuẩn bị

## Các bước thực hiện

### Bước 1. Tạo CloudWatch Dashboard

1. Đăng nhập **AWS Management Console**.

2. Truy cập dịch vụ **CloudWatch**.

3. Chọn **Dashboards**.

4. Nhấn **Create dashboard**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image066.png" alt="Hình 66." >}}

5. Nhập tên Dashboard (ví dụ: `raki-operational-dashboard`).

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image067.png" alt="Hình 67." >}}

6. Chọn tạo Dashboard mới.

7. Nếu đã chuẩn bị sẵn Dashboard dạng JSON:

&emsp;&#8211;Chọn **Actions** → **View/Edit source**.
<br>&emsp;&#8211;Dán nội dung JSON template.
<br>&emsp;&#8211;Chọn **Save**.
<!-- 
{{< img src="images/5-Workshop/5.5-Raki-Operations/image069.png" alt="Hình 69." >}} -->

---

### Bước 2. Thêm Widget hiển thị Metrics của ECS

1. Truy cập Dashboard, chọn Dashboard `raki-operational-dashboard` vừa mới tạo, chọn **Add widget**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image069.png" alt="Hình 69." >}}

2. Chọn Data type: **Metrics**, Preferred experience: **Metrics Console**

3. Chọn Widget type: **Line**
{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image069.png" alt="Hình 69." >}}

4. Nhấn **Next**, điều hướng đến **ECS → ClusterName, ServiceName**

5. Nhấn chọn các **Metric Name** như sau:

&emsp;&#8211; CPU Utilization
<br>&emsp;&#8211; Memory Utilization

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image070.png" alt="Hình 70." >}}

6. Đặt tên Widget phù hợp, nhấn **Create widget**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image076.png" alt="Hình 76." >}}

---

### Bước 3. Thêm Widget Metrics của Application Load Balancer (ALB)

1. Truy cập Dashboard, chọn Dashboard `raki-operational-dashboard` vừa mới tạo, chọn **Add widget**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image071.png" alt="Hình 71." >}}

2. Chọn Data type: **Metrics**, Preferred experience: **Metrics Console**

3. Chọn **Add widget**.

4. Chọn **CloudWatch Metrics**, nhấn **Next**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image072.png" alt="Hình 72." >}}

5. Chọn **Per AppELB, per AZ, per TG Metrics**, thêm các Metrics sau dựa vào cấu hình Targer Group ở giai đoạn trước:

&emsp;&#8211; Healthy Host Count
<br>&emsp;&#8211; UnHealthy Host Count
<br>&emsp;&#8211; Target Response Time
<br>&emsp;&#8211; Request Count
<br>&emsp;&#8211; HTTPCode_Target_5XX_Count

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image072.png" alt="Hình 72." >}}

6. Đặt tên Widget phù hợp, nhấn **Create widget**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image074.png" alt="Hình 74." >}}

---

### Bước 4. Thêm Widget Metrics của Amazon S3

1. Truy cập Dashboard, chọn Dashboard `raki-operational-dashboard` vừa mới tạo, chọn **Add widget**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image071.png" alt="CloudWatch Dashboard trước khi thêm widget S3" >}}

2. Chọn Data type: **Metrics**, Preferred experience: **Metrics Console**

3. Chọn **Add widget**.

4. Chọn **CloudWatch Metrics**, nhấn **Next**

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/Screenshot%202026-11-25%20162340.png" alt="Chọn biểu đồ đường trong cửa sổ Add widget" >}}

5. Trong cửa sổ **Browse**, chọn namespace **S3**, sau đó chọn Bucket cần theo dõi.

4. Chọn các Storage Metrics của Bucket `raki-frontend-dev` và `raki-logs`:

&emsp;&#8211; **BucketSizeBytes**
<br>&emsp;&#8211; **NumberOfObjects**

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image073.png" alt="Chọn BucketSizeBytes và NumberOfObjects cho các bucket S3" >}}

5. Đặt tên Widget phù hợp, nhấn **Create widget**.

{{< img src="images/5-Workshop/5.6-Operations/5.6.3-CloudWatch-Dashboard/image075.png" alt="Biểu đồ CloudWatch hiển thị số lượng đối tượng trên S3" >}}

---

<!-- ### Bước 5. Thêm Widget CloudWatch Log Insights

1. Truy cập Dashboard, chọn Dashboard `raki-operational-dashboard` vừa mới tạo, chọn **Add widget**.

![Hình 69.](/images/5-Workshop/5.5-Raki-Operations/image069.png)

2. Chọn **Log query**. Chọn Log Group của **ECS**, **Application**, **ALB**

![Hình 74.](/images/5-Workshop/5.5-Raki-Operations/image074.png)

4. Nhập câu lệnh sau vào **CloudWatch Log Insights** để truy vấn các bản ghi log chứa lỗi (`ERROR`, `Exception` hoặc mã trạng thái `500`) trong 7 ngày gần nhất.

```sql
SOURCE "arn:aws:logs:ap-southeast-1:497172038341:log-group:/ecs/raki-backend" START=-604800s END=0s
| SOURCE "arn:aws:logs:ap-southeast-1:497172038341:log-group:/ecs/raki-task-be"
| fields @timestamp, @message
| filter @message like /ERROR|Exception|500/
| sort @timestamp desc
| limit 20
```

![Hình 75.](/images/5-Workshop/5.5-Raki-Operations/image075.png)

5. Kiểm tra kết quả trả về, lưu Widget vào Dashboard bằng cách nhấn **create**, sau đó nhấn **Save** tại màn hình `Dashboardsraki-operational-dashboard` để lưu toàn bộ danh sách Widget.

![Hình 76.](/images/5-Workshop/5.5-Raki-Operations/image076.png)

---

### Bước 6. Thêm Widget Metrics của Amazon RDS

Lặp lại tương tự như các bước ở trên, cách làm như sau:

1. Chọn **Add widget**.
2. Chọn Metrics của **Amazon RDS**.
3. Chọn Database Instance.
4. Thêm các Metrics:
   - CPU Utilization
   - Database Connections
   - Read Latency
   - Write Latency
   - Free Storage Space
5. Lưu Widget.

---

### Bước 7. Tạo CloudWatch Alarms

CloudWatch Alarms giúp giám sát các chỉ số (Metrics) của hệ thống và tự động phát hiện khi tài nguyên hoạt động vượt quá ngưỡng cho phép. Trong phần này, sẽ tạo cảnh báo theo dõi mức sử dụng CPU của ECS Service.

1. Truy cập **CloudWatch** → **Alarms**.

2. Chọn **Create alarm** để tạo cảnh báo mới.

![alt text](image-3.png)

3. Tại bước **Specify metric and conditions**, nhấn **Select metric** để lựa chọn Metric cần theo dõi.

![alt text](image-4.png)

4. Trong danh sách Metric, chọn:

   - **ECS**
   - **ClusterName, ServiceName**

![alt text](image-5.png)

5. Chọn Metric **CPUUtilization** của ECS Service, sau đó nhấn **Select metric**.

![alt text](image-6.png)

6. Cấu hình điều kiện kích hoạt Alarm:

   - **Statistic:** Average
   - **Period:** 5 minutes
   - **Threshold type:** Static
   - **Whenever CPUUtilization is:** Greater than
   - **Threshold value:** 80

CloudWatch sẽ chuyển Alarm sang trạng thái **ALARM** khi mức sử dụng CPU trung bình vượt quá **80%** trong khoảng thời gian đánh giá.

![alt text](image-7.png)

![alt text](image-8.png)

7. Tại bước **Configure actions**, lựa chọn hành động khi Alarm được kích hoạt. Có thể chọn gửi thông báo thông qua **SNS Topic** hoặc bỏ qua nếu chỉ cần theo dõi trạng thái.

![Hình 57.](/images/5-Workshop/5.5-Raki-Operations/image057.png)

8. Đặt tên cho Alarm, ví dụ:

   - **Alarm name:** `ECS-Backend-High-CPU-Alarm`

Có thể bổ sung mô tả để dễ dàng quản lý về sau.

![Hình 55.](/images/5-Workshop/5.5-Raki-Operations/image055.png)

9. Kiểm tra lại toàn bộ cấu hình và nhấn **Create alarm** để hoàn tất.

![Hình 64.](/images/5-Workshop/5.5-Raki-Operations/image064.png)

10. Sau khi tạo thành công, Alarm sẽ xuất hiện trong danh sách **CloudWatch Alarms** với trạng thái ban đầu là **OK**. Khi giá trị CPU vượt ngưỡng đã thiết lập, trạng thái sẽ tự động chuyển sang **ALARM**.

![Hình 65.](/images/5-Workshop/5.5-Raki-Operations/image065.png)

> **Lưu ý:** Tương tự, có thể tạo thêm các CloudWatch Alarm khác để giám sát hệ thống như:
>
> - **HTTPCode_Target_5XX_Count** > 10 lỗi/phút.
> - **MemoryUtilization** > 80%.
> - **TargetResponseTime** vượt ngưỡng mong muốn.
> - **HealthyHostCount** giảm xuống dưới số lượng tối thiểu.

### Bước 8. Tạo SNS Topic để gửi thông báo và đăng ký Email nhận thông báo

1. Truy cập dịch vụ **Amazon SNS**, chọn **Topics**, nhấn **Create topic**.

2. Chọn loại **Standard**.

3. Đặt tên Topic (ví dụ: `raki-Alerts-Topic`).

4. Hoàn tất việc tạo Topic.

![alt text](image-2.png)

![Hình 47.](/images/5-Workshop/5.5-Raki-Operations/image047.png)

![alt text](image-1.png)

5. Mở Topic vừa tạo, chọn **Create subscription**.

![Hình 48.](/images/5-Workshop/5.5-Raki-Operations/image048.png)

6. Protocol: chọn **Email**

7. Nhập địa chỉ Email của nhóm vận hành hoặc địa chỉ Email cá nhân.

8. Gửi Subscription, mở Email và nhấn **Confirm Subscription** để kích hoạt.

![Hình 49.](/images/5-Workshop/5.5-Raki-Operations/image049.png)

--- -->