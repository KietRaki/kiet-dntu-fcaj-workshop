---
title: "Workshop"
date: 2026-11-29
weight: 5
chapter: false
pre: " <b> 5. </b> "
---

# DevOps on AWS with RakiBookery - Bookery Website

## Overview

This workshop guides you through the entire process of building, developing and operating **RakiBookery** - an online bookery website - on the Amazon Web Services (AWS) platform. The project employs modern Cloud & DevOps models, featuring a fully automated CI/CD pipeline, Multi-AZ readiness and a comprehensive monitoring system.

The workshop is divided into key stages:
<br>&emsp;&#8211; **Infrastructure**: Setting up the network and AWS service foundation (VPC, RDS, S3, IAM).
<br>&emsp;&#8211; **Deployment**: Building a CI/CD pipeline using GitHub Actions and deploying the application to ECS Fargate.
<br>&emsp;&#8211; **Operations**: Configuring auto-scaling, CDN distribution, monitoring, cost alerts and end-to-end testing.
<br>&emsp;&#8211; **Illustrations**: Reference list of all screenshots used in the workshop.

## Architecture Summary

The system is organized into the following main layers:

| Layer | Components |
|-------|------------|
| CI/CD | GitHub Actions, Docker, Amazon ECR |
| Presentation | Amazon CloudFront, Amazon S3 (Frontend) |
| Application | Application Load Balancer, Amazon ECS Fargate |
| Data | Amazon RDS MySQL (Multi-AZ) |
| Monitoring | Amazon CloudWatch, Amazon SNS, AWS Budgets |

## Contents

1. [Workshop Overview](5.1-Workshop-overview/)
2. [Prerequisites](5.2-Prerequiste/)
3. [Design and Build RakiBookery Infrastructure on AWS](5.3-Infrastructure/)
4. [Deploy RakiBookery on AWS](5.4-Deployment/)
5. [Serverless and AI services](5.5-Serverless/)
6. [Testing, Operations, and Continuous Deployment](5.6-Operations/)
7. [Clean up resources](5.7-Cleanup/)