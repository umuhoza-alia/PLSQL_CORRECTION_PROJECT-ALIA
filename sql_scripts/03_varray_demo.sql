-- ================================================
-- PLSQL COLLECTIONS PROJECT
-- Script 03: VARRAY Demonstration
-- Author: Nshuti
-- ================================================

SET SERVEROUTPUT ON;

DECLARE
    TYPE score_array IS VARRAY(5) OF NUMBER;
    
    TYPE student_record IS RECORD (
        student_id NUMBER,
        student_name VARCHAR2(100),
        top_scores score_array
    );
    
    v_student student_record;
    v_temp_scores score_array := score_array();
    v_total NUMBER := 0;
    v_count NUMBER := 0;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== VARRAY DEMONSTRATION ===');
    DBMS_OUTPUT.PUT_LINE('Analyzing Student: Jean Uwizera');
    DBMS_OUTPUT.PUT_LINE('--------------------------------------');
    
    v_student.student_id := 1;
    v_student.student_name := 'Jean Uwizera';
    
    SELECT score
    BULK COLLECT INTO v_temp_scores
    FROM grades
    WHERE student_id = 1
    ORDER BY score DESC;
    
    v_student.top_scores := v_temp_scores;
    
    IF v_student.top_scores IS NULL OR v_student.top_scores.COUNT = 0 THEN
        GOTO no_scores_found;
    END IF;
    
    v_count := 1;
    
    <<display_scores>>
    IF v_count <= v_student.top_scores.COUNT THEN
        DBMS_OUTPUT.PUT_LINE('Score ' || v_count || ': ' || v_student.top_scores(v_count));
        v_total := v_total + v_student.top_scores(v_count);
        v_count := v_count + 1;
        GOTO display_scores;
    ELSE
        GOTO calculate_average;
    END IF;
    
    <<calculate_average>>
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Total Scores: ' || v_student.top_scores.COUNT);
    DBMS_OUTPUT.PUT_LINE('Average Score: ' || ROUND(v_total / v_student.top_scores.COUNT, 2));
    GOTO end_program;
    
    <<no_scores_found>>
    DBMS_OUTPUT.PUT_LINE('No scores found for this student.');
    GOTO end_program;
    
    <<end_program>>
    DBMS_OUTPUT.PUT_LINE('Processing complete.');
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
