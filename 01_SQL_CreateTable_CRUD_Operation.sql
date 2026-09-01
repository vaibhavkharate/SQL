DROP DATABASE IF EXISTS basics_demo;
CREATE DATABASE basics_demo;
SHOW DATABASES;

USE basics_demo;

DROP TABLE IF EXISTS students;
CREATE TABLE students(
	student_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
    );

SHOW tables;

DESCRIBE students;

INSERT INTO students(student_id, first_name, last_name, email) VALUES
(3, 'Vaibhav', 'Kharate', 'vaibhav@gmail.com'),
(4, 'Hari', 'Kharate', 'hari@gmail.com');

SELECT * FROM students;

SELECT * FROM students
WHERE student_id = 3;


UPDATE students
SET email = 'hari.new@gmail.com'
WHERE student_id = 3;

DELETE FROM students WHERE student_id = 2;
SELECT * FROM students;

ALTER TABLE students ADD COLUMN phone VARCHAR(15);

ALTER TABLE students MODIFY COLUMN phone VARCHAR(20);

ALTER TABLE students CHANGE COLUMN phone contact_number VARCHAR(20);

DESCRIBE students;

DROP TABLE students;
SHOW TABLES; -- Should be empty again

DROP DATABASE basics_demo;
SHOW DATABASES; -- Should not show basics_demo anymore