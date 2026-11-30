---
title : "Dọn dẹp tài nguyên"
date : 2026-11-29
weight : 7
chapter : false
pre : " <b> 5.7. </b> "
---

## Mục tiêu

Sau khi hoàn thành dự án RakiBookery, cần xóa toàn bộ tài nguyên AWS chỉ phục vụ dự án để tránh phát sinh chi phí, đồng thời bảo toàn dữ liệu quan trọng và không ảnh hưởng tài nguyên của dự án khác.

&emsp;&#8211; **Tài khoản:** `987989461846` — region chính: `ap-southeast-1` (Singapore); CloudFront và CloudWatch Dashboard nằm ở `us-east-1`.
<br>&emsp;&#8211; **Script thực hiện:** `rakibookery-cleanup.sh` — dùng AWS CLI và CloudFormation. **Mặc định chạy thử (dry-run), không xóa gì** cho đến khi truyền `--confirm`.

**Download:** {{< download "scripts/rakibookery-cleanup.sh" "rakibookery-cleanup.sh" >}}
<!-- **Download:** [rakibookery-cleanup.sh](https://raw.githubusercontent.com/kietraki/kiet-dntu-fcaj-workshop/main/static/scripts/rakibookery-cleanup.sh) -->

---

## 1. Kết quả kiểm kê (audit ngày 30/11/2026)

| Nhóm | Tài nguyên | Phân loại |
|---|---|---|
| CloudFormation | 4 stack: `rakibookery-prod-edge`, `rakibookery-compute`, `rakibookery-data-prep`, `rakibookery-cdn-monitoring` | A |
| Compute | ECS cluster/service `rakibookery-prod-*`, ALB `rakibookery-prod-edge-alb`, Target Group, ECR `rakibookery/php-app` | A |
| Mạng | VPC `vpc-08044b94fc7838a77` (RakiBookery-vpc-01), subnet, route table, IGW, security group, 3 VPC endpoint, NAT Gateway `nat-0124e1eac14458ad6`, 3 Elastic IP | A _(NAT và EIP tốn phí nhất)_ |
| Cơ sở dữ liệu | RDS MySQL `rakibookery-db-instance` (db.t4g.micro), 11 snapshot tự động, secret `rakibookery/prod/rds/credentials` | B |
| S3 | `rakibookery-prod-static-…`, `rakibookery-prod-media-…` (bật versioning), `rakibookery-prod-logs-…`, `rakibookery-bedrock-…` | B |
| CDN | CloudFront `E37AXMCR8I32ZB`, `EL1LL96GOXSJG`, OAI, Dashboard | A |
| Serverless | Lambda `rakibookery-assistant`, `rakibookery-prod-image-process`, `rakibookery-prod-notify`, `rakibookery-prod-admin-notify`, `raki-update-db`; API Gateway `raki-chatbot-api`; SNS `rakibookery-prod-notifications` | A |
| Log / Alarm | Log group của Lambda và `/ecs/rakibookery-prod`, 4 alarm autoscaling | A |
| IAM | Role mang tên `rakibookery-*`, `RakiBookery-AI-Handler-*`, `raki-update-db-role-*`, `github-rakibookery-deploy` | C |
| Chưa chắc chắn | Secret `raki-bookery/bedrock-api-key`, role/log group Bedrock Knowledge Base, `ecsTaskExecutionRole`, `rds-monitoring-role`, `VPC-FlowLogs-CloudWatch-Role`, bucket `cf-templates-*` và `elasticbeanstalk-*`, IAM user | C – không đụng tới |

Không tìm thấy DynamoDB, Kinesis, Glue, Redshift trong `ap-southeast-1`; không có tài nguyên gắn tag RakiBookery ở us-west-2, ap-southeast-2, ap-northeast-1, eu-west-1.

> **Lưu ý:** vài phút sau lần audit đầu, kiểm tra lại cho thấy 4 stack CloudFormation, RDS instance, toàn bộ snapshot RDS, ECS cluster và NAT Gateway **đã không còn tồn tại**. Việc này không do script gây ra. Cần xác nhận ai hoặc quy trình nào đã xóa, và kiểm tra có bản sao lưu RDS thủ công nào không. Trước khi chạy script, hãy audit lại (bước 1 bên dưới).
>
> Các mục dưới đây vẫn còn tại thời điểm kiểm tra lại: 2 CloudFront distribution, 4 S3 bucket, Lambda, API Gateway, IAM role, VPC.

---

## 2. Phân loại tài nguyên

| Nhãn | Ý nghĩa |
|---|---|
| **A – Xóa an toàn** | Tài nguyên chỉ thuộc RakiBookery: stack, ECS, ALB, CloudFront, Lambda, log… |
| **B – Cần sao lưu trước** | RDS, S3 chứa dữ liệu, snapshot. |
| **C – Cần xác nhận** | IAM, mạng dùng chung, tài nguyên chưa rõ chủ sở hữu. Script **không bao giờ** xóa IAM, Bedrock, snapshot thủ công hay bucket dùng chung. |

---

## 3. Thứ tự xóa của script

1. **Sao lưu** — tạo snapshot RDS cuối cùng (nếu RDS còn); sao chép từng S3 bucket sang bucket sao lưu và so sánh dung lượng, lệch thì dừng.
2. **Stack** — xóa `rakibookery-cdn-monitoring`, rồi `rakibookery-prod-edge`, rồi `rakibookery-compute`.
3. **RDS** — xóa instance (kèm snapshot cuối, giữ lại automated backup mặc định). Không tự tắt deletion protection.
4. **S3** — làm rỗng bucket (kể cả mọi version và delete marker), rồi xóa stack `rakibookery-data-prep` (stack cuối vì các stack khác dùng export của nó).
5. **`--include-extras`** _(tùy chọn)_ — xóa Lambda, API Gateway, log group nằm ngoài stack.
6. **`--include-network`** _(tùy chọn)_ — xóa NAT Gateway, giải phóng EIP, xóa VPC chỉ khi không còn network interface nào.
7. **Kiểm tra cuối (chỉ đọc)** — stack còn sót, RDS, NAT, EIP chưa gắn, EBS volume trống, CloudFront, S3.

---

## 4. Hướng dẫn thực hiện

**Bước 1 – Audit lại hiện trạng**

Chạy lại kiểm kê, xác nhận còn snapshot RDS thủ công hoặc bản export nào không, và quyết định có cần phục hồi dữ liệu DB trước khi xóa tiếp.

**Bước 2 – Quyết định các mục loại C**

&emsp;&#8211; Tài nguyên Bedrock có thuộc dự án không?
<br>&emsp;&#8211; Role IAM nào được phép xóa?
<br>&emsp;&#8211; Giữ hay xóa automated backup RDS?

**Bước 3 – Chạy thử (dry-run)**

```bash
chmod +x rakibookery-cleanup.sh
./rakibookery-cleanup.sh \
  --backup-bucket rakibookery-archive-987989461846 \
  --include-extras \
  --include-network
```

Đọc kỹ các dòng `DRY-RUN:` và so sánh với danh sách ở mục 1.

**Bước 4 – Thực thi thật**

Script yêu cầu gõ `DELETE-RAKIBOOKERY` để xác nhận:

```bash
./rakibookery-cleanup.sh \
  --backup-bucket rakibookery-archive-987989461846 \
  --include-extras \
  --include-network \
  --confirm
```

Thêm `--delete-automated-backups` chỉ khi chắc chắn không cần các bản sao lưu tự động của RDS.

**Bước 5 – Xử lý thủ công phần còn lại**

Xóa thủ công các role IAM thuộc dự án đã được xác nhận, secret Bedrock, và bucket sao lưu (khi không còn cần thiết để tránh phí lưu trữ liên tục).

**Bước 6 – Xác minh**

Kiểm tra phần "Verification" ở cuối output script, sau đó vào **Billing → Cost Explorer** vài ngày sau để chắc chắn không còn chi phí phát sinh từ NAT Gateway, Elastic IP, EBS, CloudFront hay S3.

---

## 5. Chi phí và rủi ro cần lưu ý

&emsp;&#8211; Các khoản tính phí liên tục lớn nhất trước đây: NAT Gateway, Elastic IP, ALB, ECS, RDS.
<br>&emsp;&#8211; Bucket sao lưu mới tạo sẽ tính phí lưu trữ S3 cho đến khi bạn xóa.
<br>&emsp;&#8211; Xóa S3 bucket có versioning sẽ xóa vĩnh viễn mọi version — chỉ thực hiện sau khi sao lưu được xác minh.

---

## 6. Báo cáo cuối _(điền sau khi dọn dẹp)_

| Hạng mục | Kết quả |
|---|---|
| Tổng tài nguyên đã xác định | _(điền)_ |
| Đã xóa thành công | _(điền)_ |
| Đã sao lưu / giữ lại | _(điền)_ |
| Không xóa được và lý do | _(điền)_ |
| Cần xử lý thủ công | _(điền)_ |
| Chi phí hàng tháng giảm ước tính | _(điền)_ |
| Trạng thái AWS cuối cùng | _(điền)_ |