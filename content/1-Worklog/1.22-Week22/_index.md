---
title: "Week 22 Worklog"
date: 2026-11-30
weight: 22
chapter: false
pre: " <b> 1.22. </b> "
---

### Week 22 Objectives:

* Practice the lab for familiarization.
* Add a map feature for the address update functionality in the RakiBookery project.

### Tasks completed this week:
| Day | Task | Start Date | Completion Date | Reference Material |
|:---:|---|:---:|:---:|---|
| 2 |  | 30/11/2026 | 30/11/2026 |  |
| 3 | - Practice the **Event-Driven Architecture with Amazon EventBridge** lab<br>&emsp;+ Create a Custom Event Bus and configure event filtering subscribers.<br>&emsp;+ Integrate EventBridge with Amazon SNS to send email notifications.<br>&emsp;+ Create a Python-based AWS Lambda function and configure a subscriber to route events to Lambda.<br>&emsp;+ Send test JSON events and check email notifications, CloudWatch Monitoring and CloudWatch Logs.<br>&emsp;+ Clean up resources. | 01/12/2026 | 01/12/2026 | [What is the EventBridge Custom Event Bus?](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-custom-bus-what-is.html)<br>[Subscribing to events on a Custom Event Bus](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-custom-bus-subscribers.html)<br>[Sending Lambda Event Function logs to CloudWatch Logs](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-cloudwatchlogs.html) |
| 4 |  | 02/12/2026 | 02/12/2026 |  |
| 5 | - Carry out the assigned tasks for the RakiBookery project<br>&emsp;+ Add a map feature for updating addresses on the /my-account and /checkout pages.<br>&emsp;+ Adjust the order of address results after saving. | 03/12/2026 | 03/12/2026 | [Leaflet Quick Start Guide](https://leafletjs.com/examples/quick-start/)<br>[Nominatim Reverse Geocoding API](https://nominatim.org/release-docs/latest/api/Overview/) |
| 6 |  | 04/12/2026 | 04/12/2026 |  |

### Week 22 Achievements:

&emsp;◉ Tuesday:
<br>&emsp;&emsp;○ Understood how EventBridge receives, filters, and routes events.
<br>&emsp;&emsp;○ Learned how to integrate EventBridge with SNS and Lambda.
<br>&emsp;&emsp;○ Gained experience in monitoring events and checking logs with CloudWatch.

&emsp;◉ Thursday:
<br>&emsp;&emsp;○ Completed selecting any location on the map, which will then update the address field.
<br>&emsp;&emsp;○ The field for `house number, group` must be filled in manually.