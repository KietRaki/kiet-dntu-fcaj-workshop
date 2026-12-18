---
title: "Week 24 Worklog"
date: 2026-12-14
weight: 24
chapter: false
pre: " <b> 1.24. </b> "
---

### Week 24 Objectives:

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 |  | 14/12/2026 | 14/12/2026 |  |
| 3 |  | 15/12/2026 | 15/12/2026 |  |
| 4 | - Practice the lab **Cleaning Used Car Data with DataBrew**<br>&emsp;+ Create a private S3 bucket with `raw/`, `clean/`, and `athena-results/` folders.<br>&emsp;+ Created two separate IAM roles for DataBrew and Glue Crawler.<br>&emsp;+ Create a VPC and configured an S3 Gateway Endpoint for the private subnet route table.<br>&emsp;+ Use DataBrew to run a job exporting Parquet files to `clean/`.<br>&emsp;+ Run Glue Crawler to create a table in the `car_lab` database and queried it with SQL on Athena.<br>&emsp;+ Clean up resources. | 16/12/2026 | 16/12/2026 | [DataBrew projects](https://docs.aws.amazon.com/databrew/latest/dg/projects.html)<br>[recipe jobs](https://docs.aws.amazon.com/databrew/latest/dg/jobs.recipe.html)<br>[Create S3 bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/create-bucket-overview.html)<br>[Create VPC](https://docs.aws.amazon.com/vpc/latest/userguide/create-vpc.html)<br>[S3 Gateway Endpoint](https://docs.aws.amazon.com/vpc/latest/privatelink/vpc-endpoints-s3.html)<br>[AWS Glue Crawler](https://docs.aws.amazon.com/glue/latest/dg/tutorial-add-crawler.html)<br>[Athena query results](https://docs.aws.amazon.com/athena/latest/ug/querying.html) |
| 5 | - Practice the lab **AWS Service Screener**<br>&emsp;+ Open CloudShell, install Python 3.13 *(skip if already installed)*, download `service-screener-v2`, build Cloudscape UI, and create a `screener` alias.<br>&emsp;+ Create a demo S3 bucket tagged `Project=fcj-screener` and scan `s3`, `ec2`.<br>&emsp;+ Download `output.zip`, extract it, and view the HTML report (`index.html`).<br>&emsp;+ Re-run the scan with Well-Architected Tool integration and review the results.<br>&emsp;+ Clean up resources. | 17/12/2026 | 17/12/2026 | [Lab 000101](https://000101.awsfcaj.com) |
| 6 |  | 18/12/2026 | 18/12/2026 |  |

### Week 24 Achievements:

&emsp;◉ Wednesday:
<br>&emsp;&emsp;○ Successfully exported used car data in Parquet format to `clean/` with all 4,340 rows intact.
<br>&emsp;&emsp;○ Successfully queried the data table in `car_lab` on Athena by `fuel` and confirmed a total of 4,340 rows.

&emsp;◉ Thursday:
<br>&emsp;&emsp;○ Exported `output.zip` recording 19 findings across 2 services and 89% compliance across 9 frameworks.
<br>&emsp;&emsp;○ Identified findings on S3 with Quick Win suggestions and CLI commands.
<br>&emsp;&emsp;○ Updated the `fcj-screener` workload and saved a milestone.