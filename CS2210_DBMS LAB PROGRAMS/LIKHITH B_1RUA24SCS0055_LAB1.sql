create database Lab1;
use Lab1;


CREATE TABLE STUDENT (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Course VARCHAR(30),
    Age INT
);

DESC STUDENT;
-- # Field, Type, Null,         Key,  Default, Extra
-- 'Student_ID', 'int', 'NO',  'PRI',  NULL, ''
-- 'Name',       'varchar(50)', 'YES', '', NULL, ''
-- 'Course',     'varchar(50)', 'YES', '', NULL, ''
-- 'Age',         'int', 'YES', '', NULL, ''
-- 'Email',      'varchar(50)', 'YES', '', NULL, ''


ALTER TABLE STUDENT
ADD Email VARCHAR(50);
DESC STUDENT;
--  Field, Type, Null, Key, Default, Extra
-- 'Student_ID', 'int', 'NO', 'PRI', NULL, ''
-- 'Name', 'varchar(50)', 'YES', '', NULL, ''
-- 'Course', 'varchar(50)', 'YES', '', NULL, ''
-- 'Age', 'int', 'YES', '', NULL, ''
-- 'Email', 'varchar(50)', 'YES', '', NULL, ''


ALTER TABLE STUDENT
MODIFY Course VARCHAR(50);
DESC STUDENT;

-- Field,         Type, Null, Key, Default, Extra
-- 'Student_ID', 'int', 'NO', 'PRI', NULL, ''
-- 'Name',     'varchar(50)', 'YES', '', NULL, ''
-- 'Course',  'varchar(50)', 'YES', '', NULL, ''
-- 'Age',     'int', 'YES', '', NULL, ''
-- 'Email',  'varchar(50)', 'YES', '', NULL, ''


ALTER TABLE STUDENT
RENAME COLUMN Student_Name TO Name;
DESC STUDENT;
# Field, Type, Null, Key, Default, Extra
-- 'Student_ID', 'int', 'NO', 'PRI', NULL, ''
-- 'Name', 'varchar(50)', 'YES', '', NULL, ''
-- 'Course', 'varchar(50)', 'YES', '', NULL, ''
-- 'Age', 'int', 'YES', '', NULL, ''
-- 'Email', 'varchar(50)', 'YES', '', NULL, ''



