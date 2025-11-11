-- ================================================
-- PLSQL COLLECTIONS PROJECT
-- Script 01: Database Schema and Sample Data
-- Author: Nshuti
-- Course: INSY 8311 - Database Development with PL/SQL
-- Institution: AUCA
-- ================================================

-- ================================================
-- STEP 1: Create Student Table
-- ================================================
CREATE TABLE students (
    student_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100),
    enrollment_date DATE DEFAULT SYSDATE
);

-- ================================================
-- STEP 2: Create Course Table
-- ================================================
CREATE TABLE courses (
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR2(100) NOT NULL,
    credits NUMBER(2) NOT NULL,
    instructor VARCHAR2(100)
);

-- ================================================
-- STEP 3: Create Grades Table
-- ================================================
CREATE TABLE grades (
    grade_id NUMBER PRIMARY KEY,
    student_id NUMBER REFERENCES students(student_id),
    course_id NUMBER REFERENCES courses(course_id),
    score NUMBER(5,2) CHECK (score >= 0 AND score <= 100),
    grade_date DATE DEFAULT SYSDATE
);

-- ================================================
-- STEP 4: Insert Sample Data - Students
-- ================================================
INSERT INTO students VALUES (1, 'Jean', 'Uwizera', 'jean.uwizera@auca.ac.rw', SYSDATE);
INSERT INTO students VALUES (2, 'Marie', 'Mukamana', 'marie.mukamana@auca.ac.rw', SYSDATE);
INSERT INTO students VALUES (3, 'David', 'Nkusi', 'david.nkusi@auca.ac.rw', SYSDATE);
INSERT INTO students VALUES (4, 'Grace', 'Uwera', 'grace.uwera@auca.ac.rw', SYSDATE);
INSERT INTO students VALUES (5, 'Patrick', 'Imena', 'patrick.imena@auca.ac.rw', SYSDATE);

-- ================================================
-- STEP 5: Insert Sample Data - Courses
-- ================================================
INSERT INTO courses VALUES (101, 'Database Systems', 4, 'Eric Maniraguha');
INSERT INTO courses VALUES (102, 'Data Structures', 3, 'Dr. Kalisa');
INSERT INTO courses VALUES (103, 'Web Development', 3, 'Prof. Mugisha');
INSERT INTO courses VALUES (104, 'Operating Systems', 4, 'Dr. Habimana');

-- ================================================
-- STEP 6: Insert Sample Data - Grades
-- ================================================
INSERT INTO grades VALUES (1, 1, 101, 85.5, SYSDATE);
INSERT INTO grades VALUES (2, 1, 102, 78.0, SYSDATE);
INSERT INTO grades VALUES (3, 1, 103, 92.0, SYSDATE);
INSERT INTO grades VALUES (4, 2, 101, 88.5, SYSDATE);
INSERT INTO grades VALUES (5, 2, 102, 76.5, SYSDATE);
INSERT INTO grades VALUES (6, 3, 101, 91.0, SYSDATE);
INSERT INTO grades VALUES (7, 3, 103, 85.0, SYSDATE);
INSERT INTO grades VALUES (8, 4, 102, 79.5, SYSDATE);
INSERT INTO grades VALUES (9, 5, 101, 95.0, SYSDATE);
INSERT INTO grades VALUES (10, 5, 104, 88.0, SYSDATE);

COMMIT;

-- ================================================
-- STEP 7: Verify Data
-- ================================================
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM grades;

-- ================================================
-- END OF SCRIPT 01
-- ================================================
