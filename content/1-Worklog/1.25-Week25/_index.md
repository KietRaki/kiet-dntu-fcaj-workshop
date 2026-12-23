---
title: "Week 25 Worklog"
date: 2026-12-21
weight: 25
chapter: false
pre: " <b> 1.25. </b> "
---

### Week 25 Objectives:

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 | - Practice the lab **Container Deployment with Amazon Lightsail Containers**<br>&emsp;+ Create a Lightsail container service `fcaj-container` in `ap-southeast-1`.<br>&emsp;+ Deploy `nginx:stable-alpine`.<br>&emsp;+ Use CloudShell to install `lightsailctl`.<br>&emsp;+ Build image `fcaj-nginx:v1` with a custom `index.html`.<br>&emsp;+ Push it to the service.<br>&emsp;+ Update the deployment to version 2 with the pushed image and verify the public domain.<br>&emsp;+ Clean up resources. | 21/12/2026 | 21/12/2026 | [Lab 000046](https://000046.awsfcaj.com) |
| 3 |  | 22/12/2026 | 22/12/2026 |  |
| 4 | - Practice the lab **Infrastructure as Code with AWS CloudFormation**<br>&emsp;+ Install `cfn-lint` and `taskcat` on CloudShell.<br>&emsp;+ Fix template reference errors and deploy the `asg-cloudformation-stack` stack.<br>&emsp;+ Create an IAM role `ssh-key-gen-role` and a Lambda `ssh-key-gen` as a custom resource that generate an SSH key and store it in SSM Parameter Store.<br>&emsp;+ Deploy the `ssh-key-gen-cr` stack and SSH into EC2 via SSH Client.<br>&emsp;+ Set up IAM roles for StackSets using `mapping-stacksets-iam.yaml`.<br>&emsp;+ Deploy the StackSet to the Seoul region using `mapping-stacksets-ec2.yml`.<br>&emsp;+ Run Drift Detection on the `drift-lab-with-sqs` stack.<br>&emsp;+ Clean up resources. | 23/12/2026 | 23/12/2026 | [Lab 000037](https://000037.awsfcaj.com/vi) |
| 5 |  | 24/12/2026 | 24/12/2026 |  |
| 6 |  | 25/12/2026 | 25/12/2026 |  |

### Week 25 Achievements:

&emsp;◉ Monday:
<br>&emsp;&emsp;○ Successfully ran the `web` container on the Lightsail public HTTPS domain.
<br>&emsp;&emsp;○ Switched from the default nginx page to a custom page with no downtime.

&emsp;◉ Wednesday:
<br>&emsp;&emsp;○ Successfully deployed EC2 via CloudFormation CLI.
<br>&emsp;&emsp;○ Automated SSH key pair creation via a Lambda custom resource and confirmed network connectivity on the instance.
<br>&emsp;&emsp;○ Successfully deployed a multi-region StackSet and accurately detected the `DRIFTED` state after modifying the SQS queue.