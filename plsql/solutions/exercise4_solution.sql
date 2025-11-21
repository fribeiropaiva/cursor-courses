-- Exercise 4 Solution: Cursors

SET SERVEROUTPUT ON;

-- Task 1: Employee List with Explicit Cursor
DECLARE
    CURSOR c_employees IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE ROWNUM <= 10
        ORDER BY employee_id;
    
    v_emp_id employees.employee_id%TYPE;
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Employee List ===');
    
    OPEN c_employees;
    
    LOOP
        FETCH c_employees INTO v_emp_id, v_first_name, v_last_name, v_salary;
        EXIT WHEN c_employees%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE(v_emp_id || ': ' || v_first_name || ' ' || 
                            v_last_name || ' - $' || v_salary);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total employees processed: ' || c_employees%ROWCOUNT);
    
    CLOSE c_employees;
END;
/

-- Task 2: Department Summary
DECLARE
    CURSOR c_departments IS
        SELECT DISTINCT department_id
        FROM employees
        WHERE department_id IS NOT NULL
        ORDER BY department_id;
    
    v_dept_id NUMBER;
    v_emp_count NUMBER;
    v_total_salary NUMBER;
    v_avg_salary NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Department Summary ===');
    
    FOR dept_rec IN c_departments LOOP
        v_dept_id := dept_rec.department_id;
        
        SELECT COUNT(*), NVL(SUM(salary), 0), NVL(AVG(salary), 0)
        INTO v_emp_count, v_total_salary, v_avg_salary
        FROM employees
        WHERE department_id = v_dept_id;
        
        DBMS_OUTPUT.PUT_LINE('Department ' || v_dept_id || ':');
        DBMS_OUTPUT.PUT_LINE('  Employees: ' || v_emp_count);
        DBMS_OUTPUT.PUT_LINE('  Total Salary: $' || ROUND(v_total_salary, 2));
        DBMS_OUTPUT.PUT_LINE('  Average Salary: $' || ROUND(v_avg_salary, 2));
        DBMS_OUTPUT.PUT_LINE('');
    END LOOP;
END;
/

-- Task 3: Parameterized Cursor
DECLARE
    CURSOR c_high_salary_employees(p_min_salary NUMBER) IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE salary >= p_min_salary
        ORDER BY salary DESC;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Employees with Salary >= 8000 ===');
    FOR emp_rec IN c_high_salary_employees(8000) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== Employees with Salary >= 10000 ===');
    FOR emp_rec IN c_high_salary_employees(10000) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
END;
/

-- Task 4: Salary Update with Cursor
-- Note: This will actually update the database. Use with caution!
DECLARE
    CURSOR c_employees IS
        SELECT employee_id, salary
        FROM employees
        WHERE department_id = 50
        FOR UPDATE OF salary;
    
    v_new_salary NUMBER;
    v_raise_percentage NUMBER := 0.05; -- 5% raise
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== Salary Update (5% Raise) ===');
    DBMS_OUTPUT.PUT_LINE('Note: This is a demonstration. Comment out UPDATE to avoid changes.');
    
    FOR emp_rec IN c_employees LOOP
        v_new_salary := emp_rec.salary * (1 + v_raise_percentage);
        
        -- Uncomment the following lines to actually update
        -- UPDATE employees
        -- SET salary = v_new_salary
        -- WHERE CURRENT OF c_employees;
        
        DBMS_OUTPUT.PUT_LINE('Employee ' || emp_rec.employee_id || ':');
        DBMS_OUTPUT.PUT_LINE('  Old Salary: $' || emp_rec.salary);
        DBMS_OUTPUT.PUT_LINE('  New Salary: $' || ROUND(v_new_salary, 2));
        DBMS_OUTPUT.PUT_LINE('');
    END LOOP;
    
    -- Uncomment to commit changes
    -- COMMIT;
END;
/

