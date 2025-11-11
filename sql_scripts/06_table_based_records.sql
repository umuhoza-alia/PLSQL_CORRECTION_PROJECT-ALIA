-- ================================================
-- PLSQL COLLECTIONS PROJECT
-- Script 06: TABLE-BASED RECORD (%ROWTYPE) Demonstration
-- Author: Nshuti
-- ================================================

SET SERVEROUTPUT ON;

DECLARE
    v_student students%ROWTYPE;
    v_course courses%ROWTYPE;
    v_found BOOLEAN := FALSE;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TABLE-BASED RECORD (%ROWTYPE) ===');
    DBMS_OUTPUT.PUT_LINE('Student and Course Information Lookup');
    DBMS_OUTPUT.PUT_LINE('======================================');
    
    GOTO fetch_student;
    
    <<fetch_student>>
    BEGIN
        SELECT * INTO v_student FROM students WHERE student_id = 1;
        v_found := TRUE;
        GOTO display_student;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Student not found!');
            v_found := FALSE;
            GOTO end_program;
    END;
    
    <<display_student>>
    DBMS_OUTPUT.PUT_LINE('STUDENT INFORMATION:');
    DBMS_OUTPUT.PUT_LINE('-------------------');
    DBMS_OUTPUT.PUT_LINE('ID: ' || v_student.student_id);
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_student.first_name || ' ' || v_student.last_name);
    DBMS_OUTPUT.PUT_LINE('Email: ' || v_student.email);
    DBMS_OUTPUT.PUT_LINE('Enrolled: ' || TO_CHAR(v_student.enrollment_date, 'DD-MON-YYYY'));
    DBMS_OUTPUT.PUT_LINE('');
    GOTO fetch_course;
    
    <<fetch_course>>
    BEGIN
        SELECT * INTO v_course FROM courses WHERE course_id = 101;
        GOTO display_course;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Course not found!');
            GOTO end_program;
    END;
    
    <<display_course>>
    DBMS_OUTPUT.PUT_LINE('COURSE INFORMATION:');
    DBMS_OUTPUT.PUT_LINE('------------------');
    DBMS_OUTPUT.PUT_LINE('ID: ' || v_course.course_id);
    DBMS_OUTPUT.PUT_LINE('Course: ' || v_course.course_name);
    DBMS_OUTPUT.PUT_LINE('Credits: ' || v_course.credits);
    DBMS_OUTPUT.PUT_LINE('Instructor: ' || v_course.instructor);
    GOTO end_program;
    
    <<end_program>>
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Lookup complete.');
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected Error: ' || SQLERRM);
END;
/
