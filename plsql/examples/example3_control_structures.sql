-- Example 3: Control Structures
-- Demonstrates IF-THEN-ELSE, CASE, and loops

SET SERVEROUTPUT ON;

DECLARE
    v_score NUMBER := 85;
    v_grade VARCHAR2(10);
    v_counter NUMBER;
BEGIN
    -- IF-THEN-ELSIF-ELSE example
    DBMS_OUTPUT.PUT_LINE('=== Grade Calculation ===');
    IF v_score >= 90 THEN
        v_grade := 'A';
    ELSIF v_score >= 80 THEN
        v_grade := 'B';
    ELSIF v_score >= 70 THEN
        v_grade := 'C';
    ELSIF v_score >= 60 THEN
        v_grade := 'D';
    ELSE
        v_grade := 'F';
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Score: ' || v_score || ', Grade: ' || v_grade);
    DBMS_OUTPUT.PUT_LINE('');
    
    -- CASE statement example
    DBMS_OUTPUT.PUT_LINE('=== Day of Week ===');
    FOR i IN 1..7 LOOP
        CASE i
            WHEN 1 THEN DBMS_OUTPUT.PUT_LINE('Day ' || i || ': Monday');
            WHEN 2 THEN DBMS_OUTPUT.PUT_LINE('Day ' || i || ': Tuesday');
            WHEN 3 THEN DBMS_OUTPUT.PUT_LINE('Day ' || i || ': Wednesday');
            WHEN 4 THEN DBMS_OUTPUT.PUT_LINE('Day ' || i || ': Thursday');
            WHEN 5 THEN DBMS_OUTPUT.PUT_LINE('Day ' || i || ': Friday');
            ELSE DBMS_OUTPUT.PUT_LINE('Day ' || i || ': Weekend');
        END CASE;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('');
    
    -- FOR loop example
    DBMS_OUTPUT.PUT_LINE('=== Countdown ===');
    FOR i IN REVERSE 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('Countdown: ' || i);
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('');
    
    -- WHILE loop example
    DBMS_OUTPUT.PUT_LINE('=== Even Numbers (1-10) ===');
    v_counter := 1;
    WHILE v_counter <= 10 LOOP
        IF MOD(v_counter, 2) = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Even: ' || v_counter);
        END IF;
        v_counter := v_counter + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Nested loops example
    DBMS_OUTPUT.PUT_LINE('=== Multiplication Table (1-3) ===');
    FOR i IN 1..3 LOOP
        FOR j IN 1..3 LOOP
            DBMS_OUTPUT.PUT(i || 'x' || j || '=' || (i*j) || '  ');
        END LOOP;
        DBMS_OUTPUT.PUT_LINE('');
    END LOOP;
END;
/

