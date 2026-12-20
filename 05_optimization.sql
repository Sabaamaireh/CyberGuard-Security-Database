
-- Database Optimization

-- Create Indexes

CREATE INDEX idx_security_events_source_ip
ON security_events(source_ip);

CREATE INDEX idx_security_events_event_time
ON security_events(event_time);

CREATE INDEX idx_security_events_status
ON security_events(status);

CREATE INDEX idx_security_events_user_id
ON security_events(user_id);


-- Analyze Query Performance

EXPLAIN ANALYZE
SELECT *
FROM security_events
WHERE source_ip = '185.10.20.5';


-- Create Security Event Report View

CREATE VIEW security_event_report AS
SELECT
    se.event_id,
    se.event_time,
    u.username,
    u.department,
    d.hostname,
    d.os_name,
    se.source_ip,
    et.event_name,
    et.default_severity,
    se.status,
    se.details
FROM security_events se
LEFT JOIN users u
ON se.user_id = u.user_id
LEFT JOIN devices d
ON se.device_id = d.device_id
JOIN event_types et
ON se.event_type_id = et.event_type_id;


-- Security Summary

SELECT
    COUNT(*) AS total_events,
    COUNT(*) FILTER (
        WHERE status = 'success'
    ) AS successful_logins,
    COUNT(*) FILTER (
        WHERE status = 'failed'
    ) AS failed_logins,
    COUNT(*) FILTER (
        WHERE status = 'blocked'
    ) AS blocked_events
FROM security_events;
