CREATE TABLE students (
	id SERIAL primary key,
	full_name varchar(100) not null,
	gender varchar(50),
	birth_year int,
	major varchar(50),
	gpa DECIMAL(3,1)
);

INSERT INTO students (full_name, gender, birth_year, major, gpa) values
('Nguyễn Văn A','Nam',2002,'CNTT',3.6),
('Trần Thị Bích Ngọc','Nữ',2001,'Kinh tế',3.2),
('Lê Quốc Cường','Nam',2003,'CNTT',2.7),
('Phạm Minh Anh','Nữ',2000,'Luật',3.9),
('Nguyễn Văn A','Nam',2002,'CNTT',3.6),
('Lưu Đức Tài','Nam',2004,'Cơ khí',NULL),
('Võ Thị Thu Hằng','Nữ',2001,'CNTT',3.0);

--Yeu cau 1
INSERT INTO students (full_name, gender, birth_year, major, gpa) values
('Phan Hoàng Nam','Nam',2003,'CNTT',3.8);
--Yeu cau 2
UPDATE students 
SET gpa = 3.4
WHERE full_name = 'Lê Quốc Cường';
--Yeu cau 3
DELETE FROM students 
WHERE gpa IS NULL;
--Yeu cau 4
SELECT*
FROM students
WHERE major = 'CNTT' AND gpa >= 3.0
ORDER BY gpa DESC
LIMIT 3;
--Yeu cau 5
SELECT DISTINCT major 
FROM students;
--Yeu cau 6
SELECT *
FROM students
WHERE major = 'CNTT'
ORDER BY gpa DESC, full_name ASC;
--Yeu cau 7
SELECT *
FROM students
WHERE full_name ILIKE '%Nguyễn%';
--Yeu cau 8
SELECT *
FROM students
WHERE birth_year BETWEEN 2001 AND 2003;

