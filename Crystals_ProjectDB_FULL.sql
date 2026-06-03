
DROP TABLE IF EXISTS crystal_restoration;
DROP TABLE IF EXISTS crystal_violations;
DROP TABLE IF EXISTS crystal_movements;
DROP TABLE IF EXISTS crystal_issues;
DROP TABLE IF EXISTS crystal_requests;
DROP TABLE IF EXISTS magic_crystals;
DROP TABLE IF EXISTS crystal_locations;
DROP TABLE IF EXISTS crystal_keepers;

CREATE TABLE crystal_keepers (
    keeper_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    position_name VARCHAR(100)
);

CREATE TABLE crystal_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100),
    security_level INT
);

CREATE TABLE magic_crystals (
    crystal_id INT PRIMARY KEY,
    name VARCHAR(150),
    magical_power INT,
    energy_capacity INT,
    rarity VARCHAR(50),
    location_id INT,
    keeper_id INT
);

CREATE TABLE crystal_requests (
    request_id INT PRIMARY KEY,
    crystal_id INT,
    requester_name VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE crystal_issues (
    issue_id INT PRIMARY KEY,
    crystal_id INT,
    keeper_id INT,
    issue_date DATE
);

CREATE TABLE crystal_movements (
    movement_id INT PRIMARY KEY,
    crystal_id INT,
    from_location INT,
    to_location INT,
    movement_date DATE
);

CREATE TABLE crystal_violations (
    violation_id INT PRIMARY KEY,
    crystal_id INT,
    violation_type VARCHAR(100),
    penalty VARCHAR(100)
);

CREATE TABLE crystal_restoration (
    restoration_id INT PRIMARY KEY,
    crystal_id INT,
    restoration_date DATE,
    notes TEXT
);

CREATE VIEW active_crystals AS
SELECT crystal_id,name,magical_power
FROM magic_crystals;
