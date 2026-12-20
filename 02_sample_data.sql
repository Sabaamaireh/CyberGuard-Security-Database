إضافة المستخدمين (users)
INSERT INTO users (username, department, is_active)
VALUES
('saba', 'IT', TRUE),
('ahmad', 'HR', TRUE),
('sara', 'Security', TRUE),
('omar', 'Finance', TRUE),
('khaled', 'IT', FALSE),
('lina', 'Security', TRUE);

 إضافة الأجهزة (devices)
INSERT INTO devices (hostname, os_name, device_type)
VALUES
('PC-IT-01', 'Windows 11', 'Workstation'),
('SRV-DB-01', 'Ubuntu Linux', 'Server'),
('LAPTOP-HR-01', 'Windows 11', 'Laptop'),
('PC-SEC-01', 'Windows 10', 'Workstation'),
('SRV-WEB-01', 'Ubuntu Linux', 'Server');

 إضافة أنواع الأحداث الأمنية (event_types)
INSERT INTO event_types
(event_name, description, default_severity)
VALUES
('Successful Login', 'User logged in successfully', 'Low'),
('Failed Login', 'User failed to log in', 'Medium'),
('Account Locked', 'User account was locked', 'High'),
('Suspicious Login', 'Suspicious login activity detected', 'High'),
('Brute Force Detection', 'Multiple failed login attempts detected', 'Critical');

 إضافة الأحداث الأمنية (security_events)
INSERT INTO security_events
(event_time, user_id, device_id, event_type_id, source_ip, status, details)
VALUES
(NOW() - INTERVAL '2 hours', 1, 1, 1, '192.168.1.10', 'success',
 'Normal successful login'),

(NOW() - INTERVAL '20 minutes', 2, 3, 2, '185.10.20.5', 'failed',
 'Failed login attempt 1'),

(NOW() - INTERVAL '19 minutes', 2, 3, 2, '185.10.20.5', 'failed',
 'Failed login attempt 2'),

(NOW() - INTERVAL '18 minutes', 2, 3, 2, '185.10.20.5', 'failed',
 'Failed login attempt 3'),

(NOW() - INTERVAL '17 minutes', 2, 3, 2, '185.10.20.5', 'failed',
 'Failed login attempt 4'),

(NOW() - INTERVAL '16 minutes', 2, 3, 2, '185.10.20.5', 'failed',
 'Failed login attempt 5'),

(NOW() - INTERVAL '15 minutes', 2, 3, 1, '185.10.20.5', 'success',
 'Successful login after multiple failures'),

(NOW() - INTERVAL '10 minutes', 3, 4, 4, '203.0.113.50', 'blocked',
 'Suspicious login attempt blocked'),

(NOW() - INTERVAL '5 minutes', 4, 5, 3, '198.51.100.20', 'blocked',
 'Account locked due to suspicious activity'),

(NOW() - INTERVAL '3 minutes', 6, 1, 1, '192.168.1.25', 'success',
 'Normal successful login');




