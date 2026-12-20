
-- CyberGuard Security Investigation
-- Brute Force Detection

SELECT
    u.username,
    se.source_ip,
    COUNT(*) AS failed_attempts,
    MIN(se.event_time) AS first_attempt,
    MAX(se.event_time) AS last_attempt
FROM security_events se
JOIN users u
ON se.user_id = u.user_id
WHERE se.status = 'failed'
GROUP BY u.username, se.source_ip
HAVING COUNT(*) >= 5
AND MAX(se.event_time) - MIN(se.event_time)
    <= INTERVAL '10 minutes';


-- Password Spraying Investigation

SELECT
    source_ip,
    COUNT(DISTINCT user_id) AS targeted_accounts,
    COUNT(*) AS total_failed_attempts
FROM security_events
WHERE status = 'failed'
GROUP BY source_ip
HAVING COUNT(DISTINCT user_id) >= 2;


-- Successful Login After Failed Attempts

SELECT
    u.username,
    se.source_ip,
    COUNT(*) AS failed_attempts
FROM security_events se
JOIN users u
ON se.user_id = u.user_id
WHERE se.status = 'failed'
AND EXISTS (
    SELECT 1
    FROM security_events successful
    WHERE successful.user_id = se.user_id
    AND successful.status = 'success'
    AND successful.source_ip = se.source_ip
    AND successful.event_time > se.event_time
)
GROUP BY u.username, se.source_ip;
