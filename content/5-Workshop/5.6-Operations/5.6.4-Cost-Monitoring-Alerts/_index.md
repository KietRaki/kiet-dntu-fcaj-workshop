---
title : "Cost Monitoring and Alerts"
date : 2026-11-29
weight : 4
chapter : false
pre : " <b> 5.6.4. </b> "
---

## Set Up an AWS Budget and Monthly Spending Limit

Open the **AWS Billing and Cost Management Console** → select **Budgets** and click **Create budget**, then choose the **Cost budget** type and configure the following settings:

**Budget name:** Enter `My-200$-budget`.

**Period:** Select **Monthly** to track the budget on a monthly cycle.

**Budget renewal type:** Select **Recurring budget** (the budget is automatically renewed on the first day of each month).

**Start month:** Select the month the budget should begin (for example: `Jul 2026`).

**Budgeting method:** Select **Fixed** to track based on a fixed monthly amount.

**Enter your budgeted amount ($):** Enter `200.00` (set a monthly budget limit of $200.00).

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image045.jpg" alt="image045.jpg" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image046.png" alt="Choose the Cost budget type" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image047.png" alt="Set a recurring monthly budget" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image048.png" alt="image048.jpg" >}}

## Configure the Budget Scope and Tags

**Budget scope:** Select **All AWS services (Recommended)** to filter costs and monitor the entire AWS account.

<!-- **Filters:** Filter by **Tag: Project included (1)** with the value `RakiBookery`.

**Advanced options:** Keep **Aggregate costs by** set to **Unblended costs**. -->

<!-- **Tags (optional):** Add resource-management tags to the Budget:

- **Key:** `Project` | **Value - optional:** `RakiBookery`
- **Key:** `ManagedBy` | **Value - optional:** `CloudFormation` -->

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image049.png" alt="image049.jpg" >}}

## Configure Alerts and Review Budget Details

Open **Budgets** → select `raki-monthly-budget` to view the details and check **Budget health** as well as configure the alert thresholds (**Alerts**):

**Budget health:** The status displays as **Healthy** when the current cost (**Current vs. budgeted**) has not exceeded the $40.00 limit.

**Configure 3 alert thresholds (Alerts):**

&emsp;&#8211; **Actual cost > 12.5%:** Triggers an alert when actual spending exceeds **12.5%** ($25.00) of the $200.00 budget.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image050.png" alt="image050.jpg" >}}

&emsp;&#8211; **Actual cost > 25%:** Triggers an alert when actual spending exceeds **25%** ($50.00) of the $200.00 budget.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image051.png" alt="image051.jpg" >}}

&emsp;&#8211; **Actual cost > 50%:** Triggers an alert when actual spending exceeds **50%** ($100.00) of the $200.00 budget.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image052.png" alt="image052.jpg" >}}

&emsp;&#8211; **Actual cost > 75%:** Triggers an alert when actual spending exceeds **75%** ($150.00) of the $200.00 budget.

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image053.png" alt="image053.jpg" >}}

{{< img src="images/5-Workshop/5.6-Operations/5.6.4-Cost-Monitoring-Alerts/image054.png" alt="image054.jpg" >}}