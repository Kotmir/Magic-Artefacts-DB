
DROP TABLE IF EXISTS scroll_restoration;
DROP TABLE IF EXISTS scroll_violations;
DROP TABLE IF EXISTS scroll_movements;
DROP TABLE IF EXISTS scroll_issues;
DROP TABLE IF EXISTS scroll_requests;
DROP TABLE IF EXISTS magic_scrolls;
DROP TABLE IF EXISTS scroll_locations;
DROP TABLE IF EXISTS scroll_keepers;

CREATE TABLE scroll_keepers (
    keeper_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    position_name VARCHAR(100)
);

CREATE TABLE scroll_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100),
    security_level INT
);

CREATE TABLE magic_scrolls (
    scroll_id INT PRIMARY KEY,
    name VARCHAR(150),
    magical_power INT,
    danger_level INT,
    charges INT,
    rarity VARCHAR(50),
    location_id INT,
    keeper_id INT
);

CREATE TABLE scroll_requests (
    request_id INT PRIMARY KEY,
    scroll_id INT,
    requester_name VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE scroll_issues (
    issue_id INT PRIMARY KEY,
    scroll_id INT,
    keeper_id INT,
    issue_date DATE
);

CREATE TABLE scroll_movements (
    movement_id INT PRIMARY KEY,
    scroll_id INT,
    from_location INT,
    to_location INT,
    movement_date DATE
);

CREATE TABLE scroll_violations (
    violation_id INT PRIMARY KEY,
    scroll_id INT,
    violation_type VARCHAR(100),
    penalty VARCHAR(100)
);

CREATE TABLE scroll_restoration (
    restoration_id INT PRIMARY KEY,
    scroll_id INT,
    restoration_date DATE,
    notes TEXT
);

CREATE VIEW active_scrolls AS
SELECT scroll_id,name,magical_power
FROM magic_scrolls;
