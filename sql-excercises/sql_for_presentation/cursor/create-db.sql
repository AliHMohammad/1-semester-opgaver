-- Create database and tables
DROP DATABASE IF EXISTS schoolDB;
CREATE DATABASE schoolDB;
USE schoolDB;
CREATE TABLE students (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  grade INT NOT NULL
);
INSERT INTO students (name, grade)
VALUES ('Alice', 90),
  ('Bob', 75),
  ('Charlie', 82),
  ('Diana', 95),
  ('Ethan', 67);
CREATE TABLE logs (
  id INT PRIMARY KEY AUTO_INCREMENT,
  message VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- Cursor-based procedure
DELIMITER $$
CREATE PROCEDURE process_students() BEGIN
DECLARE done INT DEFAULT 0;
DECLARE s_id INT;
DECLARE s_name VARCHAR(50);
DECLARE s_grade INT;
DECLARE student_cursor CURSOR FOR
SELECT id,
  name,
  grade
FROM students;
DECLARE CONTINUE HANDLER FOR NOT FOUND
SET done = 1;
OPEN student_cursor;
read_loop: LOOP FETCH student_cursor INTO s_id,
s_name,
s_grade;
IF done = 1 THEN LEAVE read_loop;
END IF;
INSERT INTO logs (message)
VALUES (
    CONCAT('Student: ', s_name, ', Grade: ', s_grade)
  );
END LOOP;
CLOSE student_cursor;
END $$ -- Set-based procedure (no cursor)
CREATE PROCEDURE process_students_nocursor() BEGIN
INSERT INTO logs (message)
SELECT CONCAT('Student: ', name, ', Grade: ', grade)
FROM students;
END $$
DELIMITER ;
-- Run cursor-based version
CALL process_students();
-- Run set-based version (inserts same data again)
CALL process_students_nocursor();
-- See logs
SELECT *
FROM logs;