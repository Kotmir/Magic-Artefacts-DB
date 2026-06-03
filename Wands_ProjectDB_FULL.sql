
-- Wands_ProjectDB_FULL.sql
-- Полноценная БД для курсового проекта

DROP TABLE IF EXISTS maintenance;
DROP TABLE IF EXISTS violations;
DROP TABLE IF EXISTS movements;
DROP TABLE IF EXISTS issues;
DROP TABLE IF EXISTS requests;
DROP TABLE IF EXISTS magic_wands;
DROP TABLE IF EXISTS locations;
DROP TABLE IF EXISTS keepers;

CREATE TABLE keepers (
    keeper_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position_name VARCHAR(100),
    experience_years INT
);

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL,
    security_level INT,
    description TEXT
);

CREATE TABLE magic_wands (
    wand_id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    magical_power INT,
    danger_level INT,
    rarity VARCHAR(50),
    status VARCHAR(50),
    location_id INT,
    keeper_id INT,
    FOREIGN KEY (location_id) REFERENCES locations(location_id),
    FOREIGN KEY (keeper_id) REFERENCES keepers(keeper_id)
);

CREATE TABLE requests (
    request_id INT PRIMARY KEY,
    wand_id INT,
    requester_name VARCHAR(100),
    request_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (wand_id) REFERENCES magic_wands(wand_id)
);

CREATE TABLE issues (
    issue_id INT PRIMARY KEY,
    wand_id INT,
    keeper_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (wand_id) REFERENCES magic_wands(wand_id),
    FOREIGN KEY (keeper_id) REFERENCES keepers(keeper_id)
);

CREATE TABLE movements (
    movement_id INT PRIMARY KEY,
    wand_id INT,
    from_location INT,
    to_location INT,
    movement_date DATE,
    FOREIGN KEY (wand_id) REFERENCES magic_wands(wand_id)
);

CREATE TABLE violations (
    violation_id INT PRIMARY KEY,
    wand_id INT,
    violation_type VARCHAR(100),
    penalty VARCHAR(150),
    FOREIGN KEY (wand_id) REFERENCES magic_wands(wand_id)
);

CREATE TABLE maintenance (
    maintenance_id INT PRIMARY KEY,
    wand_id INT,
    service_date DATE,
    notes TEXT,
    FOREIGN KEY (wand_id) REFERENCES magic_wands(wand_id)
);

CREATE INDEX idx_wand_power ON magic_wands(magical_power);

CREATE VIEW active_wands AS
SELECT wand_id,name,magical_power,rarity
FROM magic_wands
WHERE status='Активна';

INSERT INTO keepers VALUES (1,'Хранитель 1','Магистр',3);
INSERT INTO keepers VALUES (2,'Хранитель 2','Магистр',4);
INSERT INTO keepers VALUES (3,'Хранитель 3','Магистр',5);
INSERT INTO keepers VALUES (4,'Хранитель 4','Магистр',6);
INSERT INTO keepers VALUES (5,'Хранитель 5','Магистр',7);
INSERT INTO keepers VALUES (6,'Хранитель 6','Магистр',8);
INSERT INTO keepers VALUES (7,'Хранитель 7','Магистр',9);
INSERT INTO keepers VALUES (8,'Хранитель 8','Магистр',10);
INSERT INTO keepers VALUES (9,'Хранитель 9','Магистр',11);
INSERT INTO keepers VALUES (10,'Хранитель 10','Магистр',12);
INSERT INTO locations VALUES (1,'Хранилище 1',2,'Сектор палочек');
INSERT INTO locations VALUES (2,'Хранилище 2',3,'Сектор палочек');
INSERT INTO locations VALUES (3,'Хранилище 3',4,'Сектор палочек');
INSERT INTO locations VALUES (4,'Хранилище 4',5,'Сектор палочек');
INSERT INTO locations VALUES (5,'Хранилище 5',1,'Сектор палочек');
INSERT INTO locations VALUES (6,'Хранилище 6',2,'Сектор палочек');
INSERT INTO locations VALUES (7,'Хранилище 7',3,'Сектор палочек');
INSERT INTO locations VALUES (8,'Хранилище 8',4,'Сектор палочек');
INSERT INTO locations VALUES (9,'Хранилище 9',5,'Сектор палочек');
INSERT INTO locations VALUES (10,'Хранилище 10',1,'Сектор палочек');
INSERT INTO locations VALUES (11,'Хранилище 11',2,'Сектор палочек');
INSERT INTO locations VALUES (12,'Хранилище 12',3,'Сектор палочек');
INSERT INTO locations VALUES (13,'Хранилище 13',4,'Сектор палочек');
INSERT INTO locations VALUES (14,'Хранилище 14',5,'Сектор палочек');
INSERT INTO locations VALUES (15,'Хранилище 15',1,'Сектор палочек');
INSERT INTO magic_wands VALUES (1,'Палочка Огненного Феникса',71,2,'Редкая','Активна',2,2);
INSERT INTO magic_wands VALUES (2,'Палочка Лунного Дуба',72,3,'Редкая','Активна',3,3);
INSERT INTO magic_wands VALUES (3,'Палочка Серебряного Дракона',73,4,'Редкая','Активна',4,4);
INSERT INTO magic_wands VALUES (4,'Палочка Буревого Ветра',74,5,'Редкая','Активна',5,5);
INSERT INTO magic_wands VALUES (5,'Палочка Горного Духа',75,6,'Редкая','Активна',6,6);
INSERT INTO magic_wands VALUES (6,'Палочка Изумрудного Леса',76,7,'Редкая','Активна',7,7);
INSERT INTO magic_wands VALUES (7,'Палочка Чёрного Ясеня',77,8,'Редкая','Активна',8,8);
INSERT INTO magic_wands VALUES (8,'Палочка Звёздного Света',78,9,'Редкая','Активна',9,9);
INSERT INTO magic_wands VALUES (9,'Палочка Морской Бездны',79,10,'Редкая','Активна',10,10);
INSERT INTO magic_wands VALUES (10,'Палочка Янтарной Искры',80,1,'Редкая','Активна',11,1);
INSERT INTO magic_wands VALUES (11,'Палочка Песчаной Бури',81,2,'Редкая','Активна',12,2);
INSERT INTO magic_wands VALUES (12,'Палочка Северного Сияния',82,3,'Редкая','Активна',13,3);
INSERT INTO magic_wands VALUES (13,'Палочка Теневого Ворона',83,4,'Редкая','Активна',14,4);
INSERT INTO magic_wands VALUES (14,'Палочка Кровавой Луны',84,5,'Редкая','Активна',15,5);
INSERT INTO magic_wands VALUES (15,'Палочка Солнечного Луча',85,6,'Редкая','Активна',1,6);
INSERT INTO magic_wands VALUES (16,'Палочка Ледяного Волка',86,7,'Редкая','Активна',2,7);
INSERT INTO magic_wands VALUES (17,'Палочка Громового Камня',87,8,'Редкая','Активна',3,8);
INSERT INTO magic_wands VALUES (18,'Палочка Золотого Единорога',88,9,'Редкая','Активна',4,9);
INSERT INTO magic_wands VALUES (19,'Палочка Речного Потока',89,10,'Редкая','Активна',5,10);
INSERT INTO magic_wands VALUES (20,'Палочка Магмы',90,1,'Редкая','Активна',6,1);
INSERT INTO magic_wands VALUES (21,'Палочка Лесного Хранителя',91,2,'Редкая','Активна',7,2);
INSERT INTO magic_wands VALUES (22,'Палочка Облачного Странника',92,3,'Редкая','Активна',8,3);
INSERT INTO magic_wands VALUES (23,'Палочка Морозного Сердца',93,4,'Редкая','Активна',9,4);
INSERT INTO magic_wands VALUES (24,'Палочка Алого Пламени',94,5,'Редкая','Активна',10,5);
INSERT INTO magic_wands VALUES (25,'Палочка Древнего Мудреца',95,6,'Редкая','Активна',11,6);
INSERT INTO magic_wands VALUES (26,'Палочка Серого Филина',96,7,'Редкая','Активна',12,7);
INSERT INTO magic_wands VALUES (27,'Палочка Ночного Тумана',97,8,'Редкая','Активна',13,8);
INSERT INTO magic_wands VALUES (28,'Палочка Хрустального Озера',98,9,'Редкая','Активна',14,9);
INSERT INTO magic_wands VALUES (29,'Палочка Закатного Неба',99,10,'Редкая','Активна',15,10);
INSERT INTO magic_wands VALUES (30,'Палочка Вечного Света',70,1,'Редкая','Активна',1,1);
INSERT INTO requests VALUES (1,2,'Студент 1','2026-01-02','Одобрена');
INSERT INTO requests VALUES (2,3,'Студент 2','2026-01-03','Одобрена');
INSERT INTO requests VALUES (3,4,'Студент 3','2026-01-04','Одобрена');
INSERT INTO requests VALUES (4,5,'Студент 4','2026-01-05','Одобрена');
INSERT INTO requests VALUES (5,6,'Студент 5','2026-01-06','Одобрена');
INSERT INTO requests VALUES (6,7,'Студент 6','2026-01-07','Одобрена');
INSERT INTO requests VALUES (7,8,'Студент 7','2026-01-08','Одобрена');
INSERT INTO requests VALUES (8,9,'Студент 8','2026-01-09','Одобрена');
INSERT INTO requests VALUES (9,10,'Студент 9','2026-01-10','Одобрена');
INSERT INTO requests VALUES (10,11,'Студент 10','2026-01-11','Одобрена');
INSERT INTO requests VALUES (11,12,'Студент 11','2026-01-12','Одобрена');
INSERT INTO requests VALUES (12,13,'Студент 12','2026-01-13','Одобрена');
INSERT INTO requests VALUES (13,14,'Студент 13','2026-01-14','Одобрена');
INSERT INTO requests VALUES (14,15,'Студент 14','2026-01-15','Одобрена');
INSERT INTO requests VALUES (15,16,'Студент 15','2026-01-16','Одобрена');
INSERT INTO requests VALUES (16,17,'Студент 16','2026-01-17','Одобрена');
INSERT INTO requests VALUES (17,18,'Студент 17','2026-01-18','Одобрена');
INSERT INTO requests VALUES (18,19,'Студент 18','2026-01-19','Одобрена');
INSERT INTO requests VALUES (19,20,'Студент 19','2026-01-20','Одобрена');
INSERT INTO requests VALUES (20,21,'Студент 20','2026-01-21','Одобрена');
INSERT INTO requests VALUES (21,22,'Студент 21','2026-01-22','Одобрена');
INSERT INTO requests VALUES (22,23,'Студент 22','2026-01-23','Одобрена');
INSERT INTO requests VALUES (23,24,'Студент 23','2026-01-24','Одобрена');
INSERT INTO requests VALUES (24,25,'Студент 24','2026-01-25','Одобрена');
INSERT INTO requests VALUES (25,26,'Студент 25','2026-01-26','Одобрена');
INSERT INTO requests VALUES (26,27,'Студент 26','2026-01-27','Одобрена');
INSERT INTO requests VALUES (27,28,'Студент 27','2026-01-28','Одобрена');
INSERT INTO requests VALUES (28,29,'Студент 28','2026-01-01','Одобрена');
INSERT INTO requests VALUES (29,30,'Студент 29','2026-01-02','Одобрена');
INSERT INTO requests VALUES (30,1,'Студент 30','2026-01-03','Одобрена');
INSERT INTO requests VALUES (31,2,'Студент 31','2026-01-04','Одобрена');
INSERT INTO requests VALUES (32,3,'Студент 32','2026-01-05','Одобрена');
INSERT INTO requests VALUES (33,4,'Студент 33','2026-01-06','Одобрена');
INSERT INTO requests VALUES (34,5,'Студент 34','2026-01-07','Одобрена');
INSERT INTO requests VALUES (35,6,'Студент 35','2026-01-08','Одобрена');
INSERT INTO requests VALUES (36,7,'Студент 36','2026-01-09','Одобрена');
INSERT INTO requests VALUES (37,8,'Студент 37','2026-01-10','Одобрена');
INSERT INTO requests VALUES (38,9,'Студент 38','2026-01-11','Одобрена');
INSERT INTO requests VALUES (39,10,'Студент 39','2026-01-12','Одобрена');
INSERT INTO requests VALUES (40,11,'Студент 40','2026-01-13','Одобрена');
INSERT INTO requests VALUES (41,12,'Студент 41','2026-01-14','Одобрена');
INSERT INTO requests VALUES (42,13,'Студент 42','2026-01-15','Одобрена');
INSERT INTO requests VALUES (43,14,'Студент 43','2026-01-16','Одобрена');
INSERT INTO requests VALUES (44,15,'Студент 44','2026-01-17','Одобрена');
INSERT INTO requests VALUES (45,16,'Студент 45','2026-01-18','Одобрена');
INSERT INTO requests VALUES (46,17,'Студент 46','2026-01-19','Одобрена');
INSERT INTO requests VALUES (47,18,'Студент 47','2026-01-20','Одобрена');
INSERT INTO requests VALUES (48,19,'Студент 48','2026-01-21','Одобрена');
INSERT INTO requests VALUES (49,20,'Студент 49','2026-01-22','Одобрена');
INSERT INTO requests VALUES (50,21,'Студент 50','2026-01-23','Одобрена');
INSERT INTO issues VALUES (1,2,2,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (2,3,3,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (3,4,4,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (4,5,5,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (5,6,6,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (6,7,7,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (7,8,8,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (8,9,9,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (9,10,10,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (10,11,1,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (11,12,2,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (12,13,3,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (13,14,4,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (14,15,5,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (15,16,6,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (16,17,7,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (17,18,8,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (18,19,9,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (19,20,10,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (20,21,1,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (21,22,2,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (22,23,3,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (23,24,4,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (24,25,5,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (25,26,6,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (26,27,7,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (27,28,8,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (28,29,9,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (29,30,10,'2026-02-01','2026-02-10');
INSERT INTO issues VALUES (30,1,1,'2026-02-01','2026-02-10');
INSERT INTO movements VALUES (1,2,2,3,'2026-03-01');
INSERT INTO movements VALUES (2,3,3,4,'2026-03-01');
INSERT INTO movements VALUES (3,4,4,5,'2026-03-01');
INSERT INTO movements VALUES (4,5,5,6,'2026-03-01');
INSERT INTO movements VALUES (5,6,6,7,'2026-03-01');
INSERT INTO movements VALUES (6,7,7,8,'2026-03-01');
INSERT INTO movements VALUES (7,8,8,9,'2026-03-01');
INSERT INTO movements VALUES (8,9,9,10,'2026-03-01');
INSERT INTO movements VALUES (9,10,10,11,'2026-03-01');
INSERT INTO movements VALUES (10,11,11,12,'2026-03-01');
INSERT INTO movements VALUES (11,12,12,13,'2026-03-01');
INSERT INTO movements VALUES (12,13,13,14,'2026-03-01');
INSERT INTO movements VALUES (13,14,14,15,'2026-03-01');
INSERT INTO movements VALUES (14,15,15,1,'2026-03-01');
INSERT INTO movements VALUES (15,16,1,2,'2026-03-01');
INSERT INTO movements VALUES (16,17,2,3,'2026-03-01');
INSERT INTO movements VALUES (17,18,3,4,'2026-03-01');
INSERT INTO movements VALUES (18,19,4,5,'2026-03-01');
INSERT INTO movements VALUES (19,20,5,6,'2026-03-01');
INSERT INTO movements VALUES (20,21,6,7,'2026-03-01');
INSERT INTO movements VALUES (21,22,7,8,'2026-03-01');
INSERT INTO movements VALUES (22,23,8,9,'2026-03-01');
INSERT INTO movements VALUES (23,24,9,10,'2026-03-01');
INSERT INTO movements VALUES (24,25,10,11,'2026-03-01');
INSERT INTO movements VALUES (25,26,11,12,'2026-03-01');
INSERT INTO movements VALUES (26,27,12,13,'2026-03-01');
INSERT INTO movements VALUES (27,28,13,14,'2026-03-01');
INSERT INTO movements VALUES (28,29,14,15,'2026-03-01');
INSERT INTO movements VALUES (29,30,15,1,'2026-03-01');
INSERT INTO movements VALUES (30,1,1,2,'2026-03-01');
INSERT INTO movements VALUES (31,2,2,3,'2026-03-01');
INSERT INTO movements VALUES (32,3,3,4,'2026-03-01');
INSERT INTO movements VALUES (33,4,4,5,'2026-03-01');
INSERT INTO movements VALUES (34,5,5,6,'2026-03-01');
INSERT INTO movements VALUES (35,6,6,7,'2026-03-01');
INSERT INTO movements VALUES (36,7,7,8,'2026-03-01');
INSERT INTO movements VALUES (37,8,8,9,'2026-03-01');
INSERT INTO movements VALUES (38,9,9,10,'2026-03-01');
INSERT INTO movements VALUES (39,10,10,11,'2026-03-01');
INSERT INTO movements VALUES (40,11,11,12,'2026-03-01');
INSERT INTO movements VALUES (41,12,12,13,'2026-03-01');
INSERT INTO movements VALUES (42,13,13,14,'2026-03-01');
INSERT INTO movements VALUES (43,14,14,15,'2026-03-01');
INSERT INTO movements VALUES (44,15,15,1,'2026-03-01');
INSERT INTO movements VALUES (45,16,1,2,'2026-03-01');
INSERT INTO movements VALUES (46,17,2,3,'2026-03-01');
INSERT INTO movements VALUES (47,18,3,4,'2026-03-01');
INSERT INTO movements VALUES (48,19,4,5,'2026-03-01');
INSERT INTO movements VALUES (49,20,5,6,'2026-03-01');
INSERT INTO movements VALUES (50,21,6,7,'2026-03-01');
INSERT INTO violations VALUES (1,2,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (2,3,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (3,4,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (4,5,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (5,6,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (6,7,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (7,8,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (8,9,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (9,10,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (10,11,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (11,12,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (12,13,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (13,14,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (14,15,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (15,16,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (16,17,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (17,18,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (18,19,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (19,20,'Просрочка возврата','Предупреждение');
INSERT INTO violations VALUES (20,21,'Просрочка возврата','Предупреждение');
INSERT INTO maintenance VALUES (1,2,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (2,3,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (3,4,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (4,5,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (5,6,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (6,7,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (7,8,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (8,9,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (9,10,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (10,11,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (11,12,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (12,13,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (13,14,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (14,15,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (15,16,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (16,17,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (17,18,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (18,19,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (19,20,'2026-04-01','Плановая проверка');
INSERT INTO maintenance VALUES (20,21,'2026-04-01','Плановая проверка');