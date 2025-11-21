# Lesson 3: Control Structures

Control structures allow you to control the flow of execution in your PL/SQL programs. This lesson covers conditional statements and loops.

## IF-THEN-ELSE Statements

### Simple IF-THEN

```sql
DECLARE
    v_age NUMBER := 18;
BEGIN
    IF v_age >= 18 THEN
        DBMS_OUTPUT.PUT_LINE('You are an adult');
    END IF;
END;
/
```

### IF-THEN-ELSE

```sql
DECLARE
    v_score NUMBER := 75;
BEGIN
    IF v_score >= 60 THEN
        DBMS_OUTPUT.PUT_LINE('Passed');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Failed');
    END IF;
END;
/
```

### IF-THEN-ELSIF-ELSE

```sql
DECLARE
    v_grade CHAR(1) := 'B';
BEGIN
    IF v_grade = 'A' THEN
        DBMS_OUTPUT.PUT_LINE('Excellent');
    ELSIF v_grade = 'B' THEN
        DBMS_OUTPUT.PUT_LINE('Good');
    ELSIF v_grade = 'C' THEN
        DBMS_OUTPUT.PUT_LINE('Average');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Needs Improvement');
    END IF;
END;
/
```

### Nested IF Statements

```sql
DECLARE
    v_age NUMBER := 25;
    v_has_license BOOLEAN := TRUE;
BEGIN
    IF v_age >= 18 THEN
        IF v_has_license THEN
            DBMS_OUTPUT.PUT_LINE('You can drive');
        ELSE
            DBMS_OUTPUT.PUT_LINE('You need a license');
        END IF;
    ELSE
        DBMS_OUTPUT.PUT_LINE('You are too young to drive');
    END IF;
END;
/
```

## CASE Statements

CASE statements provide a cleaner alternative to multiple IF-THEN-ELSIF statements.

### Simple CASE

```sql
DECLARE
    v_day NUMBER := 3;
    v_day_name VARCHAR2(20);
BEGIN
    CASE v_day
        WHEN 1 THEN v_day_name := 'Monday';
        WHEN 2 THEN v_day_name := 'Tuesday';
        WHEN 3 THEN v_day_name := 'Wednesday';
        WHEN 4 THEN v_day_name := 'Thursday';
        WHEN 5 THEN v_day_name := 'Friday';
        ELSE v_day_name := 'Weekend';
    END CASE;
    
    DBMS_OUTPUT.PUT_LINE('Day: ' || v_day_name);
END;
/
```

### Searched CASE

```sql
DECLARE
    v_score NUMBER := 85;
    v_grade VARCHAR2(10);
BEGIN
    CASE
        WHEN v_score >= 90 THEN v_grade := 'A';
        WHEN v_score >= 80 THEN v_grade := 'B';
        WHEN v_score >= 70 THEN v_grade := 'C';
        WHEN v_score >= 60 THEN v_grade := 'D';
        ELSE v_grade := 'F';
    END CASE;
    
    DBMS_OUTPUT.PUT_LINE('Score: ' || v_score || ', Grade: ' || v_grade);
END;
/
```

## Loops

### Basic LOOP

The basic LOOP continues until explicitly exited:

```sql
DECLARE
    v_counter NUMBER := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Counter: ' || v_counter);
        v_counter := v_counter + 1;
        EXIT WHEN v_counter > 5;
    END LOOP;
END;
/
```

### WHILE LOOP

```sql
DECLARE
    v_counter NUMBER := 1;
BEGIN
    WHILE v_counter <= 5 LOOP
        DBMS_OUTPUT.PUT_LINE('Counter: ' || v_counter);
        v_counter := v_counter + 1;
    END LOOP;
END;
/
```

### FOR LOOP

FOR loops are the most common type of loop in PL/SQL:

```sql
BEGIN
    FOR i IN 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('Number: ' || i);
    END LOOP;
END;
/
```

#### Reverse FOR LOOP

```sql
BEGIN
    FOR i IN REVERSE 1..5 LOOP
        DBMS_OUTPUT.PUT_LINE('Number: ' || i);
    END LOOP;
END;
/
```

#### FOR LOOP with Variables

```sql
DECLARE
    v_start NUMBER := 2;
    v_end NUMBER := 8;
BEGIN
    FOR i IN v_start..v_end LOOP
        DBMS_OUTPUT.PUT_LINE('Value: ' || i);
    END LOOP;
END;
/
```

### Cursor FOR LOOP

We'll cover this in detail in Lesson 4, but here's a preview:

```sql
BEGIN
    FOR emp_rec IN (SELECT employee_id, first_name, last_name 
                    FROM employees 
                    WHERE ROWNUM <= 5) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.employee_id || ': ' || 
                            emp_rec.first_name || ' ' || emp_rec.last_name);
    END LOOP;
END;
/
```

## Loop Control Statements

### EXIT

Exits the current loop immediately:

```sql
DECLARE
    v_counter NUMBER := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Counter: ' || v_counter);
        v_counter := v_counter + 1;
        IF v_counter > 5 THEN
            EXIT;
        END IF;
    END LOOP;
END;
/
```

### EXIT WHEN

More elegant way to exit a loop:

```sql
DECLARE
    v_counter NUMBER := 1;
BEGIN
    LOOP
        DBMS_OUTPUT.PUT_LINE('Counter: ' || v_counter);
        v_counter := v_counter + 1;
        EXIT WHEN v_counter > 5;
    END LOOP;
END;
/
```

### CONTINUE

Skips the rest of the current iteration and continues with the next:

```sql
BEGIN
    FOR i IN 1..10 LOOP
        IF MOD(i, 2) = 0 THEN
            CONTINUE; -- Skip even numbers
        END IF;
        DBMS_OUTPUT.PUT_LINE('Odd number: ' || i);
    END LOOP;
END;
/
```

### CONTINUE WHEN

```sql
BEGIN
    FOR i IN 1..10 LOOP
        CONTINUE WHEN MOD(i, 2) = 0;
        DBMS_OUTPUT.PUT_LINE('Odd number: ' || i);
    END LOOP;
END;
/
```

## Nested Loops

You can nest loops within other loops:

```sql
BEGIN
    FOR i IN 1..3 LOOP
        DBMS_OUTPUT.PUT_LINE('Outer loop: ' || i);
        FOR j IN 1..2 LOOP
            DBMS_OUTPUT.PUT_LINE('  Inner loop: ' || j);
        END LOOP;
    END LOOP;
END;
/
```

### Example: Multiplication Table

```sql
BEGIN
    FOR i IN 1..5 LOOP
        FOR j IN 1..5 LOOP
            DBMS_OUTPUT.PUT(i || ' x ' || j || ' = ' || (i * j) || '  ');
        END LOOP;
        DBMS_OUTPUT.PUT_LINE(''); -- New line
    END LOOP;
END;
/
```

## Labels

Labels help identify loops and can be used with EXIT and CONTINUE:

```sql
<<outer_loop>>
FOR i IN 1..3 LOOP
    <<inner_loop>>
    FOR j IN 1..3 LOOP
        IF i = 2 AND j = 2 THEN
            EXIT outer_loop; -- Exit outer loop, not just inner
        END IF;
        DBMS_OUTPUT.PUT_LINE('i=' || i || ', j=' || j);
    END LOOP;
END LOOP;
/
```

## Complete Example: Number Guessing Game Logic

```sql
DECLARE
    v_secret_number NUMBER := 7;
    v_guess NUMBER := 5;
    v_attempts NUMBER := 0;
    v_max_attempts NUMBER := 3;
BEGIN
    WHILE v_attempts < v_max_attempts LOOP
        v_attempts := v_attempts + 1;
        
        IF v_guess = v_secret_number THEN
            DBMS_OUTPUT.PUT_LINE('Congratulations! You guessed it in ' || 
                                v_attempts || ' attempt(s)');
            EXIT;
        ELSIF v_guess < v_secret_number THEN
            DBMS_OUTPUT.PUT_LINE('Too low! Attempt ' || v_attempts || 
                                ' of ' || v_max_attempts);
        ELSE
            DBMS_OUTPUT.PUT_LINE('Too high! Attempt ' || v_attempts || 
                                ' of ' || v_max_attempts);
        END IF;
        
        -- Simulate next guess (in real program, this would be user input)
        v_guess := v_guess + 1;
    END LOOP;
    
    IF v_attempts >= v_max_attempts AND v_guess != v_secret_number THEN
        DBMS_OUTPUT.PUT_LINE('Game Over! The number was ' || v_secret_number);
    END IF;
END;
/
```

## Key Points to Remember

1. Always use `END IF` to close IF statements
2. Use `ELSIF` (not `ELSE IF`) for multiple conditions
3. CASE statements are cleaner than multiple IF-THEN-ELSIF
4. FOR loops are preferred when you know the number of iterations
5. Use EXIT WHEN instead of IF-THEN-EXIT when possible
6. Labels help control nested loops

## Practice Exercise

Write a PL/SQL block that:
1. Uses a FOR loop to iterate from 1 to 100
2. For each number, check if it's divisible by 3, 5, or both
3. Print "Fizz" if divisible by 3, "Buzz" if divisible by 5, "FizzBuzz" if divisible by both
4. Otherwise, print the number

## Next Steps

In the next lesson, we'll learn about cursors, which allow you to process multiple rows returned by a SQL query.

