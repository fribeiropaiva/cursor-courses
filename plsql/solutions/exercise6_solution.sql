-- Exercise 6 Solution: Exception Handling

SET SERVEROUTPUT ON;

-- Task 1: Safe Division
CREATE OR REPLACE PROCEDURE safe_divide
    (p_numerator NUMBER,
     p_denominator NUMBER)
IS
    v_result NUMBER;
BEGIN
    IF p_denominator = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Cannot divide by zero');
    END IF;
    
    v_result := p_numerator / p_denominator;
    DBMS_OUTPUT.PUT_LINE(p_numerator || ' / ' || p_denominator || ' = ' || v_result);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END safe_divide;
/

-- Testing safe division
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Safe Division ===');
    safe_divide(100, 5);
    safe_divide(100, 0);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Outer handler: ' || SQLERRM);
END;
/

-- Task 2: Employee Lookup with Exception Handling
CREATE OR REPLACE PROCEDURE lookup_employee
    (p_employee_id IN NUMBER)
IS
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    SELECT first_name, last_name, salary
    INTO v_first_name, v_last_name, v_salary
    FROM employees
    WHERE employee_id = p_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('=== Employee Found ===');
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('Salary: $' || v_salary);
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 
            'Employee ID ' || p_employee_id || ' not found');
    WHEN TOO_MANY_ROWS THEN
        RAISE_APPLICATION_ERROR(-20002, 
            'Multiple employees found with ID ' || p_employee_id);
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20003, 
            'Unexpected error: ' || SQLERRM);
END lookup_employee;
/

-- Testing employee lookup
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Employee Lookup ===');
    lookup_employee(100);
    lookup_employee(99999); -- Non-existent
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Task 3: Salary Validator
CREATE OR REPLACE PROCEDURE validate_salary
    (p_salary NUMBER)
IS
    salary_negative EXCEPTION;
    salary_too_low EXCEPTION;
    salary_too_high EXCEPTION;
    
    min_salary CONSTANT NUMBER := 2000;
    max_salary CONSTANT NUMBER := 100000;
BEGIN
    IF p_salary < 0 THEN
        RAISE salary_negative;
    ELSIF p_salary < min_salary THEN
        RAISE salary_too_low;
    ELSIF p_salary > max_salary THEN
        RAISE salary_too_high;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Salary $' || p_salary || ' is valid');
    
EXCEPTION
    WHEN salary_negative THEN
        RAISE_APPLICATION_ERROR(-20001, 
            'Salary cannot be negative. Provided: $' || p_salary);
    WHEN salary_too_low THEN
        RAISE_APPLICATION_ERROR(-20002, 
            'Salary $' || p_salary || ' is below minimum $' || min_salary);
    WHEN salary_too_high THEN
        RAISE_APPLICATION_ERROR(-20003, 
            'Salary $' || p_salary || ' exceeds maximum $' || max_salary);
END validate_salary;
/

-- Testing salary validator
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Salary Validation ===');
    validate_salary(50000);
    validate_salary(-1000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    validate_salary(1000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    validate_salary(200000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Task 4: Complete Employee Update Procedure
CREATE OR REPLACE PROCEDURE update_employee_salary_complete
    (p_employee_id IN NUMBER,
     p_new_salary IN NUMBER)
IS
    v_old_salary employees.salary%TYPE;
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    
    min_salary CONSTANT NUMBER := 2000;
    max_salary CONSTANT NUMBER := 100000;
BEGIN
    -- Validate salary
    IF p_new_salary < 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 
            'Salary cannot be negative. Provided: $' || p_new_salary);
    ELSIF p_new_salary < min_salary THEN
        RAISE_APPLICATION_ERROR(-20002, 
            'Salary $' || p_new_salary || ' is below minimum $' || min_salary);
    ELSIF p_new_salary > max_salary THEN
        RAISE_APPLICATION_ERROR(-20003, 
            'Salary $' || p_new_salary || ' exceeds maximum $' || max_salary);
    END IF;
    
    -- Check if employee exists and get current salary
    SELECT first_name, last_name, salary
    INTO v_first_name, v_last_name, v_old_salary
    FROM employees
    WHERE employee_id = p_employee_id;
    
    -- Update salary (commented out to avoid actual changes)
    -- UPDATE employees
    -- SET salary = p_new_salary
    -- WHERE employee_id = p_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('=== Salary Update Successful ===');
    DBMS_OUTPUT.PUT_LINE('Employee: ' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('Old Salary: $' || v_old_salary);
    DBMS_OUTPUT.PUT_LINE('New Salary: $' || p_new_salary);
    
    -- Uncomment to commit
    -- COMMIT;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20004, 
            'Employee ID ' || p_employee_id || ' not found');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error occurred:');
        DBMS_OUTPUT.PUT_LINE('  Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('  Error Message: ' || SQLERRM);
        RAISE;
END update_employee_salary_complete;
/

-- Testing complete employee update
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Complete Employee Update ===');
    update_employee_salary_complete(100, 55000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    update_employee_salary_complete(100, -5000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    update_employee_salary_complete(99999, 50000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

