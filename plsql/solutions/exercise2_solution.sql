-- Exercise 2 Solution: Variables and Data Types

SET SERVEROUTPUT ON;

-- Task 1: Circle calculations
DECLARE
    pi CONSTANT NUMBER := 3.14159;
    v_radius NUMBER := 10;
    v_area NUMBER(10,2);
    v_circumference NUMBER(10,2);
BEGIN
    v_area := pi * v_radius * v_radius;
    v_circumference := 2 * pi * v_radius;
    
    DBMS_OUTPUT.PUT_LINE('=== Circle Calculations ===');
    DBMS_OUTPUT.PUT_LINE('Radius: ' || v_radius);
    DBMS_OUTPUT.PUT_LINE('Area: ' || v_area);
    DBMS_OUTPUT.PUT_LINE('Circumference: ' || v_circumference);
END;
/

-- Task 2: Student information
DECLARE
    v_name VARCHAR2(100) := 'Alice Johnson';
    v_age NUMBER := 20;
    v_gpa NUMBER(3,2) := 3.75;
    v_enrollment_date DATE := DATE '2023-09-01';
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Student Information ===');
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Age: ' || v_age);
    DBMS_OUTPUT.PUT_LINE('GPA: ' || v_gpa);
    DBMS_OUTPUT.PUT_LINE('Enrollment Date: ' || TO_CHAR(v_enrollment_date, 'DD-MON-YYYY'));
END;
/

-- Task 3: Using anchored data types
-- Note: Adjust table/column names to match your database schema
DECLARE
    v_employee_id NUMBER := 100;
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    SELECT first_name, last_name, salary
    INTO v_first_name, v_last_name, v_salary
    FROM employees
    WHERE employee_id = v_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('=== Employee Information ===');
    DBMS_OUTPUT.PUT_LINE('Employee ID: ' || v_employee_id);
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_first_name || ' ' || v_last_name);
    DBMS_OUTPUT.PUT_LINE('Salary: $' || v_salary);
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee ID ' || v_employee_id || ' not found');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

