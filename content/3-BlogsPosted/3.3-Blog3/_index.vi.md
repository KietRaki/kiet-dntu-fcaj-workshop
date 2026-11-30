---
title: "Blog 3"
date: 2026-11-30
weight: 3
chapter: false
pre: " <b> 3.3. </b> "
---

# Aurora PostgreSQL + DuckDB nhúng: Truy vấn Data Lake không cần ETL

Chào mọi người, trong các bài blog trước tôi đã chia sẻ về việc xây dựng data pipeline và data warehouse trên AWS. Lần này, trong quá trình tiếp tục tìm hiểu về Data Analytics khi thực tập, tôi tình cờ biết đến một tính năng mới rất thú vị mà AWS công bố vào ngày 30 tháng 9 năm 2026: **Amazon Aurora PostgreSQL giờ đây hỗ trợ truy vấn trực tiếp dữ liệu Apache Iceberg và Parquet được lưu trên S3 thông qua một bộ máy cột DuckDB được nhúng trực tiếp bên trong tiến trình PostgreSQL.**

Điều khiến tôi tò mò là ý tưởng có thể truy vấn dữ liệu lịch sử trong Data Lake trực tiếp từ Aurora bằng SQL thông thường, mà không cần xây dựng và duy trì một pipeline ETL riêng biệt. Nghe có vẻ rất hấp dẫn, vì vậy tôi quyết định tìm hiểu xem thực sự bên dưới diễn ra điều gì - và phải đánh đổi những gì.

Trong bài blog này, tôi sẽ chia sẻ những gì tôi học được qua một loạt thử nghiệm khám phá kiến trúc này.

---

## Bài toán mà tính năng này giải quyết

Trong nhiều hệ thống dữ liệu, cách tiếp cận thông thường trông như thế này:

1. Giữ dữ liệu giao dịch đang hoạt động trong **Aurora PostgreSQL**.
2. Chuyển dữ liệu lịch sử ít truy cập sang **Amazon S3** (ở định dạng Parquet hoặc Apache Iceberg).
3. Xây dựng một **pipeline ETL** (dùng Glue, Flink, Spark hoặc dbt) để đồng bộ dữ liệu lịch sử đã tổng hợp trở lại PostgreSQL mỗi khi ứng dụng cần kết hợp đơn hàng đang hoạt động với các chỉ số tích lũy của khách hàng.

Cách này hoạt động được, nhưng đi kèm với chi phí thực sự: pipeline dễ hỏng, dữ liệu bị lệch theo thời gian, độ trễ đồng bộ, lưu trữ trùng lặp và bảo trì schema liên tục.

Tính năng Aurora + DuckDB mới mang đến một hướng khác. Dữ liệu lịch sử được hiển thị dưới dạng **PostgreSQL Foreign Table** được hỗ trợ bởi extension `aurora_analytics`. Ứng dụng vẫn dùng cùng connection string, cùng Postgres driver và cùng cú pháp SQL - nhưng giờ đây một truy vấn có thể kết hợp dữ liệu giao dịch trực tiếp với dữ liệu lake trên S3, không cần ETL ở giữa.

---

## Tổng quan kiến trúc

{{< img src="images/3-BlogsPosted/blog3/AuroraPostgreeSQLwithDuckDB.png" alt="Truy vấn Data Lake không cần ETL" >}}

Hai mô hình tôi so sánh:

**Mô hình A - ETL truyền thống:**
```text
Application
    ↓
Aurora PostgreSQL (Lưu cả đơn hàng đang hoạt động & bảng lịch sử được sao chép)
    ↑
[ETL Pipeline (AWS Glue / EMR / Lambda / EventBridge)]
    ↑
Amazon S3 Data Lake (Parquet / Iceberg)
```

**Mô hình B - Zero-ETL qua DuckDB nhúng:**
```text
Application
    ↓ (SQL JOIN tiêu chuẩn của PostgreSQL)
Aurora PostgreSQL Cluster
  ├── Native Table (ví dụ: bảng `orders` trong OLTP shared_buffers)
  └── Foreign Table (`aurora_analytics_server`)
        ↓
    Embedded DuckDB Engine (Vectorized execution & Column pruning)
        ↓
    Amazon S3 / S3 Tables / AWS Glue Data Catalog (Parquet & Iceberg)
```

---

## Thử nghiệm 1: Điều gì xảy ra khi loại bỏ pipeline ETL?

Điều đầu tiên tôi thử là thiết lập một foreign table trỏ đến vị trí trên S3 rồi join với bảng giao dịch trực tiếp trong cùng một câu truy vấn.

Ví dụ, trong tình huống bán lẻ, bạn có thể khai báo foreign table như sau:

```sql
CREATE FOREIGN TABLE analytics.ft_purchase_history (
    customer_id BIGINT,
    last_purchase_at TIMESTAMP,
    lifetime_order_count BIGINT
)
SERVER aurora_analytics_server
OPTIONS (
    location 's3://analytics-lakehouse/purchase-history/',
    format 'parquet',
    region 'ap-southeast-1'
);
```

Sau đó truy vấn cả bảng đơn hàng đang hoạt động lẫn dữ liệu lịch sử trong cùng một câu lệnh:

```sql
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    h.last_purchase_at,
    h.lifetime_order_count
FROM orders AS o
LEFT JOIN analytics.ft_purchase_history AS h
    ON h.customer_id = o.customer_id
WHERE o.order_status = 'PROCESSING';
```

Cách này chạy gọn gàng. Không cần lên lịch ETL, không có dữ liệu trùng lặp trong Aurora, và truy vấn thấy ngay các file Parquet mới hoặc snapshot Iceberg ngay khi chúng vừa được đưa lên S3.

Tuy nhiên, tôi nhận ra một điều quan trọng: **công việc tính toán không biến mất - nó chỉ chuyển vào bên trong Aurora instance.** Thay vì một Glue worker làm công việc nặng lúc 2 giờ sáng, bây giờ chính database instance của bạn phải đọc các object trên S3, giải nén buffer và xây dựng hash table theo nhu cầu.

---

## Thử nghiệm 2: DuckDB tối ưu việc đọc dữ liệu như thế nào - và khi nào nó gặp khó?

Tôi tò mò về cách DuckDB xử lý việc đọc dữ liệu thực tế từ S3. Hóa ra cách triển khai dùng ba kỹ thuật chính:

1. **Lược bỏ cột không cần thiết (Column Pruning):** Chỉ những byte range của các cột bạn thực sự chọn mới được kéo về từ S3. Nếu file Parquet có 80 cột nhưng truy vấn chỉ cần 2, phần còn lại được bỏ qua hoàn toàn.
2. **Đẩy điều kiện lọc xuống và bỏ qua Row Group:** DuckDB đọc metadata của file Parquet trước khi tải dữ liệu. Nếu truy vấn lọc theo `date >= '2026-01-01'`, nó bỏ qua các row group mà metadata cho thấy không có dữ liệu khớp.
3. **Bộ nhớ đệm đọc trên đĩa (On-Disk Read Cache):** Các chunk từ S3 được cache trên SSD cục bộ của Aurora instance. Những truy vấn sau đó đọc cùng dữ liệu sẽ truy cập NVMe local thay vì gọi S3.

Chỗ mà điều này bắt đầu gặp vấn đề là khi Data Lake được tổ chức kém. Nếu các hệ thống đầu nguồn tạo ra hàng triệu file nhỏ 100 KB (vấn đề "Small Files Problem" nổi tiếng), hoặc dữ liệu không được partition theo các cột thường dùng để lọc, thì:
<br>&emsp;&#8211; DuckDB phải gửi hàng chục nghìn request `s3:GetObject`.
<br>&emsp;&#8211; Độ trễ nhảy từ mili giây lên hàng chục giây.
<br>&emsp;&#8211; Tối ưu hóa bỏ qua row group không còn hiệu quả.

Một điểm nữa đáng lưu ý: **cache trên đĩa chỉ tồn tại tạm thời.** Nếu Aurora instance khởi động lại, scale up/down hoặc failover, cache SSD cục bộ sẽ bị xóa. Các truy vấn đầu tiên sau bất kỳ sự kiện bảo trì nào đều sẽ phải đọc từ S3 ở trạng thái cold cache.

---

## Thử nghiệm 3: Điều gì xảy ra khi truy vấn phân tích hết RAM?

Đây là một trong những điều khiến tôi bất ngờ nhất. PostgreSQL phân bổ phần lớn RAM của instance (thông thường **65% đến 75%**) cho `shared_buffers` để cache các trang dữ liệu native phục vụ tốc độ giao dịch OLTP.

Các truy vấn foreign table **không dùng `shared_buffers`**. Thay vào đó, Aurora quản lý bộ nhớ cho các tác vụ phân tích DuckDB bằng một tham số riêng: `aurora_analytics.query_mem`.

```text
┌──────────────────────────────────────────────────────────────┐
│                  Aurora Instance Total RAM                   │
├──────────────────────────────────────┬───────────────────────┤
│    shared_buffers (~65% - 75%)       │  Remaining RAM        │
│   (OLTP tables, indexes, bufferpool) │  ├── OS / Backend     │
│                                      │  └── query_mem        │
└──────────────────────────────────────┴───────────────────────┘
```

Vì `shared_buffers` đã chiếm phần lớn RAM, ngân sách bộ nhớ còn lại cho các phép hash-join lớn và tổng hợp trong DuckDB thực ra khá hạn chế.

Khi truy vấn vượt quá `query_mem`, DuckDB bắt đầu ghi dữ liệu trung gian xuống đĩa cục bộ. Điều này tạo ra tranh chấp I/O vì cùng SSD NVMe đó cũng đang được dùng cho read cache và các file tạm của PostgreSQL. Trong trường hợp nghiêm trọng, Aurora sẽ hủy truy vấn hoàn toàn.

Bài học rút ra là phải cân nhắc kỹ giá trị `aurora_analytics.query_mem` và kiểm tra các truy vấn nặng nhất trong môi trường non-production trước khi triển khai kiến trúc này.

---

## Thử nghiệm 4: Dedicated Reader instance có giải quyết được vấn đề tài nguyên không?

Giải pháp tự nhiên khi gặp tranh chấp tài nguyên là chuyển các truy vấn phân tích sang một Aurora Dedicated Reader instance. AWS chính thức khuyến nghị cách này. Trên một dedicated reader bạn có thể:
<br>&emsp;&#8211; Giảm `shared_buffers` và tăng `aurora_analytics.query_mem`.
<br>&emsp;&#8211; Gán promotion tier 15 để instance này không bao giờ trở thành primary khi failover.
<br>&emsp;&#8211; Giữ cho các thao tác ghi OLTP trên primary hoàn toàn tách biệt khỏi các đợt tăng CPU do DuckDB gây ra.

Điều này giúp ích rất nhiều, nhưng tôi phát hiện ra một cái bẫy ẩn: **các truy vấn phân tích chạy lâu trên reader vẫn có thể làm suy giảm hiệu năng primary writer thông qua MVCC bloat của PostgreSQL.**

Cụ thể là: nếu một truy vấn phức tạp trên reader chạy trong 45 phút, nó giữ một transaction snapshot ở trạng thái mở. Nó gửi phản hồi (`hot_standby_feedback`) lên primary. Kết quả là autovacuum của PostgreSQL trên writer không thể xóa các dead tuple bị xóa sau thời điểm snapshot của reader. Theo thời gian, điều này gây ra table bloat trên cơ sở dữ liệu giao dịch chính, index scan chậm đi và dung lượng đĩa tăng lên.

Biện pháp giảm thiểu là phải cưỡng chế `statement_timeout` trên analytics reader và theo dõi thường xuyên metric CloudWatch `oldest_reader_feedback_xid_age`.

---

## Thử nghiệm 5: Các giới hạn cần biết trước khi thiết kế xung quanh tính năng này

Trước khi quyết định dùng kiến trúc này, tôi tìm thấy một số ràng buộc đáng lưu ý:

**Foreign table chỉ cho phép đọc.** `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE` và `COPY FROM` đều thất bại. Nếu bạn cần ghi ngược dữ liệu vào lake, vẫn cần dùng Spark, Athena hoặc các công cụ Iceberg catalog.

**Không phải tất cả kiểu dữ liệu PostgreSQL đều được hỗ trợ.** Các kiểu không ánh xạ được sang primitives của Parquet/Iceberg - bao gồm `JSONB`, `JSON`, `ARRAY`, `SERIAL`, `UUID` (biểu diễn binary tùy chỉnh), `XML`, `INET`/`CIDR`, `RANGE` và các kiểu hình học - đều không được hỗ trợ. Nếu schema vận hành của bạn dùng nhiều cột `JSONB`, bạn cần flatten dữ liệu ở thượng nguồn trước khi đưa vào foreign table.

**Chỉ hỗ trợ một Region.** Một truy vấn đơn lẻ không thể liên kết các S3 bucket ở nhiều AWS region.

**Giới hạn tên cột.** Tên cột lấy từ metadata Parquet không được vượt quá 63 ký tự. Các tên trùng nhau khi không phân biệt chữ hoa/thường (ví dụ `UserId` và `userid`) sẽ gây lỗi khi khởi tạo schema.

---

## Thử nghiệm 6: Hóa đơn AWS thay đổi như thế nào?

AWS nêu rõ bản thân tính năng `aurora_analytics` **không phát sinh thêm phí giấy phép phần mềm**. Tuy nhiên, "không mất phí tính năng" không có nghĩa là "không mất chi phí hạ tầng".

```text
Chi phí mô hình ETL truyền thống:
  - AWS Glue Jobs / EMR Cluster time
  - Lưu trữ Aurora trùng lặp ($0.10/GB-month)
  - Phí truyền dữ liệu giữa các dịch vụ

Chi phí mô hình DuckDB trực tiếp:
  - Aurora ACU (Serverless v2) hoặc Provisioned DB Instance Compute
  - Chi phí S3 API: s3:GetObject ($0.0004 mỗi 1.000 request) & s3:ListBucket
  - Aurora Local Storage cho disk spilling & cache
```

Một điểm cần chú ý với Aurora Serverless v2: nếu nhiều người dùng chạy các truy vấn lake cùng lúc, instance sẽ nhanh chóng scale up ACU (Aurora Capacity Units) để đáp ứng nhu cầu CPU và bộ nhớ. Vì đơn giá ACU theo giờ cao hơn đáng kể so với tính toán theo lô như Spot EMR hay Glue Flex, các truy vấn phân tích khó dự đoán có thể làm hóa đơn Aurora tăng đột biến ngoài mong đợi.

---

## Sơ đồ kiến trúc AWS

{{< img src="images/3-BlogsPosted/blog3/AuroraPostgreeSQLwithDuckDB.png" alt="Kiến trúc Aurora PostgreSQL + DuckDB nhúng" >}}

---

## Tổng kết

Sau khi đi qua tất cả các thử nghiệm này, đây là cách tôi nhìn nhận về khi nào nên dùng và khi nào không nên dùng tính năng này:

| Mô hình kiến trúc | Hoạt động tốt khi | Rủi ro chính |
|---|---|---|
| **Pipeline ETL truyền thống** | Truy vấn thông lượng cao, dưới một giây, cần bảng được materialize sẵn trong Aurora | Chi phí kỹ thuật cao, độ trễ đồng bộ, lưu trữ trùng lặp |
| **Aurora + DuckDB nhúng** | Kết hợp dữ liệu giao dịch đang hoạt động với lịch sử trên S3; báo cáo nội bộ theo nhu cầu | Áp lực bộ nhớ, tràn ra đĩa, cache cục bộ bị xóa khi khởi động lại |
| **OLAP chuyên dụng (Athena / Redshift)** | Phân tích nặng, dashboard BI phức tạp, quét dữ liệu ở quy mô petabyte | Nhiều endpoint, thông tin xác thực riêng biệt, kiến trúc phức tạp hơn |

**Nên dùng DuckDB foreign table khi:** truy vấn kết hợp một số ít dòng đang hoạt động với các tổng hợp lịch sử đã được lọc, và dữ liệu lake đã được partition tốt trên S3.

**Nên giữ OLAP engine chuyên dụng khi:** bạn chạy các phép quét tổng hợp nặng trên hàng trăm triệu dòng, nhiều lần mỗi phút, với các pattern truy vấn khó đoán.

## Kết luận

Đây là một trong những chủ đề thú vị nhất tôi khám phá trong quá trình thực tập. Tích hợp Aurora + DuckDB thực sự hữu ích cho một số pattern truy vấn nhất định, đặc biệt cho các cổng thông tin nội bộ hoặc dashboard vận hành cần kết hợp dữ liệu giao dịch trực tiếp với dữ liệu lake lịch sử.

Dù vậy, nó không phải sự thay thế cho ETL pipeline hoặc OLAP engine chuyên dụng trong mọi tình huống. Bài học quan trọng nhất với tôi là: loại bỏ ETL không loại bỏ công việc tính toán - nó chỉ chuyển công việc đó vào bên trong database instance. Nếu không lên kế hoạch cẩn thận về bộ nhớ, đĩa và các pattern truy vấn, bạn có thể kết thúc với hiệu năng tệ hơn và chi phí cao hơn so với pipeline mà bạn đã thay thế.

Nếu bạn đang tìm hiểu về Data Analytics trên AWS và muốn hiểu các kiến trúc lakehouse hiện đại, tôi khuyến khích bạn thử tính năng này trong môi trường lab. Hãy nhớ kiểm tra các truy vấn nặng nhất, theo dõi `oldest_reader_feedback_xid_age` trên reader instance, và dọn dẹp tài nguyên sau khi hoàn thành để tránh phát sinh chi phí ngoài dự kiến nhé.