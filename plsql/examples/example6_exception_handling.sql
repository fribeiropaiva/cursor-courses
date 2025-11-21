-- Example 6: Exception Handling
-- Demonstrates various exception handling techniques

SET SERVEROUTPUT ON;

-- Example 6a: Handling NO_DATA_FOUND
DECLARE
    v_salary NUMBER;
    v_employee_id NUMBER := 99999; -- Non-existent ID
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Handling NO_DATA_FOUND ===');
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = v_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee ID ' || v_employee_id || ' not found');
END;
/

-- Example 6b: Handling TOO_MANY_ROWS
DECLARE
    v_salary NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Handling TOO_MANY_ROWS ===');
    SELECT salary INTO v_salary
    FROM employees
    WHERE department_id = 50; -- Multiple employees
    
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Query returned multiple rows. Use a cursor instead.');
END;
/

-- Example 6c: Handling ZERO_DIVIDE
DECLARE
    v_result NUMBER;
    v_numerator NUMBER := 100;
    v_denominator NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Handling ZERO_DIVIDE ===');
    v_result := v_numerator / v_denominator;
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Cannot divide by zero');
END;
/

-- Example 6d: User-Defined Exception
DECLARE
    invalid_salary EXCEPTION;
    v_salary NUMBER := -5000;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== User-Defined Exception ===');
    IF v_salary < 0 THEN
        RAISE invalid_salary;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Salary is valid: $' || v_salary);
EXCEPTION
    WHEN invalid_salary THEN
        DBMS_OUTPUT.PUT_LINE('Error: Salary cannot be negative');
END;
/

-- Example 6e: RAISE_APPLICATION_ERROR
CREATE OR REPLACE PROCEDURE validate_salary
    (p_salary NUMBER)
IS
BEGIN
    IF p_salary < 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be negative');
    ELSIF p_salary > 1000000 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Salary exceeds maximum limit');
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Salary is valid: $' || p_salary);
END validate_salary;
/

-- Testing validate_salary
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Testing RAISE_APPLICATION_ERROR ===');
    validate_salary(50000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/

-- Example 6f: Multiple Exception Handlers
DECLARE
    v_employee_id NUMBER := 100;
    v_salary NUMBER;
    v_department_name VARCHAR2(50);
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Multiple Exception Handlers ===');
    
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = v_employee_id;
    
    SELECT department_name INTO v_department_name
    FROM departments d
    JOIN employees e ON d.department_id = e.department_id
    WHERE e.employee_id = v_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Employee ID: ' || v_employee_id);
    DBMS_OUTPUT.PUT_LINE('Salary: $' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Department: ' || v_department_name);
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee or department not found');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Multiple rows returned');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLCODE || ' - ' || SQLERRM);
END;
/

