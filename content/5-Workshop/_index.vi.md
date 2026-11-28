---
title: "Workshop"
date: 2026-11-29
weight: 5
chapter: false
pre: " <b> 5. </b> "
---

# DevOps on AWS with RakiBookery - Bookery Website

## Tổng quan

Workshop này hướng dẫn toàn bộ quy trình xây dựng, triển khai và vận hành **RakiBookery** - website nhà sách online - trên nền tảng Amazon Web Services (AWS). Dự án áp dụng mô hình Cloud & DevOps hiện đại với pipeline CI/CD tự động hoàn toàn, khả năng sẵn sàng cao theo Multi-AZ, và hệ thống giám sát toàn diện.

Workshop được chia thành bốn giai đoạn chính:
<br>&emsp;&#8211; **Hạ tầng**: Thiết lập mạng và các dịch vụ AWS nền tảng (VPC, RDS, S3, IAM).
<br>&emsp;&#8211; **Triển khai**: Xây dựng pipeline CI/CD bằng GitHub Actions và triển khai ứng dụng lên ECS Fargate.
<br>&emsp;&#8211; **Vận hành**: Cấu hình auto-scaling, phân phối CDN, giám sát, cảnh báo chi phí và kiểm thử end-to-end.
<br>&emsp;&#8211; **Hình ảnh minh họa**: Danh sách tham chiếu toàn bộ ảnh chụp màn hình sử dụng trong workshop.

## Tổng quan kiến trúc

Hệ thống được tổ chức theo năm lớp chính:

| Lớp | Thành phần |
|-----|-----------|
| CI/CD | GitHub Actions, Docker, Amazon ECR |
| Presentation | Amazon CloudFront, Amazon S3 (Frontend) |
| Application | Application Load Balancer, Amazon ECS Fargate |
| Data | Amazon RDS MySQL (Multi-AZ) |
| Monitoring | Amazon CloudWatch, Amazon SNS, AWS Budgets |

## Nội dung

1. [Tổng quan Workshop](5.1-Workshop-overview/)
2. [Chuẩn bị](5.2-Prerequiste/)
3. [Thiết kế và xây dựng hạ tầng RakiBookery trên AWS](5.3-Infrastructure/)
4. [Triển khai RakiBookery trên AWS](5.4-Deployment/)
5. [Dịch vụ Serverless và AI](5.5-Serverless/)
6. [Kiểm thử, vận hành và triển khai liên tục](5.6-Operations/)
7. [Dọn dẹp tài nguyên](5.7-Cleanup/)