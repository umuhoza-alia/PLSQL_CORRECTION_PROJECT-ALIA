-- ================================================
-- PLSQL COLLECTIONS PROJECT
-- Script 02: ASSOCIATIVE ARRAY Demonstration
-- Author: Nshuti
-- Course: INSY 8311 - Database Development with PL/SQL
-- Institution: AUCA
-- ================================================

SET SERVEROUTPUT ON;

DECLARE
    TYPE student_gpa_table IS TABLE OF NUMBER INDEX BY VARCHAR2(100);
    v_gpa_records student_gpa_table;
    v_index VARCHAR2(100);
    
    CURSOR c_students IS
        SELECT s.first_name || ' ' || s.last_name AS full_name,
               AVG(g.score) AS avg_score
        FROM students s
        JOIN grades g ON s.student_id = g.student_id
        GROUP BY s.first_name || ' ' || s.last_name;
        
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== ASSOCIATIVE ARRAY DEMONSTRATION ===');
    DBMS_OUTPUT.PUT_LINE('Loading Student GPAs...');
    DBMS_OUTPUT.PUT_LINE('--------------------------------------');
    
    FOR rec IN c_students LOOP
        v_gpa_records(rec.full_name) := ROUND(rec.avg_score, 2);
        DBMS_OUTPUT.PUT_LINE('Loaded: ' || rec.full_name || ' - GPA: ' || ROUND(rec.avg_score, 2));
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Accessing Array Elements ===');
    
    v_index := v_gpa_records.FIRST;
    
    <<process_student>>
    IF v_index IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Student: ' || v_index || ' | GPA: ' || v_gpa_records(v_index));
        
        IF v_gpa_records(v_index) < 80 THEN
            GOTO warning_section;
        ELSE
            GOTO next_student;
        END IF;
    ELSE
        GOTO end_processing;
    END IF;
    
    <<warning_section>>
    DBMS_OUTPUT.PUT_LINE('  ⚠ WARNING: Student needs academic support!');
    GOTO next_student;
    
    <<next_student>>
    v_index := v_gpa_records.NEXT(v_index);
    GOTO process_student;
    
    <<end_processing>>
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Total students processed: ' || v_gpa_records.COUNT);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
