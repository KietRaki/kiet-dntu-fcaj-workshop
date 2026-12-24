---
title: "Week 25 Worklog"
date: 2026-12-21
weight: 25
chapter: false
pre: " <b> 1.25. </b> "
---

### Week 25 Objectives:

* Deploy and manage containers on **Amazon Lightsail Containers** using a custom image.
* Practice **Infrastructure as Code** with AWS CloudFormation, including multi-region StackSets and Drift Detection.
* Build an end-to-end **Data Lake pipeline** on AWS covering ingest, transform, and visualize.

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 | - Practice the lab **Container Deployment with Amazon Lightsail Containers**<br>&emsp;+ Create a Lightsail container service in `ap-southeast-1`.<br>&emsp;+ Deploy `nginx:stable-alpine`.<br>&emsp;+ Use CloudShell to install `lightsailctl`.<br>&emsp;+ Build image `fcaj-nginx:v1` with a custom `index.html`.<br>&emsp;+ Push it to the service.<br>&emsp;+ Update the deployment to version 2 with the pushed image and verify the public domain.<br>&emsp;+ Clean up resources. | 21/12/2026 | 21/12/2026 | [Lab 000046](https://000046.awsfcaj.com) |
| 3 |  | 22/12/2026 | 22/12/2026 |  |
| 4 | - Practice the lab **Infrastructure as Code with AWS CloudFormation**<br>&emsp;+ Install `cfn-lint` and `taskcat` on CloudShell.<br>&emsp;+ Fix template reference errors and deploy the `asg-cloudformation-stack` stack.<br>&emsp;+ Create an IAM role and a Lambda function as a custom resource that generate an SSH key and store it in SSM Parameter Store.<br>&emsp;+ Deploy the `ssh-key-gen-cr` stack and SSH into EC2 via SSH Client.<br>&emsp;+ Set up IAM roles for StackSets using `mapping-stacksets-iam.yaml`.<br>&emsp;+ Deploy the StackSet to the Seoul region using `mapping-stacksets-ec2.yml`.<br>&emsp;+ Run Drift Detection on the `drift-lab-with-sqs` stack.<br>&emsp;+ Clean up resources. | 23/12/2026 | 23/12/2026 | [Lab 000037](https://000037.awsfcaj.com) |
| 5 | - Practice the lab **Data Lake Fundamentals on AWS**<br>&emsp;+ Set up an IAM role with a custom policy for AWS Glue.<br>&emsp;+ Create an S3 bucket to store raw data.<br>&emsp;+ Configure Amazon Data Firehose.<br>&emsp;+ Deploy a CloudFormation stack to initialize Cognito for Kinesis Data Generator.<br>&emsp;+ Create a Glue Crawler to scan data and register it in the Data Catalog.<br>&emsp;+ Verify queries on Amazon Athena.<br>&emsp;+ Use AWS Glue Studio Notebook / Jupyter Notebook to clean, join data, and export it in Parquet format to `data/processed-data/`.<br>&emsp;+ Visualize data on Amazon QuickSight.<br>&emsp;+ Clean up resources. | 24/12/2026 | 24/12/2026 | [Lab 000035](https://000035.awsfcaj.com) |
| 6 |  | 25/12/2026 | 25/12/2026 |  |

### Week 25 Achievements:

&emsp;◉ Monday:
<br>&emsp;&emsp;○ Successfully ran the `web` container on the Lightsail public HTTPS domain.
<br>&emsp;&emsp;○ Switched from the default nginx page to a custom page with no downtime.

&emsp;◉ Wednesday:
<br>&emsp;&emsp;○ Successfully deployed EC2 via CloudFormation CLI.
<br>&emsp;&emsp;○ Automated SSH key pair creation via a Lambda custom resource and confirmed network connectivity on the instance.
<br>&emsp;&emsp;○ Successfully deployed a multi-region StackSet and accurately detected the `DRIFTED` state after modifying the SQS queue.

&emsp;◉ Thursday:
<br>&emsp;&emsp;○ Built a complete end-to-end Data Lake pipeline on AWS following the flow: Firehose → S3 → AWS Glue → Amazon Athena → Amazon QuickSight.
<br>&emsp;&emsp;○ Successfully converted raw streaming JSON data into a query-optimized `processed_data` table in Parquet format.
<br>&emsp;&emsp;○ Learned how to create analytical charts.