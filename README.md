# AWS ALB Access Log Analysis using Amazon Athena

## Project Overview
This project demonstrates how to collect AWS Application Load Balancer
(ALB) access logs in Amazon S3 and analyze them using Amazon Athena.

## Architecture

ALB → Amazon S3 → Amazon Athena → SQL Analysis

## AWS Services Used
- Amazon EC2 Application Load Balancer
- Amazon S3
- Amazon Athena
- AWS CLI

## Key Tasks
1. Created an S3 bucket for ALB access logs.
2. Configured permissions for ALB log delivery.
3. Enabled ALB access logging.
4. Generated HTTP 200 and 404 test requests.
5. Created an Athena database and external table.
6. Used RegexSerDe to parse ALB logs.
7. Analyzed HTTP status codes, URLs and client IPs.
8. Configured a 30-day S3 lifecycle rule.
9. Cleaned up the ALB and its security group.

## Analysis Results

| Metric | Result |
|---|---:|
| Total requests | 8 |
| HTTP 200 | 7 |
| HTTP 404 | 1 |
| HTTP 5xx | 0 |
| Unique client IPs | 4 |

## Important Note
P95 response time was not measurable because the ALB
used fixed responses without backend targets.

## Cost Management
The ALB and its security group were deleted after testing.
S3 logs and Athena resources were retained for project evidence.

## Skills Learned
AWS, S3, ALB, Athena, SQL, RegexSerDe, Log Analysis,
AWS CLI and Cost Management.
