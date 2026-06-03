
DROP TABLE IF EXISTS grimoire_restoration;
DROP TABLE IF EXISTS grimoire_violations;
DROP TABLE IF EXISTS grimoire_movements;
DROP TABLE IF EXISTS grimoire_issues;
DROP TABLE IF EXISTS grimoire_requests;
DROP TABLE IF EXISTS magic_grimoires;
DROP TABLE IF EXISTS grimoire_locations;
DROP TABLE IF EXISTS grimoire_keepers;

CREATE TABLE grimoire_keepers (
    keeper_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    position_name VARCHAR(100)
);

CREATE TABLE grimoire_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100),
    security_level INT
);

CREATE TABLE magic_grimoires (
    grimoire_id INT PRIMARY KEY,
    name VARCHAR(150),
    magical_power INT,
    spell_count INT,
    rarity VARCHAR(50),
    location_id INT,
    keeper_id INT
);

CREATE TABLE grimoire_requests (
    request_id INT PRIMARY KEY,
    grimoire_id INT,
    requester_name VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE grimoire_issues (
    issue_id INT PRIMARY KEY,
    grimoire_id INT,
    keeper_id INT,
    issue_date DATE
);

CREATE TABLE grimoire_movements (
    movement_id INT PRIMARY KEY,
    grimoire_id INT,
    from_location INT,
    to_location INT,
    movement_date DATE
);

CREATE TABLE grimoire_violations (
    violation_id INT PRIMARY KEY,
    grimoire_id INT,
    violation_type VARCHAR(100),
    penalty VARCHAR(100)
);

CREATE TABLE grimoire_restoration (
    restoration_id INT PRIMARY KEY,
    grimoire_id INT,
    restoration_date DATE,
    notes TEXT
);

CREATE VIEW active_grimoires AS
SELECT grimoire_id,name,magical_power
FROM magic_grimoires;
