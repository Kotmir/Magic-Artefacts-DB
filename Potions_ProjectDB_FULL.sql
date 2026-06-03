
DROP TABLE IF EXISTS potion_restoration;
DROP TABLE IF EXISTS potion_violations;
DROP TABLE IF EXISTS potion_movements;
DROP TABLE IF EXISTS potion_issues;
DROP TABLE IF EXISTS potion_requests;
DROP TABLE IF EXISTS magic_potions;
DROP TABLE IF EXISTS potion_locations;
DROP TABLE IF EXISTS potion_keepers;

CREATE TABLE potion_keepers (
    keeper_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    position_name VARCHAR(100)
);

CREATE TABLE potion_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100),
    security_level INT
);

CREATE TABLE magic_potions (
    potion_id INT PRIMARY KEY,
    name VARCHAR(150),
    magical_power INT,
    duration_minutes INT,
    rarity VARCHAR(50),
    location_id INT,
    keeper_id INT
);

CREATE TABLE potion_requests (
    request_id INT PRIMARY KEY,
    potion_id INT,
    requester_name VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE potion_issues (
    issue_id INT PRIMARY KEY,
    potion_id INT,
    keeper_id INT,
    issue_date DATE
);

CREATE TABLE potion_movements (
    movement_id INT PRIMARY KEY,
    potion_id INT,
    from_location INT,
    to_location INT,
    movement_date DATE
);

CREATE TABLE potion_violations (
    violation_id INT PRIMARY KEY,
    potion_id INT,
    violation_type VARCHAR(100),
    penalty VARCHAR(100)
);

CREATE TABLE potion_restoration (
    restoration_id INT PRIMARY KEY,
    potion_id INT,
    restoration_date DATE,
    notes TEXT
);

CREATE VIEW active_potions AS
SELECT potion_id,name,magical_power
FROM magic_potions;
