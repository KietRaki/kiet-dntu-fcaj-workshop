---
title: "Week 26 Worklog"
date: 2026-12-28
weight: 26
chapter: false
pre: " <b> 1.26. </b> "
---

### Week 26 Objectives:

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 |  | 28/12/2026 | 28/12/2026 |  |
| 3 |  | 29/12/2026 | 29/12/2026 |  |
| 4 |  | 30/12/2026 | 30/12/2026 |  |
| 5 | - Practice the lab **Operating Amazon RDS for PostgreSQL**<br>&emsp;+ Initialize the network infrastructure including VPC, EC2, and RDS PostgreSQL 17.9.<br>&emsp;+ Perform a minor upgrade of the RDS instance from `17.9` to `17.11` and a major upgrade to `18.6`.<br>&emsp;+ Benchmark with `pgbench`, monitor Database Insights, scale up to `xlarge` to compare performance, then scale back down to `micro`.<br>&emsp;+ Adjust backup settings, take a manual snapshot, and restore `rdspg-lab-db-restored`.<br>&emsp;+ Simulate `DROP TABLE important_data` and recover using PITR.<br>&emsp;+ Set up AWS Backup.<br>&emsp;+ Practice scalability and HA scenarios.<br>&emsp;+ Create and delete a Multi-AZ DB cluster read replica.<br>&emsp;+ Create a custom parameter group, enable Multi-AZ, test failover, and switch back to Single-AZ.<br>&emsp;+ Clean up resources. | 31/12/2026 | 31/12/2026 | [Lab 000115](https://000115.awsfcaj.com/vi) |

### Week 26 Achievements:

&emsp;◉ Thursday:
<br>&emsp;&emsp;○ Completed engine upgrade to PostgreSQL 18.6, verified performance improvement from ~337 tps to ~2,780 tps after scaling up, and confirmed full recovery of 1,000 rows of `important_data` via PITR.
<br>&emsp;&emsp;○ Successfully operated monitoring, centralized backup, replication, custom parameter group, and Multi-AZ failover scenarios.