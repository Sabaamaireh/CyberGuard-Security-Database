
-- CyberGuard Security Database
-- Phase 1: Database Schema
-- DBMS: PostgreSQL

CREATE TABLE users (
    user_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    department VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE devices (
    device_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    hostname VARCHAR(100) NOT NULL UNIQUE,
    os_name VARCHAR(50),
    device_type VARCHAR(50)
);

CREATE TABLE event_types (
    event_type_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    default_severity VARCHAR(20)
        CHECK (default_severity IN
        ('Low', 'Medium', 'High', 'Critical'))
);

CREATE TABLE security_events (
    event_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER REFERENCES users(user_id)
        ON DELETE SET NULL,
    device_id INTEGER REFERENCES devices(device_id)
        ON DELETE SET NULL,
    event_type_id INTEGER NOT NULL
        REFERENCES event_types(event_type_id),
    source_ip INET,
    status VARCHAR(20) NOT NULL
        CHECK (status IN ('success', 'failed', 'blocked')),
    details TEXT
);
