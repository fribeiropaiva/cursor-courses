-- Exercise 3 Solution: Control Structures

SET SERVEROUTPUT ON;

-- Task 1: Grade Calculator
DECLARE
    v_score NUMBER := 85;
    v_grade VARCHAR2(10);
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Grade Calculator ===');
    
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
END;
/

-- Task 2: FizzBuzz
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== FizzBuzz (1-30) ===');
    
    FOR i IN 1..30 LOOP
        IF MOD(i, 3) = 0 AND MOD(i, 5) = 0 THEN
            DBMS_OUTPUT.PUT_LINE('FizzBuzz');
        ELSIF MOD(i, 3) = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Fizz');
        ELSIF MOD(i, 5) = 0 THEN
            DBMS_OUTPUT.PUT_LINE('Buzz');
        ELSE
            DBMS_OUTPUT.PUT_LINE(i);
        END IF;
    END LOOP;
END;
/

-- Task 3: Factorial Calculator
DECLARE
    v_number NUMBER := 5;
    v_factorial NUMBER := 1;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Factorial Calculator ===');
    
    FOR i IN 1..v_number LOOP
        v_factorial := v_factorial * i;
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE(v_number || '! = ' || v_factorial);
END;
/

-- Task 4: Prime Number Checker
DECLARE
    v_number NUMBER := 17;
    v_is_prime BOOLEAN := TRUE;
    v_divisor NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Prime Number Checker ===');
    
    -- 1 is not a prime number
    IF v_number <= 1 THEN
        v_is_prime := FALSE;
    -- 2 is a prime number
    ELSIF v_number = 2 THEN
        v_is_prime := TRUE;
    -- Check for even numbers
    ELSIF MOD(v_number, 2) = 0 THEN
        v_is_prime := FALSE;
    ELSE
        -- Check odd divisors from 3 to sqrt(number)
        v_divisor := 3;
        WHILE v_divisor * v_divisor <= v_number LOOP
            IF MOD(v_number, v_divisor) = 0 THEN
                v_is_prime := FALSE;
                EXIT;
            END IF;
            v_divisor := v_divisor + 2;
        END LOOP;
    END IF;
    
    IF v_is_prime THEN
        DBMS_OUTPUT.PUT_LINE(v_number || ' is a prime number');
    ELSE
        DBMS_OUTPUT.PUT_LINE(v_number || ' is not a prime number');
    END IF;
END;
/

