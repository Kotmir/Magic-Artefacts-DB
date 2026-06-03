-- MagicAcademy_FULL.sql
CREATE DATABASE IF NOT EXISTS magic_academy;
USE magic_academy;

CREATE TABLE artifact_categories (
 category_id INT PRIMARY KEY,
 category_name VARCHAR(100) NOT NULL
);

CREATE TABLE locations (
 location_id INT PRIMARY KEY,
 location_name VARCHAR(150),
 location_type VARCHAR(100),
 floor_number INT,
 description TEXT
);

CREATE TABLE keepers (
 keeper_id INT PRIMARY KEY,
 first_name VARCHAR(100),
 last_name VARCHAR(100),
 position VARCHAR(100),
 hire_date DATE,
 phone VARCHAR(30),
 email VARCHAR(150)
);

CREATE TABLE users (
 user_id INT PRIMARY KEY,
 first_name VARCHAR(100),
 last_name VARCHAR(100),
 role VARCHAR(50),
 faculty VARCHAR(100),
 course_number INT,
 email VARCHAR(150)
);

CREATE TABLE artifacts (
 artifact_id INT PRIMARY KEY,
 name VARCHAR(200),
 category_id INT,
 danger_level INT,
 magical_power INT,
 wear_level INT,
 energy_level INT,
 status VARCHAR(50),
 location_id INT,
 keeper_id INT
);

CREATE TABLE requests (
 request_id INT PRIMARY KEY,
 user_id INT,
 artifact_id INT,
 request_date DATE,
 purpose VARCHAR(255),
 start_date DATE,
 end_date DATE,
 dean_permission BOOLEAN,
 status VARCHAR(50)
);

CREATE TABLE issued_artifacts (
 issue_id INT PRIMARY KEY,
 request_id INT,
 artifact_id INT,
 issued_by_keeper_id INT,
 issue_date DATE,
 return_date DATE,
 actual_return_date DATE,
 condition_before VARCHAR(255),
 condition_after VARCHAR(255)
);

CREATE TABLE artifact_movements (
 movement_id INT PRIMARY KEY,
 artifact_id INT,
 from_location_id INT,
 to_location_id INT,
 sender_keeper_id INT,
 receiver_keeper_id INT,
 movement_date DATE,
 reason VARCHAR(255)
);

CREATE TABLE violations (
 violation_id INT PRIMARY KEY,
 user_id INT,
 artifact_id INT,
 violation_date DATE,
 violation_type VARCHAR(100),
 description TEXT,
 penalty VARCHAR(255)
);

CREATE TABLE energy_restoration (
 restoration_id INT PRIMARY KEY,
 artifact_id INT,
 restoration_date DATE,
 energy_before INT,
 energy_after INT,
 performed_by_keeper_id INT,
 notes TEXT
);

INSERT INTO artifact_categories VALUES
(1,'Волшебная палочка'),
(2,'Зелье'),
(3,'Свиток'),
(4,'Амулет'),
(5,'Кристалл'),
(6,'Гримуар');

INSERT INTO locations VALUES (1,'Локация 1','Хранилище',2,'Место хранения артефактов');
INSERT INTO locations VALUES (2,'Локация 2','Хранилище',3,'Место хранения артефактов');
INSERT INTO locations VALUES (3,'Локация 3','Хранилище',4,'Место хранения артефактов');
INSERT INTO locations VALUES (4,'Локация 4','Хранилище',5,'Место хранения артефактов');
INSERT INTO locations VALUES (5,'Локация 5','Хранилище',1,'Место хранения артефактов');
INSERT INTO locations VALUES (6,'Локация 6','Хранилище',2,'Место хранения артефактов');
INSERT INTO locations VALUES (7,'Локация 7','Хранилище',3,'Место хранения артефактов');
INSERT INTO locations VALUES (8,'Локация 8','Хранилище',4,'Место хранения артефактов');
INSERT INTO locations VALUES (9,'Локация 9','Хранилище',5,'Место хранения артефактов');
INSERT INTO locations VALUES (10,'Локация 10','Хранилище',1,'Место хранения артефактов');
INSERT INTO locations VALUES (11,'Локация 11','Хранилище',2,'Место хранения артефактов');
INSERT INTO locations VALUES (12,'Локация 12','Хранилище',3,'Место хранения артефактов');
INSERT INTO locations VALUES (13,'Локация 13','Хранилище',4,'Место хранения артефактов');
INSERT INTO locations VALUES (14,'Локация 14','Хранилище',5,'Место хранения артефактов');
INSERT INTO locations VALUES (15,'Локация 15','Хранилище',1,'Место хранения артефактов');
INSERT INTO keepers VALUES (1,'Хранитель1','Фамилия1','Магистр','2024-01-02','+7000001','keeper1@academy.magic');
INSERT INTO keepers VALUES (2,'Хранитель2','Фамилия2','Магистр','2024-01-03','+7000002','keeper2@academy.magic');
INSERT INTO keepers VALUES (3,'Хранитель3','Фамилия3','Магистр','2024-01-04','+7000003','keeper3@academy.magic');
INSERT INTO keepers VALUES (4,'Хранитель4','Фамилия4','Магистр','2024-01-05','+7000004','keeper4@academy.magic');
INSERT INTO keepers VALUES (5,'Хранитель5','Фамилия5','Магистр','2024-01-06','+7000005','keeper5@academy.magic');
INSERT INTO keepers VALUES (6,'Хранитель6','Фамилия6','Магистр','2024-01-07','+7000006','keeper6@academy.magic');
INSERT INTO keepers VALUES (7,'Хранитель7','Фамилия7','Магистр','2024-01-08','+7000007','keeper7@academy.magic');
INSERT INTO keepers VALUES (8,'Хранитель8','Фамилия8','Магистр','2024-01-09','+7000008','keeper8@academy.magic');
INSERT INTO keepers VALUES (9,'Хранитель9','Фамилия9','Магистр','2024-01-10','+7000009','keeper9@academy.magic');
INSERT INTO keepers VALUES (10,'Хранитель10','Фамилия10','Магистр','2024-01-11','+70000010','keeper10@academy.magic');
INSERT INTO users VALUES (1,'Имя1','Фамилия1','Студент','Факультет Магии',2,'user1@academy.magic');
INSERT INTO users VALUES (2,'Имя2','Фамилия2','Студент','Факультет Магии',3,'user2@academy.magic');
INSERT INTO users VALUES (3,'Имя3','Фамилия3','Студент','Факультет Магии',4,'user3@academy.magic');
INSERT INTO users VALUES (4,'Имя4','Фамилия4','Студент','Факультет Магии',5,'user4@academy.magic');
INSERT INTO users VALUES (5,'Имя5','Фамилия5','Студент','Факультет Магии',1,'user5@academy.magic');
INSERT INTO users VALUES (6,'Имя6','Фамилия6','Студент','Факультет Магии',2,'user6@academy.magic');
INSERT INTO users VALUES (7,'Имя7','Фамилия7','Студент','Факультет Магии',3,'user7@academy.magic');
INSERT INTO users VALUES (8,'Имя8','Фамилия8','Студент','Факультет Магии',4,'user8@academy.magic');
INSERT INTO users VALUES (9,'Имя9','Фамилия9','Студент','Факультет Магии',5,'user9@academy.magic');
INSERT INTO users VALUES (10,'Имя10','Фамилия10','Студент','Факультет Магии',1,'user10@academy.magic');
INSERT INTO users VALUES (11,'Имя11','Фамилия11','Студент','Факультет Магии',2,'user11@academy.magic');
INSERT INTO users VALUES (12,'Имя12','Фамилия12','Студент','Факультет Магии',3,'user12@academy.magic');
INSERT INTO users VALUES (13,'Имя13','Фамилия13','Студент','Факультет Магии',4,'user13@academy.magic');
INSERT INTO users VALUES (14,'Имя14','Фамилия14','Студент','Факультет Магии',5,'user14@academy.magic');
INSERT INTO users VALUES (15,'Имя15','Фамилия15','Студент','Факультет Магии',1,'user15@academy.magic');
INSERT INTO users VALUES (16,'Имя16','Фамилия16','Студент','Факультет Магии',2,'user16@academy.magic');
INSERT INTO users VALUES (17,'Имя17','Фамилия17','Студент','Факультет Магии',3,'user17@academy.magic');
INSERT INTO users VALUES (18,'Имя18','Фамилия18','Студент','Факультет Магии',4,'user18@academy.magic');
INSERT INTO users VALUES (19,'Имя19','Фамилия19','Студент','Факультет Магии',5,'user19@academy.magic');
INSERT INTO users VALUES (20,'Имя20','Фамилия20','Студент','Факультет Магии',1,'user20@academy.magic');
INSERT INTO users VALUES (21,'Имя21','Фамилия21','Преподаватель','Факультет Магии',2,'user21@academy.magic');
INSERT INTO users VALUES (22,'Имя22','Фамилия22','Преподаватель','Факультет Магии',3,'user22@academy.magic');
INSERT INTO users VALUES (23,'Имя23','Фамилия23','Преподаватель','Факультет Магии',4,'user23@academy.magic');
INSERT INTO users VALUES (24,'Имя24','Фамилия24','Преподаватель','Факультет Магии',5,'user24@academy.magic');
INSERT INTO users VALUES (25,'Имя25','Фамилия25','Преподаватель','Факультет Магии',1,'user25@academy.magic');
INSERT INTO users VALUES (26,'Имя26','Фамилия26','Преподаватель','Факультет Магии',2,'user26@academy.magic');
INSERT INTO users VALUES (27,'Имя27','Фамилия27','Преподаватель','Факультет Магии',3,'user27@academy.magic');
INSERT INTO users VALUES (28,'Имя28','Фамилия28','Преподаватель','Факультет Магии',4,'user28@academy.magic');
INSERT INTO users VALUES (29,'Имя29','Фамилия29','Преподаватель','Факультет Магии',5,'user29@academy.magic');
INSERT INTO users VALUES (30,'Имя30','Фамилия30','Преподаватель','Факультет Магии',1,'user30@academy.magic');
INSERT INTO artifacts VALUES (1,'Палочка 1',1,2,61,1,71,'Активен',2,2);
INSERT INTO artifacts VALUES (2,'Палочка 2',1,3,62,2,72,'Активен',3,3);
INSERT INTO artifacts VALUES (3,'Палочка 3',1,4,63,3,73,'Активен',4,4);
INSERT INTO artifacts VALUES (4,'Палочка 4',1,5,64,4,74,'Активен',5,5);
INSERT INTO artifacts VALUES (5,'Палочка 5',1,6,65,5,75,'Активен',6,6);
INSERT INTO artifacts VALUES (6,'Палочка 6',1,7,66,6,76,'Активен',7,7);
INSERT INTO artifacts VALUES (7,'Палочка 7',1,8,67,7,77,'Активен',8,8);
INSERT INTO artifacts VALUES (8,'Палочка 8',1,9,68,8,78,'Активен',9,9);
INSERT INTO artifacts VALUES (9,'Палочка 9',1,10,69,9,79,'Активен',10,10);
INSERT INTO artifacts VALUES (10,'Палочка 10',1,1,70,10,80,'Активен',11,1);
INSERT INTO artifacts VALUES (11,'Палочка 11',1,2,71,11,81,'Активен',12,2);
INSERT INTO artifacts VALUES (12,'Палочка 12',1,3,72,12,82,'Активен',13,3);
INSERT INTO artifacts VALUES (13,'Палочка 13',1,4,73,13,83,'Активен',14,4);
INSERT INTO artifacts VALUES (14,'Палочка 14',1,5,74,14,84,'Активен',15,5);
INSERT INTO artifacts VALUES (15,'Палочка 15',1,6,75,15,85,'Активен',1,6);
INSERT INTO artifacts VALUES (16,'Палочка 16',1,7,76,16,86,'Активен',2,7);
INSERT INTO artifacts VALUES (17,'Палочка 17',1,8,77,17,87,'Активен',3,8);
INSERT INTO artifacts VALUES (18,'Палочка 18',1,9,78,18,88,'Активен',4,9);
INSERT INTO artifacts VALUES (19,'Палочка 19',1,10,79,19,89,'Активен',5,10);
INSERT INTO artifacts VALUES (20,'Палочка 20',1,1,80,20,90,'Активен',6,1);
INSERT INTO artifacts VALUES (21,'Палочка 21',1,2,81,21,91,'Активен',7,2);
INSERT INTO artifacts VALUES (22,'Палочка 22',1,3,82,22,92,'Активен',8,3);
INSERT INTO artifacts VALUES (23,'Палочка 23',1,4,83,23,93,'Активен',9,4);
INSERT INTO artifacts VALUES (24,'Палочка 24',1,5,84,24,94,'Активен',10,5);
INSERT INTO artifacts VALUES (25,'Палочка 25',1,6,85,25,95,'Активен',11,6);
INSERT INTO artifacts VALUES (26,'Палочка 26',1,7,86,26,96,'Активен',12,7);
INSERT INTO artifacts VALUES (27,'Палочка 27',1,8,87,27,97,'Активен',13,8);
INSERT INTO artifacts VALUES (28,'Палочка 28',1,9,88,28,98,'Активен',14,9);
INSERT INTO artifacts VALUES (29,'Палочка 29',1,10,89,29,99,'Активен',15,10);
INSERT INTO artifacts VALUES (30,'Палочка 30',1,1,90,0,70,'Активен',1,1);
INSERT INTO artifacts VALUES (31,'Зелье 1',2,2,91,1,71,'Активен',2,2);
INSERT INTO artifacts VALUES (32,'Зелье 2',2,3,92,2,72,'Активен',3,3);
INSERT INTO artifacts VALUES (33,'Зелье 3',2,4,93,3,73,'Активен',4,4);
INSERT INTO artifacts VALUES (34,'Зелье 4',2,5,94,4,74,'Активен',5,5);
INSERT INTO artifacts VALUES (35,'Зелье 5',2,6,95,5,75,'Активен',6,6);
INSERT INTO artifacts VALUES (36,'Зелье 6',2,7,96,6,76,'Активен',7,7);
INSERT INTO artifacts VALUES (37,'Зелье 7',2,8,97,7,77,'Активен',8,8);
INSERT INTO artifacts VALUES (38,'Зелье 8',2,9,98,8,78,'Активен',9,9);
INSERT INTO artifacts VALUES (39,'Зелье 9',2,10,99,9,79,'Активен',10,10);
INSERT INTO artifacts VALUES (40,'Зелье 10',2,1,100,10,80,'Активен',11,1);
INSERT INTO artifacts VALUES (41,'Зелье 11',2,2,60,11,81,'Активен',12,2);
INSERT INTO artifacts VALUES (42,'Зелье 12',2,3,61,12,82,'Активен',13,3);
INSERT INTO artifacts VALUES (43,'Зелье 13',2,4,62,13,83,'Активен',14,4);
INSERT INTO artifacts VALUES (44,'Зелье 14',2,5,63,14,84,'Активен',15,5);
INSERT INTO artifacts VALUES (45,'Зелье 15',2,6,64,15,85,'Активен',1,6);
INSERT INTO artifacts VALUES (46,'Зелье 16',2,7,65,16,86,'Активен',2,7);
INSERT INTO artifacts VALUES (47,'Зелье 17',2,8,66,17,87,'Активен',3,8);
INSERT INTO artifacts VALUES (48,'Зелье 18',2,9,67,18,88,'Активен',4,9);
INSERT INTO artifacts VALUES (49,'Зелье 19',2,10,68,19,89,'Активен',5,10);
INSERT INTO artifacts VALUES (50,'Зелье 20',2,1,69,20,90,'Активен',6,1);
INSERT INTO artifacts VALUES (51,'Зелье 21',2,2,70,21,91,'Активен',7,2);
INSERT INTO artifacts VALUES (52,'Зелье 22',2,3,71,22,92,'Активен',8,3);
INSERT INTO artifacts VALUES (53,'Зелье 23',2,4,72,23,93,'Активен',9,4);
INSERT INTO artifacts VALUES (54,'Зелье 24',2,5,73,24,94,'Активен',10,5);
INSERT INTO artifacts VALUES (55,'Зелье 25',2,6,74,25,95,'Активен',11,6);
INSERT INTO artifacts VALUES (56,'Зелье 26',2,7,75,26,96,'Активен',12,7);
INSERT INTO artifacts VALUES (57,'Зелье 27',2,8,76,27,97,'Активен',13,8);
INSERT INTO artifacts VALUES (58,'Зелье 28',2,9,77,28,98,'Активен',14,9);
INSERT INTO artifacts VALUES (59,'Зелье 29',2,10,78,29,99,'Активен',15,10);
INSERT INTO artifacts VALUES (60,'Зелье 30',2,1,79,0,70,'Активен',1,1);
INSERT INTO artifacts VALUES (61,'Свиток 1',3,2,80,1,71,'Активен',2,2);
INSERT INTO artifacts VALUES (62,'Свиток 2',3,3,81,2,72,'Активен',3,3);
INSERT INTO artifacts VALUES (63,'Свиток 3',3,4,82,3,73,'Активен',4,4);
INSERT INTO artifacts VALUES (64,'Свиток 4',3,5,83,4,74,'Активен',5,5);
INSERT INTO artifacts VALUES (65,'Свиток 5',3,6,84,5,75,'Активен',6,6);
INSERT INTO artifacts VALUES (66,'Свиток 6',3,7,85,6,76,'Активен',7,7);
INSERT INTO artifacts VALUES (67,'Свиток 7',3,8,86,7,77,'Активен',8,8);
INSERT INTO artifacts VALUES (68,'Свиток 8',3,9,87,8,78,'Активен',9,9);
INSERT INTO artifacts VALUES (69,'Свиток 9',3,10,88,9,79,'Активен',10,10);
INSERT INTO artifacts VALUES (70,'Свиток 10',3,1,89,10,80,'Активен',11,1);
INSERT INTO artifacts VALUES (71,'Свиток 11',3,2,90,11,81,'Активен',12,2);
INSERT INTO artifacts VALUES (72,'Свиток 12',3,3,91,12,82,'Активен',13,3);
INSERT INTO artifacts VALUES (73,'Свиток 13',3,4,92,13,83,'Активен',14,4);
INSERT INTO artifacts VALUES (74,'Свиток 14',3,5,93,14,84,'Активен',15,5);
INSERT INTO artifacts VALUES (75,'Свиток 15',3,6,94,15,85,'Активен',1,6);
INSERT INTO artifacts VALUES (76,'Свиток 16',3,7,95,16,86,'Активен',2,7);
INSERT INTO artifacts VALUES (77,'Свиток 17',3,8,96,17,87,'Активен',3,8);
INSERT INTO artifacts VALUES (78,'Свиток 18',3,9,97,18,88,'Активен',4,9);
INSERT INTO artifacts VALUES (79,'Свиток 19',3,10,98,19,89,'Активен',5,10);
INSERT INTO artifacts VALUES (80,'Свиток 20',3,1,99,20,90,'Активен',6,1);
INSERT INTO artifacts VALUES (81,'Свиток 21',3,2,100,21,91,'Активен',7,2);
INSERT INTO artifacts VALUES (82,'Свиток 22',3,3,60,22,92,'Активен',8,3);
INSERT INTO artifacts VALUES (83,'Свиток 23',3,4,61,23,93,'Активен',9,4);
INSERT INTO artifacts VALUES (84,'Свиток 24',3,5,62,24,94,'Активен',10,5);
INSERT INTO artifacts VALUES (85,'Свиток 25',3,6,63,25,95,'Активен',11,6);
INSERT INTO artifacts VALUES (86,'Свиток 26',3,7,64,26,96,'Активен',12,7);
INSERT INTO artifacts VALUES (87,'Свиток 27',3,8,65,27,97,'Активен',13,8);
INSERT INTO artifacts VALUES (88,'Свиток 28',3,9,66,28,98,'Активен',14,9);
INSERT INTO artifacts VALUES (89,'Свиток 29',3,10,67,29,99,'Активен',15,10);
INSERT INTO artifacts VALUES (90,'Свиток 30',3,1,68,0,70,'Активен',1,1);
INSERT INTO artifacts VALUES (91,'Амулет 1',4,2,69,1,71,'Активен',2,2);
INSERT INTO artifacts VALUES (92,'Амулет 2',4,3,70,2,72,'Активен',3,3);
INSERT INTO artifacts VALUES (93,'Амулет 3',4,4,71,3,73,'Активен',4,4);
INSERT INTO artifacts VALUES (94,'Амулет 4',4,5,72,4,74,'Активен',5,5);
INSERT INTO artifacts VALUES (95,'Амулет 5',4,6,73,5,75,'Активен',6,6);
INSERT INTO artifacts VALUES (96,'Амулет 6',4,7,74,6,76,'Активен',7,7);
INSERT INTO artifacts VALUES (97,'Амулет 7',4,8,75,7,77,'Активен',8,8);
INSERT INTO artifacts VALUES (98,'Амулет 8',4,9,76,8,78,'Активен',9,9);
INSERT INTO artifacts VALUES (99,'Амулет 9',4,10,77,9,79,'Активен',10,10);
INSERT INTO artifacts VALUES (100,'Амулет 10',4,1,78,10,80,'Активен',11,1);
INSERT INTO artifacts VALUES (101,'Амулет 11',4,2,79,11,81,'Активен',12,2);
INSERT INTO artifacts VALUES (102,'Амулет 12',4,3,80,12,82,'Активен',13,3);
INSERT INTO artifacts VALUES (103,'Амулет 13',4,4,81,13,83,'Активен',14,4);
INSERT INTO artifacts VALUES (104,'Амулет 14',4,5,82,14,84,'Активен',15,5);
INSERT INTO artifacts VALUES (105,'Амулет 15',4,6,83,15,85,'Активен',1,6);
INSERT INTO artifacts VALUES (106,'Амулет 16',4,7,84,16,86,'Активен',2,7);
INSERT INTO artifacts VALUES (107,'Амулет 17',4,8,85,17,87,'Активен',3,8);
INSERT INTO artifacts VALUES (108,'Амулет 18',4,9,86,18,88,'Активен',4,9);
INSERT INTO artifacts VALUES (109,'Амулет 19',4,10,87,19,89,'Активен',5,10);
INSERT INTO artifacts VALUES (110,'Амулет 20',4,1,88,20,90,'Активен',6,1);
INSERT INTO artifacts VALUES (111,'Амулет 21',4,2,89,21,91,'Активен',7,2);
INSERT INTO artifacts VALUES (112,'Амулет 22',4,3,90,22,92,'Активен',8,3);
INSERT INTO artifacts VALUES (113,'Амулет 23',4,4,91,23,93,'Активен',9,4);
INSERT INTO artifacts VALUES (114,'Амулет 24',4,5,92,24,94,'Активен',10,5);
INSERT INTO artifacts VALUES (115,'Амулет 25',4,6,93,25,95,'Активен',11,6);
INSERT INTO artifacts VALUES (116,'Амулет 26',4,7,94,26,96,'Активен',12,7);
INSERT INTO artifacts VALUES (117,'Амулет 27',4,8,95,27,97,'Активен',13,8);
INSERT INTO artifacts VALUES (118,'Амулет 28',4,9,96,28,98,'Активен',14,9);
INSERT INTO artifacts VALUES (119,'Амулет 29',4,10,97,29,99,'Активен',15,10);
INSERT INTO artifacts VALUES (120,'Амулет 30',4,1,98,0,70,'Активен',1,1);
INSERT INTO artifacts VALUES (121,'Кристалл 1',5,2,99,1,71,'Активен',2,2);
INSERT INTO artifacts VALUES (122,'Кристалл 2',5,3,100,2,72,'Активен',3,3);
INSERT INTO artifacts VALUES (123,'Кристалл 3',5,4,60,3,73,'Активен',4,4);
INSERT INTO artifacts VALUES (124,'Кристалл 4',5,5,61,4,74,'Активен',5,5);
INSERT INTO artifacts VALUES (125,'Кристалл 5',5,6,62,5,75,'Активен',6,6);
INSERT INTO artifacts VALUES (126,'Кристалл 6',5,7,63,6,76,'Активен',7,7);
INSERT INTO artifacts VALUES (127,'Кристалл 7',5,8,64,7,77,'Активен',8,8);
INSERT INTO artifacts VALUES (128,'Кристалл 8',5,9,65,8,78,'Активен',9,9);
INSERT INTO artifacts VALUES (129,'Кристалл 9',5,10,66,9,79,'Активен',10,10);
INSERT INTO artifacts VALUES (130,'Кристалл 10',5,1,67,10,80,'Активен',11,1);
INSERT INTO artifacts VALUES (131,'Кристалл 11',5,2,68,11,81,'Активен',12,2);
INSERT INTO artifacts VALUES (132,'Кристалл 12',5,3,69,12,82,'Активен',13,3);
INSERT INTO artifacts VALUES (133,'Кристалл 13',5,4,70,13,83,'Активен',14,4);
INSERT INTO artifacts VALUES (134,'Кристалл 14',5,5,71,14,84,'Активен',15,5);
INSERT INTO artifacts VALUES (135,'Кристалл 15',5,6,72,15,85,'Активен',1,6);
INSERT INTO artifacts VALUES (136,'Кристалл 16',5,7,73,16,86,'Активен',2,7);
INSERT INTO artifacts VALUES (137,'Кристалл 17',5,8,74,17,87,'Активен',3,8);
INSERT INTO artifacts VALUES (138,'Кристалл 18',5,9,75,18,88,'Активен',4,9);
INSERT INTO artifacts VALUES (139,'Кристалл 19',5,10,76,19,89,'Активен',5,10);
INSERT INTO artifacts VALUES (140,'Кристалл 20',5,1,77,20,90,'Активен',6,1);
INSERT INTO artifacts VALUES (141,'Кристалл 21',5,2,78,21,91,'Активен',7,2);
INSERT INTO artifacts VALUES (142,'Кристалл 22',5,3,79,22,92,'Активен',8,3);
INSERT INTO artifacts VALUES (143,'Кристалл 23',5,4,80,23,93,'Активен',9,4);
INSERT INTO artifacts VALUES (144,'Кристалл 24',5,5,81,24,94,'Активен',10,5);
INSERT INTO artifacts VALUES (145,'Кристалл 25',5,6,82,25,95,'Активен',11,6);
INSERT INTO artifacts VALUES (146,'Кристалл 26',5,7,83,26,96,'Активен',12,7);
INSERT INTO artifacts VALUES (147,'Кристалл 27',5,8,84,27,97,'Активен',13,8);
INSERT INTO artifacts VALUES (148,'Кристалл 28',5,9,85,28,98,'Активен',14,9);
INSERT INTO artifacts VALUES (149,'Кристалл 29',5,10,86,29,99,'Активен',15,10);
INSERT INTO artifacts VALUES (150,'Кристалл 30',5,1,87,0,70,'Активен',1,1);
INSERT INTO artifacts VALUES (151,'Гримуар 1',6,2,88,1,71,'Активен',2,2);
INSERT INTO artifacts VALUES (152,'Гримуар 2',6,3,89,2,72,'Активен',3,3);
INSERT INTO artifacts VALUES (153,'Гримуар 3',6,4,90,3,73,'Активен',4,4);
INSERT INTO artifacts VALUES (154,'Гримуар 4',6,5,91,4,74,'Активен',5,5);
INSERT INTO artifacts VALUES (155,'Гримуар 5',6,6,92,5,75,'Активен',6,6);
INSERT INTO artifacts VALUES (156,'Гримуар 6',6,7,93,6,76,'Активен',7,7);
INSERT INTO artifacts VALUES (157,'Гримуар 7',6,8,94,7,77,'Активен',8,8);
INSERT INTO artifacts VALUES (158,'Гримуар 8',6,9,95,8,78,'Активен',9,9);
INSERT INTO artifacts VALUES (159,'Гримуар 9',6,10,96,9,79,'Активен',10,10);
INSERT INTO artifacts VALUES (160,'Гримуар 10',6,1,97,10,80,'Активен',11,1);
INSERT INTO artifacts VALUES (161,'Гримуар 11',6,2,98,11,81,'Активен',12,2);
INSERT INTO artifacts VALUES (162,'Гримуар 12',6,3,99,12,82,'Активен',13,3);
INSERT INTO artifacts VALUES (163,'Гримуар 13',6,4,100,13,83,'Активен',14,4);
INSERT INTO artifacts VALUES (164,'Гримуар 14',6,5,60,14,84,'Активен',15,5);
INSERT INTO artifacts VALUES (165,'Гримуар 15',6,6,61,15,85,'Активен',1,6);
INSERT INTO artifacts VALUES (166,'Гримуар 16',6,7,62,16,86,'Активен',2,7);
INSERT INTO artifacts VALUES (167,'Гримуар 17',6,8,63,17,87,'Активен',3,8);
INSERT INTO artifacts VALUES (168,'Гримуар 18',6,9,64,18,88,'Активен',4,9);
INSERT INTO artifacts VALUES (169,'Гримуар 19',6,10,65,19,89,'Активен',5,10);
INSERT INTO artifacts VALUES (170,'Гримуар 20',6,1,66,20,90,'Активен',6,1);
INSERT INTO artifacts VALUES (171,'Гримуар 21',6,2,67,21,91,'Активен',7,2);
INSERT INTO artifacts VALUES (172,'Гримуар 22',6,3,68,22,92,'Активен',8,3);
INSERT INTO artifacts VALUES (173,'Гримуар 23',6,4,69,23,93,'Активен',9,4);
INSERT INTO artifacts VALUES (174,'Гримуар 24',6,5,70,24,94,'Активен',10,5);
INSERT INTO artifacts VALUES (175,'Гримуар 25',6,6,71,25,95,'Активен',11,6);
INSERT INTO artifacts VALUES (176,'Гримуар 26',6,7,72,26,96,'Активен',12,7);
INSERT INTO artifacts VALUES (177,'Гримуар 27',6,8,73,27,97,'Активен',13,8);
INSERT INTO artifacts VALUES (178,'Гримуар 28',6,9,74,28,98,'Активен',14,9);
INSERT INTO artifacts VALUES (179,'Гримуар 29',6,10,75,29,99,'Активен',15,10);
INSERT INTO artifacts VALUES (180,'Гримуар 30',6,1,76,0,70,'Активен',1,1);
INSERT INTO requests VALUES (1,2,2,'2026-01-02','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (2,3,3,'2026-01-03','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (3,4,4,'2026-01-04','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (4,5,5,'2026-01-05','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (5,6,6,'2026-01-06','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (6,7,7,'2026-01-07','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (7,8,8,'2026-01-08','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (8,9,9,'2026-01-09','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (9,10,10,'2026-01-10','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (10,11,11,'2026-01-11','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (11,12,12,'2026-01-12','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (12,13,13,'2026-01-13','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (13,14,14,'2026-01-14','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (14,15,15,'2026-01-15','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (15,16,16,'2026-01-16','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (16,17,17,'2026-01-17','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (17,18,18,'2026-01-18','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (18,19,19,'2026-01-19','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (19,20,20,'2026-01-20','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (20,21,21,'2026-01-21','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (21,22,22,'2026-01-22','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (22,23,23,'2026-01-23','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (23,24,24,'2026-01-24','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (24,25,25,'2026-01-25','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (25,26,26,'2026-01-26','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (26,27,27,'2026-01-27','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (27,28,28,'2026-01-28','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (28,29,29,'2026-01-01','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (29,30,30,'2026-01-02','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (30,1,31,'2026-01-03','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (31,2,32,'2026-01-04','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (32,3,33,'2026-01-05','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (33,4,34,'2026-01-06','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (34,5,35,'2026-01-07','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (35,6,36,'2026-01-08','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (36,7,37,'2026-01-09','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (37,8,38,'2026-01-10','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (38,9,39,'2026-01-11','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (39,10,40,'2026-01-12','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (40,11,41,'2026-01-13','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (41,12,42,'2026-01-14','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (42,13,43,'2026-01-15','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (43,14,44,'2026-01-16','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (44,15,45,'2026-01-17','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (45,16,46,'2026-01-18','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (46,17,47,'2026-01-19','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (47,18,48,'2026-01-20','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (48,19,49,'2026-01-21','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (49,20,50,'2026-01-22','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO requests VALUES (50,21,51,'2026-01-23','Практика','2026-02-01','2026-02-10',1,'Одобрена');
INSERT INTO issued_artifacts VALUES (1,1,2,2,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (2,2,3,3,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (3,3,4,4,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (4,4,5,5,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (5,5,6,6,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (6,6,7,7,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (7,7,8,8,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (8,8,9,9,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (9,9,10,10,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (10,10,11,1,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (11,11,12,2,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (12,12,13,3,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (13,13,14,4,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (14,14,15,5,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (15,15,16,6,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (16,16,17,7,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (17,17,18,8,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (18,18,19,9,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (19,19,20,10,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (20,20,21,1,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (21,21,22,2,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (22,22,23,3,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (23,23,24,4,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (24,24,25,5,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (25,25,26,6,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (26,26,27,7,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (27,27,28,8,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (28,28,29,9,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (29,29,30,10,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO issued_artifacts VALUES (30,30,31,1,'2026-02-01','2026-02-10','2026-02-09','Исправен','Исправен');
INSERT INTO artifact_movements VALUES (1,2,2,3,2,3,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (2,3,3,4,3,4,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (3,4,4,5,4,5,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (4,5,5,6,5,6,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (5,6,6,7,6,7,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (6,7,7,8,7,8,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (7,8,8,9,8,9,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (8,9,9,10,9,10,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (9,10,10,11,10,1,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (10,11,11,12,1,2,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (11,12,12,13,2,3,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (12,13,13,14,3,4,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (13,14,14,15,4,5,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (14,15,15,1,5,6,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (15,16,1,2,6,7,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (16,17,2,3,7,8,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (17,18,3,4,8,9,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (18,19,4,5,9,10,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (19,20,5,6,10,1,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (20,21,6,7,1,2,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (21,22,7,8,2,3,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (22,23,8,9,3,4,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (23,24,9,10,4,5,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (24,25,10,11,5,6,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (25,26,11,12,6,7,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (26,27,12,13,7,8,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (27,28,13,14,8,9,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (28,29,14,15,9,10,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (29,30,15,1,10,1,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (30,31,1,2,1,2,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (31,32,2,3,2,3,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (32,33,3,4,3,4,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (33,34,4,5,4,5,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (34,35,5,6,5,6,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (35,36,6,7,6,7,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (36,37,7,8,7,8,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (37,38,8,9,8,9,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (38,39,9,10,9,10,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (39,40,10,11,10,1,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (40,41,11,12,1,2,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (41,42,12,13,2,3,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (42,43,13,14,3,4,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (43,44,14,15,4,5,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (44,45,15,1,5,6,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (45,46,1,2,6,7,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (46,47,2,3,7,8,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (47,48,3,4,8,9,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (48,49,4,5,9,10,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (49,50,5,6,10,1,'2026-03-01','Перемещение');
INSERT INTO artifact_movements VALUES (50,51,6,7,1,2,'2026-03-01','Перемещение');
INSERT INTO violations VALUES (1,2,2,'2026-04-02','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (2,3,3,'2026-04-03','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (3,4,4,'2026-04-04','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (4,5,5,'2026-04-05','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (5,6,6,'2026-04-06','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (6,7,7,'2026-04-07','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (7,8,8,'2026-04-08','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (8,9,9,'2026-04-09','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (9,10,10,'2026-04-10','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (10,11,11,'2026-04-11','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (11,12,12,'2026-04-12','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (12,13,13,'2026-04-13','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (13,14,14,'2026-04-14','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (14,15,15,'2026-04-15','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (15,16,16,'2026-04-16','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (16,17,17,'2026-04-17','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (17,18,18,'2026-04-18','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (18,19,19,'2026-04-19','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (19,20,20,'2026-04-20','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO violations VALUES (20,21,21,'2026-04-21','Просрочка возврата','Описание нарушения','Предупреждение');
INSERT INTO energy_restoration VALUES (1,2,'2026-05-02',40,100,2,'Полное восстановление');
INSERT INTO energy_restoration VALUES (2,3,'2026-05-03',40,100,3,'Полное восстановление');
INSERT INTO energy_restoration VALUES (3,4,'2026-05-04',40,100,4,'Полное восстановление');
INSERT INTO energy_restoration VALUES (4,5,'2026-05-05',40,100,5,'Полное восстановление');
INSERT INTO energy_restoration VALUES (5,6,'2026-05-06',40,100,6,'Полное восстановление');
INSERT INTO energy_restoration VALUES (6,7,'2026-05-07',40,100,7,'Полное восстановление');
INSERT INTO energy_restoration VALUES (7,8,'2026-05-08',40,100,8,'Полное восстановление');
INSERT INTO energy_restoration VALUES (8,9,'2026-05-09',40,100,9,'Полное восстановление');
INSERT INTO energy_restoration VALUES (9,10,'2026-05-10',40,100,10,'Полное восстановление');
INSERT INTO energy_restoration VALUES (10,11,'2026-05-11',40,100,1,'Полное восстановление');
INSERT INTO energy_restoration VALUES (11,12,'2026-05-12',40,100,2,'Полное восстановление');
INSERT INTO energy_restoration VALUES (12,13,'2026-05-13',40,100,3,'Полное восстановление');
INSERT INTO energy_restoration VALUES (13,14,'2026-05-14',40,100,4,'Полное восстановление');
INSERT INTO energy_restoration VALUES (14,15,'2026-05-15',40,100,5,'Полное восстановление');
INSERT INTO energy_restoration VALUES (15,16,'2026-05-16',40,100,6,'Полное восстановление');
INSERT INTO energy_restoration VALUES (16,17,'2026-05-17',40,100,7,'Полное восстановление');
INSERT INTO energy_restoration VALUES (17,18,'2026-05-18',40,100,8,'Полное восстановление');
INSERT INTO energy_restoration VALUES (18,19,'2026-05-19',40,100,9,'Полное восстановление');
INSERT INTO energy_restoration VALUES (19,20,'2026-05-20',40,100,10,'Полное восстановление');
INSERT INTO energy_restoration VALUES (20,21,'2026-05-21',40,100,1,'Полное восстановление');