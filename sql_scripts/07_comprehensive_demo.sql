-- ================================================
-- PLSQL COLLECTIONS PROJECT
-- Script 07: COMPREHENSIVE DEMONSTRATION
-- Collections + Records + GOTO Combined
-- Author: Nshuti
-- ================================================

SET SERVEROUTPUT ON;

DECLARE
    TYPE performance_record IS RECORD (
        student_name VARCHAR2(100),
        course_count NUMBER,
        avg_score NUMBER,
        grade CHAR(1)
    );
    
    TYPE performance_table IS TABLE OF performance_record;
    TYPE score_varray IS VARRAY(10) OF NUMBER;
    TYPE grade_map IS TABLE OF VARCHAR2(50) INDEX BY VARCHAR2(10);
    
    v_performances performance_table := performance_table();
    v_all_scores score_varray := score_varray();
    v_grade_distribution grade_map;
    
    v_index NUMBER := 1;
    v_total_students NUMBER := 0;
    v_honor_count NUMBER := 0;
    
    CURSOR c_student_performance IS
        SELECT s.first_name || ' ' || s.last_name AS name,
               COUNT(g.grade_id) AS courses,
               ROUND(AVG(g.score), 2) AS avg_score
        FROM students s
        JOIN grades g ON s.student_id = g.student_id
        GROUP BY s.first_name, s.last_name;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('╔═══════════════════════════════════════════════════╗');
    DBMS_OUTPUT.PUT_LINE('║  COMPREHENSIVE STUDENT PERFORMANCE ANALYSIS      ║');
    DBMS_OUTPUT.PUT_LINE('║  Demonstrating: Collections + Records + GOTO     ║');
    DBMS_OUTPUT.PUT_LINE('╚═══════════════════════════════════════════════════╝');
    DBMS_OUTPUT.PUT_LINE('');
    
    v_grade_distribution('A') := 'Excellent (90-100)';
    v_grade_distribution('B') := 'Very Good (80-89)';
    v_grade_distribution('C') := 'Good (70-79)';
    v_grade_distribution('D') := 'Satisfactory (60-69)';
    v_grade_distribution('F') := 'Fail (Below 60)';
    
    GOTO load_student_data;
    
    <<load_student_data>>
    FOR rec IN c_student_performance LOOP
        v_performances.EXTEND;
        v_performances(v_index).student_name := rec.name;
        v_performances(v_index).course_count := rec.courses;
        v_performances(v_index).avg_score := rec.avg_score;
        
        IF rec.avg_score >= 90 THEN
            v_performances(v_index).grade := 'A';
        ELSIF rec.avg_score >= 80 THEN
            v_performances(v_index).grade := 'B';
        ELSIF rec.avg_score >= 70 THEN
            v_performances(v_index).grade := 'C';
        ELSIF rec.avg_score >= 60 THEN
            v_performances(v_index).grade := 'D';
        ELSE
            v_performances(v_index).grade := 'F';
        END IF;
        
        v_index := v_index + 1;
    END LOOP;
    
    v_total_students := v_performances.COUNT;
    
    IF v_total_students = 0 THEN
        GOTO no_data_section;
    ELSE
        GOTO display_results;
    END IF;
    
    <<display_results>>
    DBMS_OUTPUT.PUT_LINE('═══ STUDENT PERFORMANCE SUMMARY ═══');
    DBMS_OUTPUT.PUT_LINE('');
    
    v_index := 1;
    GOTO print_student_loop;
    
    <<print_student_loop>>
    IF v_index <= v_performances.COUNT THEN
        DBMS_OUTPUT.PUT_LINE('Student #' || v_index || ': ' || v_performances(v_index).student_name);
        DBMS_OUTPUT.PUT_LINE('  Courses: ' || v_performances(v_index).course_count);
        DBMS_OUTPUT.PUT_LINE('  Average: ' || v_performances(v_index).avg_score);
        DBMS_OUTPUT.PUT_LINE('  Grade: ' || v_performances(v_index).grade || 
                            ' (' || v_grade_distribution(v_performances(v_index).grade) || ')');
        
        IF v_performances(v_index).grade IN ('A', 'B') THEN
            v_honor_count := v_honor_count + 1;
        END IF;
        
        DBMS_OUTPUT.PUT_LINE('');
        v_index := v_index + 1;
        GOTO print_student_loop;
    ELSE
        GOTO statistics_section;
    END IF;
    
    <<statistics_section>>
    DBMS_OUTPUT.PUT_LINE('═══ CLASS STATISTICS ═══');
    DBMS_OUTPUT.PUT_LINE('Total Students Analyzed: ' || v_total_students);
    DBMS_OUTPUT.PUT_LINE('Honor Roll Students (A/B): ' || v_honor_count);
    DBMS_OUTPUT.PUT_LINE('Honor Percentage: ' || ROUND((v_honor_count / v_total_students) * 100, 1) || '%');
    DBMS_OUTPUT.PUT_LINE('');
    
    GOTO grade_distribution_section;
    
    <<grade_distribution_section>>
    DBMS_OUTPUT.PUT_LINE('═══ GRADE DISTRIBUTION KEY ═══');
    DBMS_OUTPUT.PUT_LINE('Grade A: ' || v_grade_distribution('A'));
    DBMS_OUTPUT.PUT_LINE('Grade B: ' || v_grade_distribution('B'));
    DBMS_OUTPUT.PUT_LINE('Grade C: ' || v_grade_distribution('C'));
    DBMS_OUTPUT.PUT_LINE('Grade D: ' || v_grade_distribution('D'));
    DBMS_OUTPUT.PUT_LINE('Grade F: ' || v_grade_distribution('F'));
    
    GOTO end_program;
    
    <<no_data_section>>
    DBMS_OUTPUT.PUT_LINE('⚠ No student performance data available.');
    GOTO end_program;
    
    <<end_program>>
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('╔═══════════════════════════════════════════════════╗');
    DBMS_OUTPUT.PUT_LINE('║         ANALYSIS COMPLETE                         ║');
    DBMS_OUTPUT.PUT_LINE('╚═══════════════════════════════════════════════════╝');
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('');
        DBMS_OUTPUT.PUT_LINE('❌ ERROR: ' || SQLERRM);
        DBMS_OUTPUT.PUT_LINE('Error occurred at processing stage.');
END;
/
