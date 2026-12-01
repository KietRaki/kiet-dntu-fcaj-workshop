---
title: "Các bài blog đã đăng"
date: 2026-07-01
weight: 3
chapter: false
pre: " <b> 3. </b> "
---

## [Blog 1 - Serverless Pipeline: Import dữ liệu từ S3 đến DynamoDB](3.1-Blog1/)
Blog này giới thiệu về việc import dữ liệu từ S3 đến DynamoDB, tự động hóa bằng Lambda. Lab này giúp bạn hiểu được S3 đóng vai trò nơi nhận dữ liệu, Lambda xử lý dữ liệu theo sự kiện và DynamoDB là nơi lưu dữ liệu đã xử lý. Bạn đã có một pipeline serverless mà không cần EC2, Glue hoặc Glue Crawler.

[Proof link of Blog 1](https://www.facebook.com/photo/?fbid=1764425301469612)

## [Blog 2 - Xây dựng một Kho dữ liệu Phi máy chủ với Amazon Redshift](3.2-Blog2/)
Blog này giới thiệu về việc xây dựng một hệ thống kho dữ liệu phi máy chủ trên AWS bằng Amazon Redshift Serverless. Lab bao gồm các bước lưu trữ dữ liệu trên S3, cấu hình IAM Role, nạp và phân tích dữ liệu bằng Query Editor v2, quản lý metadata với AWS Glue, theo dõi hiệu suất qua CloudWatch và thực hành Backup & Disaster Recovery bằng Manual Snapshot. Qua đó, bạn sẽ hiểu cách các dịch vụ AWS phối hợp trong một pipeline dữ liệu hoàn chỉnh và cách bảo vệ dữ liệu khỏi rủi ro mất mát.

[Proof link of Blog 2](https://www.facebook.com/photo/?fbid=1848225256422949)

## [Blog 3 - Aurora PostgreSQL + DuckDB nhúng: Truy vấn Data Lake không cần ETL](3.3-Blog3/)
Blog này khám phá tính năng mới của Aurora PostgreSQL cho phép truy vấn trực tiếp dữ liệu Parquet và Apache Iceberg trên S3 thông qua bộ máy DuckDB nhúng sẵn, không cần pipeline ETL riêng. Qua các thử nghiệm thực tế, blog trình bày cách DuckDB tối ưu việc đọc S3, điều gì xảy ra khi truy vấn hết RAM, rủi ro ẩn khi dùng Dedicated Reader và các giới hạn quan trọng như foreign table chỉ đọc, kiểu dữ liệu không được hỗ trợ. Blog cũng phân tích sự đánh đổi về chi phí để giúp bạn quyết định khi nào nên dùng kiến trúc này và khi nào vẫn cần OLAP engine chuyên dụng.

[Proof link of Blog 3](https://www.facebook.com/photo/?fbid=1764425301469612)