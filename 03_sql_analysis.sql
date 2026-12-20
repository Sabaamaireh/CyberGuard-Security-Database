
-- 1. Display all failed login attempts

SELECT
    u.username,
    se.source_ip,
    se.event_time,
    se.details
FROM security_events se
JOIN users u ON se.user_id = u.user_id
WHERE se.status = 'failed'
ORDER BY se.event_time DESC;


-- 2. Count failed login attempts per user

SELECT
    u.username,
    COUNT(*) AS failed_attempts
FROM security_events se
JOIN users u ON se.user_id = u.user_id
WHERE se.status = 'failed'
GROUP BY u.username
ORDER BY failed_attempts DESC;


-- 3. Identify IP addresses with failed attempts

SELECT
    source_ip,
    COUNT(*) AS failed_attempts
FROM security_events
WHERE status = 'failed'
GROUP BY source_ip
ORDER BY failed_attempts DESC;


-- 4. Count events by severity

SELECT
    et.default_severity,
    COUNT(*) AS total_events
FROM security_events se
JOIN event_types et
ON se.event_type_id = et.event_type_id
GROUP BY et.default_severity
ORDER BY total_events DESC;


-- 5. Display high and critical events

SELECT
    u.username,
    se.source_ip,
    et.event_name,
    et.default_severity,
    se.details
FROM security_events se
JOIN users u ON se.user_id = u.user_id
JOIN event_types et
ON se.event_type_id = et.event_type_id
WHERE et.default_severity IN ('High', 'Critical')
ORDER BY se.event_time DESC;
