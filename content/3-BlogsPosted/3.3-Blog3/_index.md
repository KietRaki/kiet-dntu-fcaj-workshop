---
title: "Blog 3"
date: 2026-11-30
weight: 3
chapter: false
pre: " <b> 3.3. </b> "
---

# Aurora PostgreSQL + Embedded DuckDB: Querying the Data Lake Without ETL

Hi everyone, in my previous blogs I shared labs about building data pipelines and data warehouses on AWS. This time, while continuing to explore Data Analytics during my internship, I came across a very interesting new feature that AWS announced on September 30, 2026: **Amazon Aurora PostgreSQL now supports direct querying of Apache Iceberg and Parquet data stored in S3 through an embedded DuckDB columnar engine running directly inside the PostgreSQL process.**

What caught my attention was the idea that you could query historical data stored in a Data Lake directly from Aurora using standard SQL, without needing to build and maintain a separate ETL pipeline. That sounded really promising, so I decided to dig in and understand what actually happens under the hood — and what trade-offs come with it.

In this blog, I will share what I learned through a series of experiments exploring this architecture.

---

## What problem does this solve?

In many data systems, the typical approach looks like this:

1. Keep live transactional data in **Aurora PostgreSQL**.
2. Move cold historical data to **Amazon S3** (in Parquet or Apache Iceberg format).
3. Build an **ETL pipeline** (using Glue, Flink, Spark, or dbt) to sync aggregated history back into PostgreSQL whenever the application needs to combine active orders with lifetime customer metrics.

This works, but it comes with real costs: brittle pipeline jobs, data drift, sync latency, duplicate storage, and ongoing schema maintenance headaches.

The new Aurora + DuckDB feature offers a different approach. Historical data is exposed as a **PostgreSQL Foreign Table** backed by the `aurora_analytics` extension. Your application still uses the same connection string, the same Postgres driver, and the same SQL syntax — but now a query can join live transactional data with S3 lake data directly, without any ETL in between.

---

## Architecture Overview

{{< img src="images/3-BlogsPosted/blog3/AuroraPostgreeSQLwithDuckDB.png" alt="Querying the Data Lake Without ETL" >}}

The two patterns I compared:

**Pattern A — Traditional ETL:**
```text
Application
    ↓
Aurora PostgreSQL (Stores both hot orders & replicated historical tables)
    ↑
[ETL Pipeline (AWS Glue / EMR / Lambda / EventBridge)]
    ↑
Amazon S3 Data Lake (Parquet / Iceberg)
```

**Pattern B — Zero-ETL via Embedded DuckDB:**
```text
Application
    ↓ (Standard PostgreSQL SQL JOIN)
Aurora PostgreSQL Cluster
  ├── Native Table (e.g., `orders` in OLTP shared_buffers)
  └── Foreign Table (`aurora_analytics_server`)
        ↓
    Embedded DuckDB Engine (Vectorized execution & Column pruning)
        ↓
    Amazon S3 / S3 Tables / AWS Glue Data Catalog (Parquet & Iceberg)
```

---

## Experiment 1: What happens when we eliminate the ETL pipeline?

The first thing I tried was setting up a foreign table pointing to an S3 location and joining it with a live transactional table in the same query.

For example, in a retail scenario, you can declare a foreign table like this:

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

Then query both the live orders table and the historical lake data in a single statement:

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

This worked cleanly. No ETL job to schedule, no duplicate data sitting in Aurora, and the query sees new Parquet files or Iceberg snapshots as soon as they land in S3.

However, I noticed an important thing: **the compute work does not disappear — it moves into the Aurora instance itself.** Instead of a Glue worker doing the heavy lifting at 2:00 a.m., your database instance is now reading S3 objects, decompressing buffers, and building hash tables on demand.

---

## Experiment 2: How does DuckDB optimize reads — and when does it struggle?

I was curious about how DuckDB handles the actual data reading from S3. It turns out the implementation uses three main techniques:

1. **Column Pruning:** Only the byte ranges for the columns you actually select are pulled from S3. If your Parquet file has 80 columns but your query only needs 2, the rest are skipped entirely.
2. **Predicate Pushdown & Row-Group Skipping:** DuckDB reads Parquet file metadata before fetching data. If your query filters by `date >= '2026-01-01'`, it skips any row groups whose metadata shows they contain no matching dates.
3. **On-Disk Read Cache:** S3 chunks are cached on the Aurora instance's local SSD. Subsequent queries hitting the same data read from local NVMe storage instead of calling S3 again.

Where this starts to break down is when the Data Lake is poorly organized. If upstream producers create millions of small 100 KB files (the classic "Small Files Problem"), or if the data is not partitioned on the columns you filter by, then:

- DuckDB has to send tens of thousands of `s3:GetObject` requests.
- Latency jumps from milliseconds to tens of seconds.
- The row-group skipping optimization becomes ineffective.

Also worth noting: **the on-disk cache is ephemeral.** If the Aurora instance restarts, scales, or fails over, the local SSD cache is wiped. The first queries after any maintenance event will hit cold S3 storage.

---

## Experiment 3: What happens when an analytical query runs out of RAM?

This was one of the more surprising things I learned. PostgreSQL allocates most of an instance's RAM (typically **65% to 75%**) to `shared_buffers` for caching native database pages.

Foreign table queries do not use `shared_buffers`. Instead, Aurora manages memory for DuckDB analytics with a separate parameter: `aurora_analytics.query_mem`.

```text
┌──────────────────────────────────────────────────────────────┐
│                  Aurora Instance Total RAM                   │
├──────────────────────────────────────┬───────────────────────┤
│    shared_buffers (~65% - 75%)       │  Remaining RAM        │
│   (OLTP tables, indexes, bufferpool) │  ├── OS / Backend     │
│                                      │  └── query_mem        │
└──────────────────────────────────────┴───────────────────────┘
```

Because `shared_buffers` already dominates the available RAM, the memory budget for large hash-joins and aggregations in DuckDB is quite limited.

If a query exceeds `query_mem`, DuckDB starts spilling intermediate data to local disk. This creates I/O contention because the same NVMe SSD is also being used for the read cache and PostgreSQL temp files. In extreme cases, Aurora will cancel the query entirely.

The takeaway here is that you need to size `aurora_analytics.query_mem` carefully and test your heaviest queries in a non-production environment before deploying this architecture.

---

## Experiment 4: Does a Dedicated Reader instance solve the resource problem?

The natural answer to resource contention is to route analytical queries to a dedicated Aurora Reader instance. AWS officially recommends this approach. On a dedicated reader you can:

- Lower `shared_buffers` and raise `aurora_analytics.query_mem`.
- Assign promotion tier 15 so it never becomes the primary during failover.
- Keep OLTP writes on the primary completely isolated from DuckDB CPU spikes.

This helps a lot, but there is a hidden trap I found: **long-running analytical queries on a reader can still degrade the primary writer's performance through PostgreSQL MVCC bloat.**

Here is what happens: if a complex query on your reader runs for 45 minutes, it holds an open transaction snapshot. It sends feedback (`hot_standby_feedback`) to the primary. As a result, PostgreSQL's autovacuum on the writer cannot remove dead tuples that were deleted after the reader's snapshot timestamp. Over time, this causes table bloat on the primary, slower index scans, and increased disk usage.

The mitigation is to enforce `statement_timeout` on the analytics reader and monitor the CloudWatch metric `oldest_reader_feedback_xid_age` regularly.

---

## Experiment 5: Limitations you need to know before designing around this feature

Before committing to this architecture, I found several constraints worth knowing upfront:

**Foreign tables are strictly read-only.** `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE`, and `COPY FROM` all fail. If you need to write back to the lake, you still need Spark, Athena, or Iceberg catalog tools.

**Not all PostgreSQL data types are supported.** Types that do not map cleanly to Parquet/Iceberg primitives — including `JSONB`, `JSON`, `ARRAY`, `SERIAL`, `UUID` (custom binary), `XML`, `INET`/`CIDR`, `RANGE`, and geometric types — are unsupported. If your operational schema uses `JSONB` columns heavily, you would need to flatten the data upstream before it can be used in a foreign table.

**Single-region only.** A single query cannot federate S3 buckets across multiple AWS regions.

**Column name limits.** Column names from Parquet metadata cannot exceed 63 characters. Case-insensitive name collisions (for example, `UserId` and `userid`) will cause schema initialization errors.

---

## Experiment 6: How does this affect the AWS bill?

AWS states that the `aurora_analytics` feature itself carries no additional software license charge. However, "no feature cost" does not mean "no infrastructure cost."

```text
Traditional ETL Model Costs:
  - AWS Glue Jobs / EMR Cluster time
  - Duplicate Aurora Storage ($0.10/GB-month)
  - Inter-service data transfer

Direct DuckDB Query Model Costs:
  - Aurora ACU (Serverless v2) or Provisioned DB Instance Compute
  - Amazon S3 API Costs: s3:GetObject ($0.0004 per 1,000 requests) & s3:ListBucket
  - Aurora Local Storage for disk spilling & cache
```

One thing to be careful about with Aurora Serverless v2: if many users run ad-hoc lake queries at the same time, the instance will rapidly scale up its ACUs (Aurora Capacity Units) to absorb the CPU and memory demand. ACU hourly rates are significantly higher than batch compute like Spot EMR or Glue Flex, so unpredictable analytical queries can cause unexpected spikes in your Aurora invoice.

---

## AWS Architecture Diagram

{{< img src="images/3-BlogsPosted/blog3/AuroraPostgreeSQLwithDuckDB.png" alt="Aurora PostgreSQL + Embedded DuckDB Architecture" >}}

---

## Summary

After going through all of these experiments, here is how I think about when to use this feature and when not to:

| Architectural Pattern | When It Works Well | Main Risk |
|---|---|---|
| **Traditional ETL Pipeline** | High-throughput, sub-second queries requiring pre-materialized tables in Aurora | High engineering overhead, data sync latency, duplicate storage |
| **Aurora + Embedded DuckDB** | Joining live rows with cold S3 history; ad-hoc internal reporting | Memory pressure, disk spilling, local cache wiped on restart |
| **Dedicated OLAP (Athena / Redshift)** | Heavy analytics, complex BI dashboards, petabyte-scale scans | Multiple endpoints, separate credentials, more architectural complexity |

**Use DuckDB foreign tables when:** your query joins a small number of active rows with filtered historical aggregates that are already well-partitioned in S3.

**Keep a dedicated OLAP engine when:** you are running heavy aggregate scans across hundreds of millions of rows, multiple times per minute, with unpredictable query patterns.

## Conclusion

This was one of the most interesting things I explored during my internship. The Aurora + DuckDB integration is genuinely useful for certain query patterns, especially for internal portals or operational dashboards that need to combine live transactional data with historical lake data.

That said, it is not a replacement for a well-designed ETL pipeline or a dedicated OLAP engine in every situation. The key lesson for me was that removing ETL does not remove the computational work — it just moves it into the database instance itself. If you do not plan carefully for memory, disk, and query shapes, you can end up with worse performance and higher costs than the pipeline you replaced.

If you are exploring Data Analytics on AWS and want to understand modern lakehouse architectures, I would encourage you to try this feature in a lab environment. Just make sure to test your heaviest queries, monitor `oldest_reader_feedback_xid_age` on any reader instances, and clean up your resources after finishing to avoid unexpected charges.