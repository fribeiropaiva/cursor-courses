-- Example 5: Procedures and Functions
-- Demonstrates creating and using procedures and functions

SET SERVEROUTPUT ON;

-- Example 5a: Simple Procedure
CREATE OR REPLACE PROCEDURE greet_employee
    (p_name VARCHAR2,
     p_department VARCHAR2 DEFAULT 'Unknown')
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello, ' || p_name || '!');
    DBMS_OUTPUT.PUT_LINE('Department: ' || p_department);
END greet_employee;
/

-- Example 5b: Function
CREATE OR REPLACE FUNCTION calculate_discount
    (p_amount NUMBER,
     p_discount_rate NUMBER)
RETURN NUMBER
IS
    v_discount NUMBER;
BEGIN
    IF p_discount_rate < 0 OR p_discount_rate > 1 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Discount rate must be between 0 and 1');
    END IF;
    
    v_discount := p_amount * p_discount_rate;
    RETURN v_discount;
END calculate_discount;
/

-- Example 5c: Procedure with OUT parameters
CREATE OR REPLACE PROCEDURE get_employee_info
    (p_employee_id IN NUMBER,
     p_first_name OUT VARCHAR2,
     p_last_name OUT VARCHAR2,
     p_salary OUT NUMBER)
IS
BEGIN
    SELECT first_name, last_name, salary
    INTO p_first_name, p_last_name, p_salary
    FROM employees
    WHERE employee_id = p_employee_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Employee not found');
END get_employee_info;
/

-- Testing the procedures and functions
DECLARE
    v_discount NUMBER;
    v_first_name VARCHAR2(50);
    v_last_name VARCHAR2(50);
    v_salary NUMBER;
BEGIN
    -- Test procedure
    DBMS_OUTPUT.PUT_LINE('=== Testing Procedures and Functions ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    greet_employee('John Doe', 'IT');
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Test function
    v_discount := calculate_discount(1000, 0.15);
    DBMS_OUTPUT.PUT_LINE('Discount on $1000 at 15%: $' || v_discount);
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Test procedure with OUT parameters
    get_employee_info(100, v_first_name, v_last_name, v_salary);
    DBMS_OUTPUT.PUT_LINE('Employee Info:');
    DBMS_OUTPUT.PUT_LINE('  Name: ' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('  Salary: $' || v_salary);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

