
DROP TABLE IF EXISTS amulet_restoration;
DROP TABLE IF EXISTS amulet_violations;
DROP TABLE IF EXISTS amulet_movements;
DROP TABLE IF EXISTS amulet_issues;
DROP TABLE IF EXISTS amulet_requests;
DROP TABLE IF EXISTS magic_amulets;
DROP TABLE IF EXISTS amulet_locations;
DROP TABLE IF EXISTS amulet_keepers;

CREATE TABLE amulet_keepers (
    keeper_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    position_name VARCHAR(100)
);

CREATE TABLE amulet_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100),
    security_level INT
);

CREATE TABLE magic_amulets (
    amulet_id INT PRIMARY KEY,
    name VARCHAR(150),
    magical_power INT,
    protection_level INT,
    rarity VARCHAR(50),
    location_id INT,
    keeper_id INT
);

CREATE TABLE amulet_requests (
    request_id INT PRIMARY KEY,
    amulet_id INT,
    requester_name VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE amulet_issues (
    issue_id INT PRIMARY KEY,
    amulet_id INT,
    keeper_id INT,
    issue_date DATE
);

CREATE TABLE amulet_movements (
    movement_id INT PRIMARY KEY,
    amulet_id INT,
    from_location INT,
    to_location INT,
    movement_date DATE
);

CREATE TABLE amulet_violations (
    violation_id INT PRIMARY KEY,
    amulet_id INT,
    violation_type VARCHAR(100),
    penalty VARCHAR(100)
);

CREATE TABLE amulet_restoration (
    restoration_id INT PRIMARY KEY,
    amulet_id INT,
    restoration_date DATE,
    notes TEXT
);

CREATE VIEW active_amulets AS
SELECT amulet_id,name,magical_power
FROM magic_amulets;
