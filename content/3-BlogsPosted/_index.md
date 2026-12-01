---
title: "Blogs Posted"
date: 2026-07-01
weight: 3
chapter: false
pre: " <b> 3. </b> "
---

## [Blog 1 - Serverless Pipeline: Import data from S3 to DynamoDB](3.1-Blog1/)
This blog introduces the process of importing data from S3 to DynamoDB, automated using Lambda. This lab helps you understand that S3 acts as the data receiver, Lambda processes the data based on events and DynamoDB is where the processed data is stored. You have a serverless pipeline without needing EC2, Glue or Glue Crawler.

[Proof link of Blog 1](https://www.facebook.com/photo/?fbid=1764425301469612)

## [Blog 2 - Building a Serverless Data Warehouse with Amazon Redshift](3.2-Blog2/)
This blog introduces the construction of a serverless data warehouse system on AWS using Amazon Redshift Serverless. The lab includes steps for storing data on S3, configuring IAM Role, loading and analyzing data using Query Editor v2, managing metadata with AWS Glue, monitoring performance through CloudWatch and practicing Backup & Disaster Recovery using Manual Snapshot. Through this, you will understand how AWS services work together in a complete data pipeline and how to protect data from loss risks.

[Proof link of Blog 2](https://www.facebook.com/photo/?fbid=1848225256422949)

## [Blog 3 - Aurora PostgreSQL + Embedded DuckDB: Querying the Data Lake Without ETL](3.3-Blog3/)
This blog explores the new Aurora PostgreSQL feature that allows direct querying of Parquet and Apache Iceberg data in S3 through an embedded DuckDB engine, without a separate ETL pipeline. Through hands-on experiments, it covers how DuckDB optimizes S3 reads, what happens when queries run out of RAM, the hidden risks of using a Dedicated Reader, and key limitations like read-only foreign tables and unsupported data types. It also breaks down the cost trade-offs to help you decide when this architecture fits and when a dedicated OLAP engine is still the better choice.

[Proof link of Blog 3](https://www.facebook.com/photo/?fbid=1764425301469612)