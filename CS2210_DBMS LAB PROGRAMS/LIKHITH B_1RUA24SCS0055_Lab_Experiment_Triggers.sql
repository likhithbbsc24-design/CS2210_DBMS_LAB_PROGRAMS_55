-- ======================================================================
-- Lab Experiment – Implementation of Triggers in SQL
-- ======================================================================

-- Objective:
-- 1. To understand and create triggers in MySQL.
-- 2. To implement BEFORE and AFTER triggers for INSERT, UPDATE, and DELETE operations.

-- ======================================================================
-- Step 1: Create Database
DROP DATABASE IF EXISTS SchoolDB;
CREATE DATABASE SchoolDB;
USE SchoolDB;

-- ======================================================================
-- Step 2: Create Tables
-- Create a Students table and a Logs table to record trigger actions.

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentName VARCHAR(50),
    Age INT,
    Marks DECIMAL(5,2)
);

CREATE TABLE StudentLogs (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    ActionType VARCHAR(50),
    ActionDate DATETIME,
    Description VARCHAR(200)
);

INSERT INTO Students (StudentName, Age, Marks) 
VALUES ('John Doe', 21, 105);


-- OUTPUT:
-- (Run DESC Students; and DESC StudentLogs; to verify structure)
-- WRITE YOUR OUTPUT BELOW
DESCRIBE Students;
-- Field,         Type,          Null,  Key,  Default,  Extra
-- 'StudentName', 'varchar(50)', 'YES',  '',   NULL, ''
-- 'StudentID', '  int',         'NO',  'PRI', NULL, ' auto_increment'
-- 'Marks',       'decimal(5,2)','YES',  '',   NULL, ''
-- 'Age',          'int',        'YES',  '',   NULL, ''

DESCRIBE StudentLogs;

-- Field,           Type,        Null,  Key,  Default,  Extra
-- 'LogID',        'int',         'NO', 'PRI', NULL, '  auto_increment'
-- 'Description',  'varchar(200)','YES', '',   NULL, ''
-- 'ActionType',   'varchar(50)', 'YES', '',   NULL, ''
-- 'ActionDate',   'datetime',     'YES', '',  NULL, ''


-- ======================================================================
-- Task 1: BEFORE INSERT Trigger
-- Create a trigger to ensure that no student can be inserted with Marks greater than 100.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW
DELIMITER //

CREATE TRIGGER PreventMarksAbove100
BEFORE INSERT ON Students
FOR EACH ROW
BEGIN
    IF NEW.Marks > 100 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Marks cannot exceed 100';
    END IF;
END //

DELIMITER ;


-- OUTPUT:
-- (Try inserting a record with Marks > 100 to verify validation)
-- WRITE YOUR OUTPUT BELOW


-- INSERT INTO Students (StudentName, Age, Marks) VALUES ('John Doe', 21, 105);


-- ======================================================================
-- Task 2: AFTER INSERT Trigger
-- Create a trigger that inserts a log entry into StudentLogs whenever a new student is added.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW

DELIMITER //
CREATE TRIGGER LogStudentInsert
AFTER INSERT ON Students
FOR EACH ROW
BEGIN
    INSERT INTO StudentLogs (ActionType, ActionDate, Description)
    VALUES ('INSERT', NOW(), CONCAT('New student added: ', NEW.StudentName));
END //
DELIMITER ;


-- OUTPUT:
-- (Insert a valid record and check StudentLogs for entries)
-- WRITE YOUR OUTPUT BELOW


INSERT INTO Students (StudentName, Age, Marks) VALUES ('Alice ', 20, 85);
SELECT * FROM StudentLogs;

-- output 
-- LogID  ActionType  ActionDate              Description
-- '1',   'INSERT',  '2025-10-28 12:41:58',  'New student added: Alice Smith'

-- ======================================================================
-- Task 3: AFTER UPDATE Trigger
-- Create a trigger that logs any update made to a student’s marks.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW

DELIMITER //
CREATE TRIGGER LogMarksUpdate
AFTER UPDATE ON Students
FOR EACH ROW
BEGIN
    IF OLD.Marks != NEW.Marks THEN
        INSERT INTO StudentLogs (ActionType, ActionDate, Description)
        VALUES ('UPDATE', NOW(), 
        CONCAT('Marks updated for student: ', OLD.StudentName, ' from ', OLD.Marks, ' to ', NEW.Marks));
    END IF;
END //
DELIMITER ;
SET SQL_SAFE_UPDATES = 0; -- TO TURN ON 


-- OUTPUT:
-- (Update marks of a student and verify the StudentLogs table)
-- WRITE YOUR OUTPUT BELOW
UPDATE Students SET Marks = 92 WHERE StudentName = 'Alice Smith';
SET SQL_SAFE_UPDATES = 1; -- TO TURN OFF
SELECT * FROM StudentLogs;
-- LogID, ActionType, ActionDate, Description
-- '1', 'INSERT', '2025-10-28 12:41:58', 'New student added: Alice Smith'
-- '2', 'UPDATE', '2025-10-28 12:55:12', 'Marks updated for student: Alice Smith (85.00 TO 92.00)'


-- ======================================================================
-- Task 4: AFTER DELETE Trigger
-- Create a trigger that logs when a student record is deleted.
-- WRITE YOUR TRIGGER CREATION QUERY BELOW

DELIMITER //
CREATE TRIGGER LogStudentDelete
AFTER DELETE ON Students
FOR EACH ROW
BEGIN
    INSERT INTO StudentLogs (ActionType, ActionDate, Description)
    VALUES ('DELETE', NOW(), CONCAT('Record deleted for ', OLD.StudentName));
END //
DELIMITER ;

-- OUTPUT:
-- (Delete a student and check StudentLogs for the corresponding entry)
-- WRITE YOUR OUTPUT BELOW
DELETE FROM Students WHERE StudentName = 'Alice Smith';
SELECT * FROM StudentLogs;


-- LogID	ActionType	  ActionDate	         Description
-- 1	    INSERT	   2025-10-28 12:41:58	New student added: Alice Smith
-- 2	    UPDATE	   2025-10-28 12:55:12	Marks updated for student: Alice Smith from 85.00 to 92.00
-- 3	    DELETE	   2025-10-28 13:02:21	Record deleted for Alice Smith



-- ======================================================================
-- END OF EXPERIMENT – Implementation of Triggers
-- ======================================================================