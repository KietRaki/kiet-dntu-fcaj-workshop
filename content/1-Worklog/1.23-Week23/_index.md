---
title: "Week 23 Worklog"
date: 2026-12-07
weight: 23
chapter: false
pre: " <b> 1.23. </b> "
---

### Week 23 Objectives:

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 |  | 07/12/2026 | 07/12/2026 |  |
| 3 | - Practice the lab **Disaster Recovery with AWS Elastic Disaster Recovery**<br>&emsp;+ Deploy a CloudFormation stack at `us-west-2` from `drs-workshop-infra.yaml`.<br>&emsp;+ Connect both source servers via SSM Session Manager.<br>&emsp;+ Initialize AWS Elastic Disaster Recovery.<br>&emsp;+ Create credentials for the DRS agent.<br>&emsp;+ Install the AWS Replication Agent on both servers.<br>&emsp;+ Configure launch settings, run a recovery drill, and verify WordPress in the recovery VPC.<br>&emsp;+ Clean up resources. | 08/12/2026 | 08/12/2026 | [Lab 000100](https://000100.awsfcaj.com) |
| 4 |  | 09/12/2026 | 09/12/2026 |  |
| 5 |  | 10/12/2026 | 10/12/2026 |  |
| 6 |  | 11/12/2026 | 11/12/2026 |  |

### Week 23 Achievements:

&emsp;◉ Tuesday:
<br>&emsp;&emsp;○ Simulated an on-premises failover environment and continuously replicated both WordPress and MariaDB servers into AWS DRS in `us-west-2`.
<br>&emsp;&emsp;○ Completed a recovery drill launching two recovery instances with preserved private IPs and verified cross-tier WordPress-to-database reachability in the recovery VPC.