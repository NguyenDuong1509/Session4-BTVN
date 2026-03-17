CREATE TABLE students (
	id serial primary key,
	name varchar(50),
	age int,
	major varchar(50),
	gpa decimal (3,2)
);

INSERT INTO students (name, age, major, gpa)
VALUES ('An',20,'CNTT',3.5),
       ('Bình',21,'Toán',3.2),
       ('Cường',22,'CNTT',3.8),
       ('Dương',20,'Vật lý',3.0),
       ('Em',21,'CNTT',2.9);

--Yêu cầu 1
INSERT INTO students (name, age, major, gpa) VALUES
('Hùng',23,'Hóa học',3.4);
--Yeu cau 2
UPDATE students 
SET gpa = 3.6
WHERE name = 'Bình';
--Yeu cau 3
DELETE FROM students 
WHERE gpa < 3.0;
--Yeu cau 4
SELECT name, major
FROM students
ORDER BY gpa DESC;
--Yeu cau 5
SELECT DISTINCT name
FROM students
WHERE major = 'CNTT';
--Yeu cau 6
SELECT *
FROM students
WHERE gpa BETWEEN 3.0 AND 3.6;
--Yeu cau 7
SELECT *
FROM students 
WHERE name ILIKE '%C'
--Yeu cau 8
SELECT *
FROM students 
ORDER BY name ASC
LIMIT 3;

SELECT *
FROM students 
ORDER BY name ASC
LIMIT 3 OFFSET 1;





