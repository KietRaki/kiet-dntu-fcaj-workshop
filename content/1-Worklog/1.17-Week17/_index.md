---
title: "Week 17 Worklog"
date: 2026-10-26
weight: 17
chapter: false
pre: " <b> 1.17. </b> "
---

### Week 17 Objectives:

* Complete the deployment of the RakiBookery project on AWS by connecting the PHP application to Amazon RDS MySQL through ECS Fargate.
* Practicing Docker, ECR, Secrets Manager and CloudWatch to deploy, manage and test the website.

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 |  | 26/10/2026 | 26/10/2026 |  |
| 3 |  | 27/10/2026 | 27/10/2026 |  |
| 4 | - Check AWS resources before connecting the PHP web to RDS<br>&emsp;+ Check ECS Task Definition: Create a new revision of RakiBookery-task.<br>&emsp;+ Update ECS Service: Switched to created revision from Task Definition.<br>&emsp;+ Check ECS Status: Confirm that the task was running.<br>&emsp;+ Check Target Group: Verify the status to be Healthy.<br>&emsp;+ Test the Website: Access the website through the ALB DNS name. | 28/10/2026 | 28/10/2026 | [Updating an Amazon ECS task definition using the console](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/update-task-definition-console-v2.html)<br>[Updating an Amazon ECS service using the console](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/update-service-console-v2.html)<br>[Health checks for Application Load Balancer target groups](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html) |
| 5 |  | 29/10/2026 | 29/10/2026 |  |
| 6 | - Deploy the process of connecting PHP Web with RDS for the RakiBookery project<br>&emsp;+ Fix CSS errors on the website using the CloudFront link.<br>&emsp;+ Use Docker and Amazon ECR to prepare the SQL data import process.<br>&emsp;+ Create an ECS Task to import SQL data using AWS Secrets Manager.<br>&emsp;+ Use CloudWatch Logs to verify the imported data.<br>&emsp;+ Update the Docker image, configure PHP database connectivity and deploy the application to ECS Fargate.<br>&emsp;+ Test the website through CloudFront, including product search, filtering and sorting. | 30/10/2026 | 30/10/2026 | [Pushing a Docker image to an Amazon ECR private repository](https://docs.aws.amazon.com/AmazonECR/latest/userguide/docker-push-ecr-image.html)<br>[Pass Secrets Manager secrets through Amazon ECS environment variables](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)<br>[Restrict access to Application Load Balancers](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/restrict-access-to-load-balancer.html) |
| 7 | - Join **FCAJ - Community Day 31/10** event in person. | 31/10/2026 | 31/10/2026 | [Community Day 31/10](https://youtu.be/qRSxBAPYttM) |

### Week 17 Achievements:

&emsp;◉ Wednesday:
<br>&emsp;&emsp;○ The RakiBookery website was accessible through the ALB, the ECS task was running and the Target Group was Healthy.
<br>&emsp;&emsp;○ These checks prepared the environment for testing the PHP application's connection to RDS.

&emsp;◉ Friday:
<br>&emsp;&emsp;○ Successfully connected the PHP website to Amazon RDS MySQL.
<br>&emsp;&emsp;○ Displayed 20 products retrieved from the database.
<br>&emsp;&emsp;○ Verified that product search, category filtering, price filtering and sorting functions worked correctly.