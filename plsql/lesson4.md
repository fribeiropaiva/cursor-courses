# Lesson 4: Cursors

## What are Cursors?

A cursor is a pointer to a context area (a memory area) that contains the result set of a SQL statement. Cursors allow you to process rows returned by a SELECT statement one at a time.

## Types of Cursors

### 1. Implicit Cursors
Oracle automatically creates implicit cursors for all SQL statements (INSERT, UPDATE, DELETE, SELECT INTO).

### 2. Explicit Cursors
You explicitly declare and control explicit cursors for queries that return multiple rows.

## Implicit Cursors

Oracle automatically manages implicit cursors. You can access their attributes:

```sql
DECLARE
    v_emp_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_emp_count
    FROM employees;
    
    -- Check implicit cursor attributes
    DBMS_OUTPUT.PUT_LINE('Rows affected: ' || SQL%ROWCOUNT);
    
    IF SQL%FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Query found rows');
    END IF;
END;
/
```

### Implicit Cursor Attributes

- **SQL%FOUND**: Returns TRUE if the last SQL statement affected one or more rows
- **SQL%NOTFOUND**: Returns TRUE if the last SQL statement did not affect any rows
- **SQL%ROWCOUNT**: Returns the number of rows affected by the last SQL statement
- **SQL%ISOPEN**: Always FALSE for implicit cursors (they close immediately)

```sql
DECLARE
    v_employee_id NUMBER := 100;
    v_salary NUMBER;
BEGIN
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = v_employee_id;
    
    IF SQL%FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee found. Salary: ' || v_salary);
    END IF;
    
    -- Update example
    UPDATE employees
    SET salary = salary * 1.1
    WHERE employee_id = v_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Rows updated: ' || SQL%ROWCOUNT);
END;
/
```

## Explicit Cursors

Explicit cursors are declared, opened, fetched, and closed manually.

### Steps to Use Explicit Cursors:

1. **DECLARE** the cursor
2. **OPEN** the cursor
3. **FETCH** data from the cursor
4. **CLOSE** the cursor

### Basic Explicit Cursor Example

```sql
DECLARE
    -- Step 1: Declare the cursor
    CURSOR c_employees IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE salary > 5000
        ORDER BY salary DESC;
    
    -- Declare variables to hold cursor data
    v_emp_id employees.employee_id%TYPE;
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    -- Step 2: Open the cursor
    OPEN c_employees;
    
    -- Step 3: Fetch data
    LOOP
        FETCH c_employees INTO v_emp_id, v_first_name, v_last_name, v_salary;
        EXIT WHEN c_employees%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE(v_emp_id || ': ' || v_first_name || ' ' || 
                            v_last_name || ' - $' || v_salary);
    END LOOP;
    
    -- Step 4: Close the cursor
    CLOSE c_employees;
END;
/
```

## Cursor Attributes

Explicit cursors have similar attributes to implicit cursors:

- **cursor_name%FOUND**: TRUE if the last FETCH returned a row
- **cursor_name%NOTFOUND**: TRUE if the last FETCH did not return a row
- **cursor_name%ROWCOUNT**: Number of rows fetched so far
- **cursor_name%ISOPEN**: TRUE if the cursor is open

```sql
DECLARE
    CURSOR c_employees IS
        SELECT employee_id, first_name, last_name
        FROM employees
        WHERE ROWNUM <= 5;
    
    v_emp_id employees.employee_id%TYPE;
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
BEGIN
    OPEN c_employees;
    
    LOOP
        FETCH c_employees INTO v_emp_id, v_first_name, v_last_name;
        EXIT WHEN c_employees%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Row ' || c_employees%ROWCOUNT || ': ' || 
                            v_first_name || ' ' || v_last_name);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('Total rows processed: ' || c_employees%ROWCOUNT);
    
    CLOSE c_employees;
END;
/
```

## Cursor FOR Loop

The Cursor FOR Loop automatically handles opening, fetching, and closing the cursor:

```sql
DECLARE
    CURSOR c_employees IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE salary > 5000
        ORDER BY salary DESC;
BEGIN
    FOR emp_rec IN c_employees LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.employee_id || ': ' || 
                            emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
END;
/
```

### Inline Cursor FOR Loop

You can define the cursor directly in the FOR loop:

```sql
BEGIN
    FOR emp_rec IN (
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE salary > 5000
        ORDER BY salary DESC
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.employee_id || ': ' || 
                            emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
END;
/
```

## Parameterized Cursors

Cursors can accept parameters to make them more flexible:

```sql
DECLARE
    CURSOR c_employees(p_dept_id NUMBER, p_min_salary NUMBER) IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE department_id = p_dept_id
        AND salary >= p_min_salary
        ORDER BY salary DESC;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Department 50, Salary >= 5000 ---');
    FOR emp_rec IN c_employees(50, 5000) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('--- Department 60, Salary >= 6000 ---');
    FOR emp_rec IN c_employees(60, 6000) LOOP
        DBMS_OUTPUT.PUT_LINE(emp_rec.first_name || ' ' || emp_rec.last_name || 
                            ' - $' || emp_rec.salary);
    END LOOP;
END;
/
```

## Cursor Variables (REF CURSORS)

Cursor variables (REF CURSORS) are more flexible and can be passed between procedures:

```sql
DECLARE
    TYPE emp_cursor_type IS REF CURSOR;
    c_employees emp_cursor_type;
    
    v_emp_id employees.employee_id%TYPE;
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
BEGIN
    OPEN c_employees FOR
        SELECT employee_id, first_name, last_name
        FROM employees
        WHERE ROWNUM <= 5;
    
    LOOP
        FETCH c_employees INTO v_emp_id, v_first_name, v_last_name;
        EXIT WHEN c_employees%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_emp_id || ': ' || v_first_name || ' ' || v_last_name);
    END LOOP;
    
    CLOSE c_employees;
END;
/
```

## Updating Rows Using Cursors

You can update or delete rows using the `WHERE CURRENT OF` clause:

```sql
DECLARE
    CURSOR c_employees IS
        SELECT employee_id, salary
        FROM employees
        WHERE department_id = 50
        FOR UPDATE OF salary; -- Lock rows for update
    
    v_new_salary NUMBER;
BEGIN
    FOR emp_rec IN c_employees LOOP
        v_new_salary := emp_rec.salary * 1.1; -- 10% raise
        
        UPDATE employees
        SET salary = v_new_salary
        WHERE CURRENT OF c_employees;
        
        DBMS_OUTPUT.PUT_LINE('Updated employee ' || emp_rec.employee_id || 
                            ' salary to ' || v_new_salary);
    END LOOP;
    
    COMMIT;
END;
/
```

## Complete Example: Salary Report

```sql
DECLARE
    CURSOR c_departments IS
        SELECT DISTINCT department_id
        FROM employees
        WHERE department_id IS NOT NULL
        ORDER BY department_id;
    
    CURSOR c_employees(p_dept_id NUMBER) IS
        SELECT employee_id, first_name, last_name, salary
        FROM employees
        WHERE department_id = p_dept_id
        ORDER BY salary DESC;
    
    v_total_salary NUMBER;
    v_avg_salary NUMBER;
    v_count NUMBER;
BEGIN
    FOR dept_rec IN c_departments LOOP
        DBMS_OUTPUT.PUT_LINE('=== Department ' || dept_rec.department_id || ' ===');
        
        v_total_salary := 0;
        v_count := 0;
        
        FOR emp_rec IN c_employees(dept_rec.department_id) LOOP
            DBMS_OUTPUT.PUT_LINE('  ' || emp_rec.first_name || ' ' || 
                                emp_rec.last_name || ' - $' || emp_rec.salary);
            v_total_salary := v_total_salary + emp_rec.salary;
            v_count := v_count + 1;
        END LOOP;
        
        IF v_count > 0 THEN
            v_avg_salary := v_total_salary / v_count;
            DBMS_OUTPUT.PUT_LINE('  Total: $' || v_total_salary || 
                                ', Average: $' || ROUND(v_avg_salary, 2) || 
                                ', Count: ' || v_count);
        END IF;
        
        DBMS_OUTPUT.PUT_LINE('');
    END LOOP;
END;
/
```

## Key Points to Remember

1. Use implicit cursors for single-row queries (SELECT INTO)
2. Use explicit cursors for multi-row queries
3. Always close explicit cursors when done
4. Cursor FOR loops automatically handle OPEN, FETCH, and CLOSE
5. Use parameterized cursors for reusable queries
6. Use `WHERE CURRENT OF` to update/delete the current row
7. Check cursor attributes (`%FOUND`, `%NOTFOUND`) to control loop execution

## Practice Exercise

Write a PL/SQL block that:
1. Declares a cursor to fetch employees from a specific department
2. Calculates the total and average salary for that department
3. Displays each employee's name and salary
4. Displays the department summary (total, average, count)

## Next Steps

In the next lesson, we'll learn about procedures and functions, which allow you to create reusable code blocks.

