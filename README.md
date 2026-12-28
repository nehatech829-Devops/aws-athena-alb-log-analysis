# AWS ALB Access Log Analysis using Amazon Athena

## Project Overview

This project demonstrates how to collect and analyze AWS Application Load Balancer (ALB) access logs using Amazon S3 and Amazon Athena.

ALB access logs are stored in an S3 bucket, and Athena is used to run SQL queries to analyze HTTP status codes, requested URLs, client IP addresses, and error responses.

## Architecture

**AWS Application Load Balancer → Amazon S3 → Amazon Athena → SQL Analysis**

## AWS Services Used

- **Amazon EC2 / ALB:** Generated and handled HTTP requests.
- **Amazon S3:** Stored ALB access logs.
- **Amazon Athena:** Queried and analyzed log data.
- **AWS CLI:** Managed AWS resources.
- **SQL:** Performed log analysis.

## Project Implementation

1. Created an S3 bucket to store ALB access logs.
2. Configured the required bucket policy for ALB log delivery.
3. Created an Application Load Balancer.
4. Enabled ALB access logging to Amazon S3.
5. Generated HTTP traffic, including successful and 404 requests.
6. Created an Athena database and table using RegexSerDe.
7. Executed SQL queries to analyze ALB logs.
8. Configured an S3 lifecycle rule to delete old logs after 30 days.
9. Deleted the ALB after completing the project to avoid ongoing charges.

---

## SQL Queries & Results

### 1. HTTP Status Code Analysis

**Objective:** Count the total number of requests for each HTTP status code.

**SQL Query:**

```sql
SELECT
    elb_status_code,
    COUNT(*) AS total_requests
FROM alb_analysis.alb_logs
GROUP BY elb_status_code
ORDER BY elb_status_code;
```

**Query Result:**

![HTTP Status Code Analysis](queries/HTTP%20Status%20Code%20Analysis.png)

---

### 2. Top 10 Requested URLs

**Objective:** Identify the most frequently requested URLs.

**SQL Query:**

```sql
SELECT
    regexp_extract(
        request,
        '^[^ ]+ https?://[^/]+([^ ]*)',
        1
    ) AS request_path,
    COUNT(*) AS total_requests
FROM alb_analysis.alb_logs
GROUP BY 1
ORDER BY total_requests DESC
LIMIT 10;
```

**Query Result:**

![Top 10 Requested URLs](queries/Top%2010%20Requested%20URLs.png)

---

### 3. 4xx and 5xx Error Analysis

**Objective:** Analyze client errors (4xx) and server errors (5xx).

**SQL Query:**

```sql
SELECT
    CASE
        WHEN elb_status_code BETWEEN 400 AND 499 THEN '4xx Client Errors'
        WHEN elb_status_code BETWEEN 500 AND 599 THEN '5xx Server Errors'
        ELSE 'Other Responses'
    END AS status_category,
    COUNT(*) AS total_requests
FROM alb_analysis.alb_logs
GROUP BY 1
ORDER BY 1;
```

**Query Result:**

![4xx and 5xx Error Analysis](queries/4xx%20and%205xx%20Error%20Analysis.png)

---

### 4. Top 10 Client IP Addresses

**Objective:** Identify client IP addresses generating the highest number of requests.

**SQL Query:**

```sql
SELECT
    client_ip,
    COUNT(*) AS total_requests
FROM alb_analysis.alb_logs
GROUP BY client_ip
ORDER BY total_requests DESC
LIMIT 10;
```

**Query Result:**

![Top Client IP Addresses](queries/Top%20Client%20IP%20Addresses.png)

---

### 5. Response Time Availability

**Objective:** Check the availability of request, target, and response processing time measurements.

**SQL Query:**

```sql
SELECT
    COUNT(*) AS total_requests,
    COUNT_IF(request_processing_time >= 0) AS valid_request_times,
    COUNT_IF(target_processing_time >= 0) AS valid_target_times,
    COUNT_IF(response_processing_time >= 0) AS valid_response_times
FROM alb_analysis.alb_logs;
```

**Query Result:**

![Response Time Availability](queries/Response%20Time%20Availability.png)

**Note:** Processing-time measurements were unavailable because the ALB used fixed responses without backend targets. Therefore, p95 response time could not be calculated.

---

## Key Findings

| Metric | Result |
|---|---:|
| Total Requests | 8 |
| HTTP 200 Responses | 7 |
| HTTP 404 Responses | 1 |
| HTTP 5xx Responses | 0 |
| Unique Client IPs | 4 |

## Cost Management

- Deleted the Application Load Balancer after project completion.
- Deleted the associated security group.
- Configured an S3 lifecycle rule to delete ALB logs after 30 days.
- Retained S3 logs and Athena resources for portfolio demonstration.

*Note: Retained S3 storage and Athena queries may still incur small charges.*

## Skills Learned

- AWS Cloud Services
- Application Load Balancer
- Amazon S3
- Amazon Athena
- SQL Query Writing
- RegexSerDe
- Log Analysis
- AWS CLI
- AWS Cost Management

## Conclusion

Successfully built an AWS log analysis project using ALB, S3, and Athena. Learned how to collect access logs, store them in S3, and analyze traffic patterns and HTTP errors using SQL queries.

**Project Repository:** [AWS ALB Access Log Analysis](https://github.com/nehatech829-Devops/aws-athena-alb-log-analysis)
