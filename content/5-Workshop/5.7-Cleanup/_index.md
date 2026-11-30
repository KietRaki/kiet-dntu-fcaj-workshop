---
title : "Clean up resources"
date : 2026-11-29
weight : 7
chapter : false
pre : " <b> 5.7. </b> "
---

## Objectives

After completing the RakiBookery project, all AWS resources that served only this project must be removed to avoid ongoing charges, while preserving important data and leaving shared resources untouched.

&emsp;&#8211; **Account:** `987989461846` — primary region: `ap-southeast-1` (Singapore); CloudFront and CloudWatch Dashboard reside in `us-east-1`.
<br>&emsp;&#8211; **Cleanup script:** `rakibookery-cleanup.sh` — uses AWS CLI and CloudFormation. **Runs in dry-run mode by default and makes no changes** until `--confirm` is passed.

**Download:** {{< download "scripts/rakibookery-cleanup.sh" "rakibookery-cleanup.sh" >}}
<!-- **Download:** [rakibookery-cleanup.sh](https://raw.githubusercontent.com/kietraki/kiet-dntu-fcaj-workshop/main/static/scripts/rakibookery-cleanup.sh) -->

---

## 1. Inventory (audit on 30/11/2026)

| Group | Resources | Category |
|---|---|---|
| CloudFormation | 4 stacks: `rakibookery-prod-edge`, `rakibookery-compute`, `rakibookery-data-prep`, `rakibookery-cdn-monitoring` | A |
| Compute | ECS cluster/service `rakibookery-prod-*`, ALB `rakibookery-prod-edge-alb`, Target Group, ECR `rakibookery/php-app` | A |
| Network | VPC `vpc-08044b94fc7838a77` (RakiBookery-vpc-01), subnets, route tables, IGW, security groups, 3 VPC endpoints, NAT Gateway `nat-0124e1eac14458ad6`, 3 Elastic IPs | A _(NAT and EIP are the highest ongoing costs)_ |
| Database | RDS MySQL `rakibookery-db-instance` (db.t4g.micro), 11 automated snapshots, secret `rakibookery/prod/rds/credentials` | B |
| S3 | `rakibookery-prod-static-…`, `rakibookery-prod-media-…` (versioning enabled), `rakibookery-prod-logs-…`, `rakibookery-bedrock-…` | B |
| CDN | CloudFront `E37AXMCR8I32ZB`, `EL1LL96GOXSJG`, OAI, Dashboard | A |
| Serverless | Lambda: `rakibookery-assistant`, `rakibookery-prod-image-process`, `rakibookery-prod-notify`, `rakibookery-prod-admin-notify`, `raki-update-db`; API Gateway `raki-chatbot-api`; SNS `rakibookery-prod-notifications` | A |
| Logs / Alarms | Lambda log groups and `/ecs/rakibookery-prod`, 4 autoscaling alarms | A |
| IAM | Roles named `rakibookery-*`, `RakiBookery-AI-Handler-*`, `raki-update-db-role-*`, `github-rakibookery-deploy` | C |
| Uncertain | Secret `raki-bookery/bedrock-api-key`, Bedrock Knowledge Base role/log group, `ecsTaskExecutionRole`, `rds-monitoring-role`, `VPC-FlowLogs-CloudWatch-Role`, buckets `cf-templates-*` and `elasticbeanstalk-*`, IAM user | C – do not touch |

No DynamoDB, Kinesis, Glue, or Redshift resources found in `ap-southeast-1`. No RakiBookery-tagged resources in us-west-2, ap-southeast-2, ap-northeast-1, or eu-west-1.

> **Note:** A second check run a few minutes after the initial audit showed that the 4 CloudFormation stacks, the RDS instance, all automated RDS snapshots, the ECS cluster, and the NAT Gateway **no longer existed**. This was not caused by the script. Confirm which person or process deleted them, and check whether any manual RDS backup or export remains. Re-audit before running the script (Step 1 below).
>
> Resources still present at the time of the second check: 2 CloudFront distributions, 4 S3 buckets, Lambda functions, API Gateway, IAM roles, VPC.

---

## 2. Resource categories

| Label | Meaning |
|---|---|
| **A – Safe to delete** | Resources exclusively belonging to RakiBookery: stacks, ECS, ALB, CloudFront, Lambda, logs… |
| **B – Back up first** | RDS, S3 buckets with data, snapshots. |
| **C – Confirm before acting** | IAM, shared networking, resources with unclear ownership. The script **never** deletes IAM roles, Bedrock resources, manual snapshots, or shared buckets. |

---

## 3. Deletion order used by the script

1. **Backup** — create a final RDS snapshot (if the instance still exists); copy each S3 bucket to a backup bucket and compare sizes, stopping if there is a mismatch.
2. **Stacks** — delete `rakibookery-cdn-monitoring`, then `rakibookery-prod-edge`, then `rakibookery-compute`.
3. **RDS** — delete the instance (with a final snapshot; automated backups are retained by default). Deletion protection is not disabled automatically.
4. **S3** — empty each bucket (including all versions and delete markers), then delete the `rakibookery-data-prep` stack (last, because other stacks depend on its exports).
5. **`--include-extras`** _(optional)_ — delete Lambda functions, API Gateway, and log groups that are not managed by a stack.
6. **`--include-network`** _(optional)_ — delete the NAT Gateway, release Elastic IPs, and delete the VPC only when no network interfaces remain.
7. **Final check (read-only)** — reports remaining stacks, RDS instances, NAT Gateways, unattached EIPs, unused EBS volumes, CloudFront distributions, and S3 buckets.

---

## 4. Step-by-step guide

**Step 1 – Re-audit the current state**

Run the inventory again, check whether any manual RDS snapshot or export still exists, and decide whether the database needs to be restored before proceeding.

**Step 2 – Decide on Category C items**

&emsp;&#8211; Do the Bedrock resources belong to this project?
<br>&emsp;&#8211; Which IAM roles are safe to delete?
<br>&emsp;&#8211; Keep or delete automated RDS backups?

**Step 3 – Dry run (no changes)**

```bash
chmod +x rakibookery-cleanup.sh
./rakibookery-cleanup.sh \
  --backup-bucket rakibookery-archive-987989461846 \
  --include-extras \
  --include-network
```

Review every `DRY-RUN:` line and compare it against the inventory in Section 1.

**Step 4 – Execute for real**

The script requires you to type `DELETE-RAKIBOOKERY` to confirm:

```bash
./rakibookery-cleanup.sh \
  --backup-bucket rakibookery-archive-987989461846 \
  --include-extras \
  --include-network \
  --confirm
```

Add `--delete-automated-backups` only when you are certain the automated RDS backups are no longer needed.

**Step 5 – Manual cleanup of remaining items**

Delete manually the confirmed project-specific IAM roles, the Bedrock secret, and the backup bucket (once it is no longer needed, to stop ongoing storage charges).

**Step 6 – Verify**

Review the "Verification" section at the end of the script output, then check **Billing → Cost Explorer** a few days later to confirm no ongoing charges from NAT Gateway, Elastic IP, EBS, CloudFront, or S3.

---

## 5. Costs and risks

&emsp;&#8211; The largest ongoing charges prior to cleanup: NAT Gateway, Elastic IP, ALB, ECS, RDS.
<br>&emsp;&#8211; The newly created backup bucket will incur S3 storage charges until you delete it.
<br>&emsp;&#8211; Deleting an S3 bucket with versioning enabled permanently removes all versions — only proceed after the backup is verified.

---

## 6. Completion report _(fill in after cleanup)_

| Item | Result |
|---|---|
| Total resources identified | _(fill in)_ |
| Successfully deleted | _(fill in)_ |
| Backed up / retained | _(fill in)_ |
| Could not delete and reason | _(fill in)_ |
| Requires manual action | _(fill in)_ |
| Estimated monthly cost reduction | _(fill in)_ |
| Final AWS state | _(fill in)_ |