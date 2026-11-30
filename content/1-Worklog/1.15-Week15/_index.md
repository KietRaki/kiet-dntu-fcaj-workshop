---
title: "Week 15 Worklog"
date: 2026-10-12
weight: 15
chapter: false
pre: " <b> 1.15. </b> "
---

### Week 15 Objectives:

* Deploy the RakiBookery website on AWS Elastic Beanstalk.
* Practice Static website hosting with Amazon S3 and CloudFront lab.

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 |  | 12/10/2026 | 12/10/2026 |  |
| 3 | - Find a way to deploy the RakiBookery website to AWS Elastic Beanstalk<br>&emsp;+ Create a zip file containing the necessary files and directories to upload to Elastic Beanstalk.<br>&emsp;+ Create the environment **rakibookery-web-env** with the Docker platform and deployment configuration.<br>&emsp;+ Set up the Security Group to allow access to the website via HTTP.<br>&emsp;+ Access the website via the Elastic Beanstalk URL. | 13/10/2026 | 13/10/2026 | [Create an Elastic Beanstalk application source bundle](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/applications-sourcebundle.html)<br>[Creating an Elastic Beanstalk environment](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/using-features.environments.html)<br>[Deploying with Docker containers to Elastic Beanstalk](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/create_deploy_docker.html)<br>[Your Elastic Beanstalk environment's Domain name](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/customdomains.html) |
| 4 | - Create the content for the project task report<br>&emsp;+ Create S3 buckets.<br>&emsp;+ Host the Rakibookery website on AWS Elastic Beanstalk. | 14/10/2026 | 14/10/2026 | [Getting started with Amazon S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/GetStartedWithS3.html)<br>[Your Elastic Beanstalk environment's Domain name](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/customdomains.html) |
| 5 | - Practice the lab **Hosting a static website with Amazon S3** and **CloudFront**.<br>&emsp;+ Create an S3 Bucket and uploaded website files and resources.<br>&emsp;+ Configure Static websitehHosting, public access permissions and verified the website.<br>&emsp;+ Configure CloudFront with https and Origin Access Control - OAC to protect S3 from direct public access.<br>&emsp;+ Practice Object versioning, moving objects and copying data to another Region. | 15/10/2026 | 15/10/2026 | [Lab 000057](https://000057.awsfcaj.com) |
| 6 |  | 16/10/2026 | 16/10/2026 |  |

### Week 15 Achievements:

&emsp;◉ Tuesday:
<br>&emsp;&emsp;○ RakiBookery website was successfully deployed on AWS Elastic Beanstalk.
<br>&emsp;&emsp;○ The homepage, banner, search bar and navigation menu were displayed correctly in the browser.

&emsp;◉ Wednesday:
<br>&emsp;&emsp;○ Completed part of the project report content.

&emsp;◉ Thursday:
<br>&emsp;&emsp;○ Gained practical experience in hosting static websites on S3.
<br>&emsp;&emsp;○ Delivering content through CloudFront over https, securing the origin with OAC and managing, copying S3 Objects.