-- ================================================
-- PLSQL COLLECTIONS PROJECT
-- Script 04: NESTED TABLE Demonstration
-- Author: Nshuti
-- ================================================

SET SERVEROUTPUT ON;

DECLARE
    TYPE student_id_table IS TABLE OF NUMBER;
    v_enrolled_students student_id_table := student_id_table();
    v_course_name VARCHAR2(100);
    v_index NUMBER;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== NESTED TABLE DEMONSTRATION ===');
    v_course_name := 'Database Systems';
    DBMS_OUTPUT.PUT_LINE('Course: ' || v_course_name);
    DBMS_OUTPUT.PUT_LINE('--------------------------------------');
    
    SELECT s.student_id
    BULK COLLECT INTO v_enrolled_students
    FROM students s
    JOIN grades g ON s.student_id = g.student_id
    JOIN courses c ON g.course_id = c.course_id
    WHERE c.course_name = v_course_name;
    
    IF v_enrolled_students.COUNT = 0 THEN
        GOTO no_enrollment;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Enrolled Students:');
    v_index := v_enrolled_students.FIRST;
    
    <<display_enrollment>>
    IF v_index IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('  Student ID: ' || v_enrolled_students(v_index));
        v_index := v_enrolled_students.NEXT(v_index);
        GOTO display_enrollment;
    ELSE
        GOTO enrollment_summary;
    END IF;
    
    <<enrollment_summary>>
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Total Enrolled: ' || v_enrolled_students.COUNT);
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Removing student at position 2...');
    v_enrolled_students.DELETE(2);
    
    DBMS_OUTPUT.PUT_LINE('Remaining students: ' || v_enrolled_students.COUNT);
    GOTO end_program;
    
    <<no_enrollment>>
    DBMS_OUTPUT.PUT_LINE('No students enrolled in this course.');
    GOTO end_program;
    
    <<end_program>>
    DBMS_OUTPUT.PUT_LINE('Enrollment processing complete.');
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
