create database Lab2;
use Lab2;

CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Course VARCHAR(50),
    Age INT,
    Email VARCHAR(50)
);

INSERT INTO STUDENT (Student_ID, Name, Course, Age, Email)
VALUES (1, 'John Doe', 'Computer Science', 20, 'john@example.com');

INSERT INTO STUDENT (Student_ID, Name, Course, Age, Email)
VALUES
(2, 'Alice Smith', 'Mathematics', 22, 'alice@example.com'),
(3, 'Bob Johnson', 'Physics', 21, 'bob@example.com');

SELECT * FROM STUDENT;

-- output 
-- Student_ID,  Name,           Course,            Age,    Email
-- '1',       'John Doe',    'Computer Science', '20', 'john@example.com'
-- '2',       'Alice Smith', 'Mathematics',      '22', 'alice@example.com'
-- '3',       'Bob Johnson', 'Physics',          '21', 'bob@example.com'


UPDATE STUDENT SET Age = 23 WHERE Student_ID = 2;

UPDATE STUDENT SET Course = 'Data Science', Email = 'bob.ds@example.com' WHERE Name = 'Bob Johnson';

SELECT * FROM STUDENT;

-- output
-- Student_ID, Name,          Course,         Age,  Email
-- '1',      'John Doe', 'Computer Science', '20', 'john@example.com'
-- '2',      'Alice Smith', 'Mathematics',   '23', 'alice@example.com'
-- '3',      'Bob Johnson', 'Physics',       '21', 'bob@example.com'


DELETE FROM STUDENT
WHERE Student_ID = 1;

SELECT * FROM STUDENT;
-- output 
-- Student_ID,    Name,         Course,   Age,    Email
-- '2',      'Alice Smith', 'Mathematics', '23', 'alice@example.com'
-- '3',      'Bob Johnson', 'Physics',     '21', 'bob@example.com'


DELETE FROM STUDENT;

SELECT * FROM STUDENT;

-- Student_ID, Name,          Course,       Age,    Email
-- '2',       'Alice Smith', 'Mathematics', '23', 'alice@example.com'
-- '3',       'Bob Johnson', 'Physics',     '21', 'bob@example.com'

