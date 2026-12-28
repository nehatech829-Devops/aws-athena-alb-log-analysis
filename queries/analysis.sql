-- 1. Total requests by HTTP status code
SELECT
    elb_status_code,
    COUNT(*) AS total_requests
FROM alb_analysis.alb_logs
GROUP BY elb_status_code
ORDER BY elb_status_code;


-- 2. Top 10 requested URLs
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


-- 3. 4xx and 5xx error analysis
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


-- 4. Top 10 client IP addresses
SELECT
    client_ip,
    COUNT(*) AS total_requests
FROM alb_analysis.alb_logs
GROUP BY client_ip
ORDER BY total_requests DESC
LIMIT 10;


-- 5. Check available processing-time measurements
SELECT
    COUNT(*) AS total_requests,
    COUNT_IF(request_processing_time >= 0) AS valid_request_times,
    COUNT_IF(target_processing_time >= 0) AS valid_target_times,
    COUNT_IF(response_processing_time >= 0) AS valid_response_times
FROM alb_analysis.alb_logs;
