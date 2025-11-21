-- Exercise 5 Solution: Procedures and Functions

SET SERVEROUTPUT ON;

-- Task 1: Temperature Converter Function
CREATE OR REPLACE FUNCTION fahrenheit_to_celsius
    (p_fahrenheit NUMBER)
RETURN NUMBER
IS
    v_celsius NUMBER;
BEGIN
    v_celsius := (p_fahrenheit - 32) * 5 / 9;
    RETURN ROUND(v_celsius, 2);
END fahrenheit_to_celsius;
/

-- Testing the function
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Temperature Converter ===');
    DBMS_OUTPUT.PUT_LINE('32°F = ' || fahrenheit_to_celsius(32) || '°C');
    DBMS_OUTPUT.PUT_LINE('68°F = ' || fahrenheit_to_celsius(68) || '°C');
    DBMS_OUTPUT.PUT_LINE('100°F = ' || fahrenheit_to_celsius(100) || '°C');
END;
/

-- Task 2: Employee Salary Procedure
CREATE OR REPLACE PROCEDURE update_employee_salary
    (p_employee_id IN NUMBER)
IS
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    v_old_salary employees.salary%TYPE;
    v_new_salary employees.salary%TYPE;
    v_raise_percentage NUMBER := 0.10; -- 10% raise
BEGIN
    -- Get current employee information
    SELECT first_name, last_name, salary
    INTO v_first_name, v_last_name, v_old_salary
    FROM employees
    WHERE employee_id = p_employee_id;
    
    -- Calculate new salary
    v_new_salary := v_old_salary * (1 + v_raise_percentage);
    
    -- Update salary (commented out to avoid actual changes)
    -- UPDATE employees
    -- SET salary = v_new_salary
    -- WHERE employee_id = p_employee_id;
    
    -- Display results
    DBMS_OUTPUT.PUT_LINE('=== Employee Salary Update ===');
    DBMS_OUTPUT.PUT_LINE('Employee: ' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('Old Salary: $' || v_old_salary);
    DBMS_OUTPUT.PUT_LINE('New Salary: $' || ROUND(v_new_salary, 2));
    DBMS_OUTPUT.PUT_LINE('Raise: ' || (v_raise_percentage * 100) || '%');
    
    -- Uncomment to commit
    -- COMMIT;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Employee ID ' || p_employee_id || ' not found');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20002, 'Error updating salary: ' || SQLERRM);
END update_employee_salary;
/

-- Testing the procedure
BEGIN
    update_employee_salary(100);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Task 3: Calculator Functions
CREATE OR REPLACE FUNCTION add_numbers
    (p_num1 NUMBER,
     p_num2 NUMBER)
RETURN NUMBER
IS
BEGIN
    RETURN p_num1 + p_num2;
END add_numbers;
/

CREATE OR REPLACE FUNCTION multiply_numbers
    (p_num1 NUMBER,
     p_num2 NUMBER)
RETURN NUMBER
IS
BEGIN
    RETURN p_num1 * p_num2;
END multiply_numbers;
/

CREATE OR REPLACE FUNCTION power_of
    (p_base NUMBER,
     p_exponent NUMBER)
RETURN NUMBER
IS
    v_result NUMBER := 1;
BEGIN
    IF p_exponent < 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Exponent must be non-negative');
    END IF;
    
    FOR i IN 1..p_exponent LOOP
        v_result := v_result * p_base;
    END LOOP;
    
    RETURN v_result;
END power_of;
/

-- Testing calculator functions
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Calculator Functions ===');
    DBMS_OUTPUT.PUT_LINE('10 + 5 = ' || add_numbers(10, 5));
    DBMS_OUTPUT.PUT_LINE('10 * 5 = ' || multiply_numbers(10, 5));
    DBMS_OUTPUT.PUT_LINE('2^8 = ' || power_of(2, 8));
    DBMS_OUTPUT.PUT_LINE('5^3 = ' || power_of(5, 3));
END;
/

-- Task 4: Employee Information Procedure
CREATE OR REPLACE PROCEDURE get_employee_info
    (p_employee_id IN NUMBER,
     p_first_name OUT VARCHAR2,
     p_last_name OUT VARCHAR2,
     p_salary OUT NUMBER,
     p_department_name OUT VARCHAR2)
IS
BEGIN
    SELECT e.first_name, e.last_name, e.salary, d.department_name
    INTO p_first_name, p_last_name, p_salary, p_department_name
    FROM employees e
    LEFT JOIN departments d ON e.department_id = d.department_id
    WHERE e.employee_id = p_employee_id;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Employee ID ' || p_employee_id || ' not found');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20002, 'Error retrieving employee info: ' || SQLERRM);
END get_employee_info;
/

-- Testing the procedure
DECLARE
    v_first_name VARCHAR2(50);
    v_last_name VARCHAR2(50);
    v_salary NUMBER;
    v_department_name VARCHAR2(50);
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Employee Information ===');
    
    get_employee_info(100, v_first_name, v_last_name, v_salary, v_department_name);
    
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('Salary: $' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Department: ' || NVL(v_department_name, 'No Department'));
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

