---
title : "Testing, Operations, and Continuous Deployment"
date : 2026-11-29
weight : 6
chapter : false
pre : " <b> 5.6. </b> "
---

## Objectives

In this section, the RakiBookery project is operated and tested through an end-to-end workflow on AWS infrastructure to ensure the system runs stably, can scale automatically, is fully monitored, and supports the main user workflows.

The main objectives include:

&emsp;&#8211; Provisioning and operating the ECS Service with Rolling Update.
<br>&emsp;&#8211; Configuring Auto Scaling for the Backend Service based on CPU utilization.
<br>&emsp;&#8211; Configuring Amazon CloudFront to distribute the Frontend and route API requests to the Backend through the Application Load Balancer.
<br>&emsp;&#8211; Setting up CloudWatch Dashboards, Metrics, and Alarms to monitor system status.
<br>&emsp;&#8211; Collecting and managing Application Logs, ALB Access Logs, and VPC Flow Logs.
<br>&emsp;&#8211; Configuring AWS Budgets, Cost Anomaly Detection, and cost alerts.
<br>&emsp;&#8211; Performing End-to-End Testing to verify the entire workflow from Frontend, CloudFront, ALB, ECS, and RDS to S3.
<br>&emsp;&#8211; Testing error scenarios and Responsive behavior on Mobile and Desktop devices.
<br>&emsp;&#8211; Cleaning up unused AWS resources to minimize unnecessary costs.

## Overview

The RakiBookery system operation process consists of the following main stages:

1. Provision the ECS Service using Fargate and Rolling Update.
2. Configure Auto Scaling for the Backend with a CPU threshold of 70%.
3. Configure CloudFront to distribute the Frontend and route API requests through the ALB.
4. Set up CloudWatch Dashboards, Logs, and Alarms for system monitoring.
5. Configure VPC Flow Logs, Cost Monitoring, and AWS Budget Alerts.
6. Perform End-to-End Testing for key flows such as registration, login, POI browsing, audio playback, tour booking, and payment.
7. Test error scenarios and Responsive behavior across multiple devices.
8. Clean up all AWS resources created during the workshop.

## Deployment Conclusion

After completing the configuration, monitoring, and testing processes, the RakiBookery system has been operated following a production-like model on AWS.

The main results achieved include:

&emsp;&#8211; The ECS Service operates stably on Fargate with Rolling Update.
<br>&emsp;&#8211; The Backend can automatically scale from `2` to `6` tasks based on CPU utilization.
<br>&emsp;&#8211; CloudFront distributes the Frontend from S3 and routes API requests to the Backend through the ALB.
<br>&emsp;&#8211; The Application Load Balancer distributes traffic to the ECS Backend Service.
<br>&emsp;&#8211; The CloudWatch Dashboard provides monitoring of Metrics, Logs, and system status.
<br>&emsp;&#8211; CloudWatch Alarms help detect HTTP 5xx errors and operational anomalies at an early stage.
<br>&emsp;&#8211; VPC Flow Logs and Application Logs support troubleshooting and root cause analysis.
<br>&emsp;&#8211; AWS Budgets and Cost Anomaly Detection help control AWS usage costs.
<br>&emsp;&#8211; End-to-End Testing confirms that key functions such as registration, login, POI browsing, audio playback, tour booking, and sandbox payment operate correctly.
<br>&emsp;&#8211; The system is additionally tested against error scenarios and Responsive behavior across multiple devices.
<br>&emsp;&#8211; After completing the practice, unused AWS resources can be cleaned up to prevent unnecessary costs.

If the environment is no longer required, cleanup can be performed in an appropriate order, including unused ECS Services, Task Definitions, ALB, Target Groups, CloudFront Distribution, CloudWatch Alarms/Dashboards, Log Groups, and ECR Repositories.

## Infrastructure resources

{{% children sort="Weight" /%}}