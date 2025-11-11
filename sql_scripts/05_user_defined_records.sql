-- ================================================
-- PLSQL COLLECTIONS PROJECT
-- Script 05: USER-DEFINED RECORDS Demonstration
-- Author: Nshuti
-- ================================================

SET SERVEROUTPUT ON;

DECLARE
    TYPE student_detail_record IS RECORD (
        student_id NUMBER,
        full_name VARCHAR2(100),
        email VARCHAR2(100),
        total_courses NUMBER,
        average_score NUMBER,
        letter_grade CHAR(1),
        academic_status VARCHAR2(20)
    );
    
    v_student student_detail_record;
    v_process_id NUMBER := 1;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== USER-DEFINED RECORD DEMONSTRATION ===');
    DBMS_OUTPUT.PUT_LINE('Generating Student Academic Report');
    DBMS_OUTPUT.PUT_LINE('=========================================');
    
    GOTO fetch_student_data;
    
    <<fetch_student_data>>
    BEGIN
        SELECT s.student_id, s.first_name || ' ' || s.last_name, s.email,
               COUNT(g.grade_id), ROUND(AVG(g.score), 2)
        INTO v_student.student_id, v_student.full_name, v_student.email,
             v_student.total_courses, v_student.average_score
        FROM students s
        JOIN grades g ON s.student_id = g.student_id
        WHERE s.student_id = v_process_id
        GROUP BY s.student_id, s.first_name, s.last_name, s.email;
        
        GOTO assign_letter_grade;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('No data found for student ID: ' || v_process_id);
            GOTO end_program;
    END;
    
    <<assign_letter_grade>>
    IF v_student.average_score >= 90 THEN
        v_student.letter_grade := 'A';
    ELSIF v_student.average_score >= 80 THEN
        v_student.letter_grade := 'B';
    ELSIF v_student.average_score >= 70 THEN
        v_student.letter_grade := 'C';
    ELSIF v_student.average_score >= 60 THEN
        v_student.letter_grade := 'D';
    ELSE
        v_student.letter_grade := 'F';
    END IF;
    GOTO assign_status;
    
    <<assign_status>>
    IF v_student.letter_grade IN ('A', 'B') THEN
        v_student.academic_status := 'Excellent';
    ELSIF v_student.letter_grade = 'C' THEN
        v_student.academic_status := 'Good';
    ELSIF v_student.letter_grade = 'D' THEN
        v_student.academic_status := 'At Risk';
    ELSE
        v_student.academic_status := 'Critical';
    END IF;
    GOTO display_report;
    
    <<display_report>>
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('STUDENT ACADEMIC REPORT');
    DBMS_OUTPUT.PUT_LINE('------------------------');
    DBMS_OUTPUT.PUT_LINE('Student ID: ' || v_student.student_id);
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_student.full_name);
    DBMS_OUTPUT.PUT_LINE('Email: ' || v_student.email);
    DBMS_OUTPUT.PUT_LINE('Courses Taken: ' || v_student.total_courses);
    DBMS_OUTPUT.PUT_LINE('Average Score: ' || v_student.average_score);
    DBMS_OUTPUT.PUT_LINE('Letter Grade: ' || v_student.letter_grade);
    DBMS_OUTPUT.PUT_LINE('Status: ' || v_student.academic_status);
    GOTO end_program;
    
    <<end_program>>
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Report generation complete.');
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
