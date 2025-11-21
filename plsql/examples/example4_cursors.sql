-- Example 4: Cursors
-- Demonstrates explicit cursors and cursor FOR loops
-- Note: This example assumes you have an employees table
-- Adjust table/column names to match your database schema

SET SERVEROUTPUT ON;

-- Example 4a: Basic Explicit Cursor
DECLARE
    CURSOR c_employees IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE salary > 5000
        ORDER BY salary DESC;
    
    v_emp_id employees.employee_id%TYPE;
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Employees with Salary > 5000 ===');
    OPEN c_employees;
    
    LOOP
        FETCH c_employees INTO v_emp_id, v_first_name, v_last_name, v_salary;
        EXIT WHEN c_employees%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE(v_emp_id || ': ' || v_first_name || ' ' || 
                            v_last_name || ' - $' || v_salary);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total rows: ' || c_employees%ROWCOUNT);
    CLOSE c_employees;
END;
/

-- Example 4b: Cursor FOR Loop
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Using Cursor FOR Loop ===');
    FOR emp_rec IN (
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE ROWNUM <= 5
        ORDER BY employee_id
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.employee_id || ': ' || 
                            emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
END;
/

-- Example 4c: Parameterized Cursor
DECLARE
    CURSOR c_employees_by_dept(p_dept_id NUMBER) IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE department_id = p_dept_id
        ORDER BY salary DESC;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Employees by Department ===');
    FOR emp_rec IN c_employees_by_dept(50) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
END;
/

