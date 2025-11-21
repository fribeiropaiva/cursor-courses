# Lesson 6: Exception Handling

Exception handling allows you to gracefully handle errors and unexpected situations in your PL/SQL programs. Proper exception handling makes your code more robust and user-friendly.

## What are Exceptions?

An exception is an error condition that occurs during program execution. PL/SQL provides mechanisms to handle these exceptions so your program can continue or terminate gracefully.

## Exception Handling Structure

```sql
BEGIN
    -- Executable statements
EXCEPTION
    WHEN exception1 THEN
        -- Handler for exception1
    WHEN exception2 THEN
        -- Handler for exception2
    WHEN OTHERS THEN
        -- Handler for any other exception
END;
/
```

## Types of Exceptions

### 1. Predefined Exceptions
Oracle provides many predefined exceptions for common errors.

### 2. User-Defined Exceptions
You can define your own exceptions for application-specific errors.

## Predefined Exceptions

### Common Predefined Exceptions

#### NO_DATA_FOUND
Raised when a SELECT INTO statement returns no rows:

```sql
DECLARE
    v_salary NUMBER;
BEGIN
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = 99999; -- Non-existent ID
    
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found');
END;
/
```

#### TOO_MANY_ROWS
Raised when a SELECT INTO statement returns more than one row:

```sql
DECLARE
    v_salary NUMBER;
BEGIN
    SELECT salary INTO v_salary
    FROM employees
    WHERE department_id = 50; -- Multiple employees
    
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Query returned multiple rows');
END;
/
```

#### ZERO_DIVIDE
Raised when attempting to divide by zero:

```sql
DECLARE
    v_result NUMBER;
    v_numerator NUMBER := 10;
    v_denominator NUMBER := 0;
BEGIN
    v_result := v_numerator / v_denominator;
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Cannot divide by zero');
END;
/
```

#### DUP_VAL_ON_INDEX
Raised when attempting to insert a duplicate value in a unique column:

```sql
DECLARE
    v_employee_id NUMBER := 100; -- Assuming 100 already exists
BEGIN
    INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
    VALUES (v_employee_id, 'John', 'Doe', 'john.doe@example.com', SYSDATE, 'IT_PROG');
    
    DBMS_OUTPUT.PUT_LINE('Employee inserted');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Duplicate employee ID');
END;
/
```

#### VALUE_ERROR
Raised when a conversion or constraint error occurs:

```sql
DECLARE
    v_number NUMBER;
BEGIN
    v_number := 'ABC'; -- Invalid conversion
    DBMS_OUTPUT.PUT_LINE('Number: ' || v_number);
EXCEPTION
    WHEN VALUE_ERROR THEN
        DBMS_OUTPUT.PUT_LINE('Invalid value conversion');
END;
/
```

### Complete Example with Multiple Exceptions

```sql
DECLARE
    v_employee_id NUMBER := 100;
    v_salary NUMBER;
    v_department_name VARCHAR2(50);
BEGIN
    -- Get employee salary
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = v_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
    
    -- Get department name
    SELECT department_name INTO v_department_name
    FROM departments d
    JOIN employees e ON d.department_id = e.department_id
    WHERE e.employee_id = v_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Department: ' || v_department_name);
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee or department not found');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Multiple rows returned');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred');
END;
/
```

## User-Defined Exceptions

### Declaring User-Defined Exceptions

```sql
DECLARE
    -- Declare exception
    invalid_salary EXCEPTION;
    
    v_salary NUMBER := -1000;
BEGIN
    -- Raise exception if condition is met
    IF v_salary < 0 THEN
        RAISE invalid_salary;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Salary is valid');
EXCEPTION
    WHEN invalid_salary THEN
        DBMS_OUTPUT.PUT_LINE('Error: Salary cannot be negative');
END;
/
```

### Exceptions with Error Codes

You can associate error codes with user-defined exceptions:

```sql
DECLARE
    invalid_salary EXCEPTION;
    PRAGMA EXCEPTION_INIT(invalid_salary, -20001);
    
    v_salary NUMBER := -1000;
BEGIN
    IF v_salary < 0 THEN
        RAISE invalid_salary;
    END IF;
EXCEPTION
    WHEN invalid_salary THEN
        DBMS_OUTPUT.PUT_LINE('Error -20001: Invalid salary');
END;
/
```

### Complete Example: Salary Validation

```sql
DECLARE
    -- User-defined exceptions
    salary_too_low EXCEPTION;
    salary_too_high EXCEPTION;
    
    v_salary NUMBER := 15000;
    v_min_salary NUMBER := 2000;
    v_max_salary NUMBER := 50000;
BEGIN
    IF v_salary < v_min_salary THEN
        RAISE salary_too_low;
    ELSIF v_salary > v_max_salary THEN
        RAISE salary_too_high;
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Salary is valid: $' || v_salary);
    
EXCEPTION
    WHEN salary_too_low THEN
        DBMS_OUTPUT.PUT_LINE('Error: Salary $' || v_salary || 
                            ' is below minimum $' || v_min_salary);
    WHEN salary_too_high THEN
        DBMS_OUTPUT.PUT_LINE('Error: Salary $' || v_salary || 
                            ' exceeds maximum $' || v_max_salary);
END;
/
```

## RAISE_APPLICATION_ERROR

Use `RAISE_APPLICATION_ERROR` to raise user-defined errors with custom error messages:

```sql
DECLARE
    v_employee_id NUMBER := 100;
    v_salary NUMBER;
BEGIN
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = v_employee_id;
    
    IF v_salary < 3000 THEN
        RAISE_APPLICATION_ERROR(-20001, 
            'Employee salary is too low: $' || v_salary);
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('Salary is acceptable');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Employee not found');
END;
/
```

**Note**: Error codes must be between -20000 and -20999.

## Exception Propagation

Exceptions propagate from inner blocks to outer blocks if not handled:

```sql
DECLARE
    v_result NUMBER;
BEGIN
    BEGIN
        -- Inner block
        v_result := 10 / 0;
    EXCEPTION
        WHEN ZERO_DIVIDE THEN
            DBMS_OUTPUT.PUT_LINE('Handled in inner block');
            RAISE; -- Re-raise the exception
    END;
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Handled in outer block');
END;
/
```

## SQLCODE and SQLERRM

`SQLCODE` returns the error code, and `SQLERRM` returns the error message:

```sql
DECLARE
    v_salary NUMBER;
BEGIN
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = 99999;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error Code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Error Message: ' || SQLERRM);
END;
/
```

## Exception Handling in Procedures and Functions

```sql
CREATE OR REPLACE PROCEDURE update_employee_salary
    (p_employee_id IN NUMBER,
     p_new_salary IN NUMBER)
IS
    invalid_salary EXCEPTION;
    v_current_salary NUMBER;
BEGIN
    -- Validate salary
    IF p_new_salary < 0 THEN
        RAISE invalid_salary;
    END IF;
    
    -- Get current salary
    SELECT salary INTO v_current_salary
    FROM employees
    WHERE employee_id = p_employee_id;
    
    -- Update salary
    UPDATE employees
    SET salary = p_new_salary
    WHERE employee_id = p_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Salary updated from $' || v_current_salary || 
                        ' to $' || p_new_salary);
    
EXCEPTION
    WHEN invalid_salary THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be negative');
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 'Employee not found');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20003, 'Unexpected error: ' || SQLERRM);
END update_employee_salary;
/

-- Testing the procedure
BEGIN
    update_employee_salary(100, 55000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
```

## Best Practices

1. **Handle specific exceptions first**, then use `WHEN OTHERS` as a catch-all
2. **Always handle `NO_DATA_FOUND`** when using SELECT INTO
3. **Use `RAISE_APPLICATION_ERROR`** for user-defined errors with meaningful messages
4. **Log errors** for debugging purposes
5. **Don't use empty exception handlers** - at least log the error
6. **Re-raise exceptions** when appropriate using `RAISE`
7. **Use `SQLCODE` and `SQLERRM`** in `WHEN OTHERS` handler for debugging

## Complete Example: Robust Employee Management

```sql
CREATE OR REPLACE PROCEDURE process_employee_bonus
    (p_employee_id IN NUMBER,
     p_bonus_percentage IN NUMBER)
IS
    -- Exceptions
    invalid_percentage EXCEPTION;
    employee_not_found EXCEPTION;
    
    v_salary NUMBER;
    v_bonus NUMBER;
    v_new_salary NUMBER;
BEGIN
    -- Validate percentage
    IF p_bonus_percentage < 0 OR p_bonus_percentage > 1 THEN
        RAISE invalid_percentage;
    END IF;
    
    -- Get employee salary
    SELECT salary INTO v_salary
    FROM employees
    WHERE employee_id = p_employee_id;
    
    -- Calculate bonus
    v_bonus := v_salary * p_bonus_percentage;
    v_new_salary := v_salary + v_bonus;
    
    -- Update salary
    UPDATE employees
    SET salary = v_new_salary
    WHERE employee_id = p_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Employee: ' || p_employee_id);
    DBMS_OUTPUT.PUT_LINE('Old Salary: $' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Bonus: $' || v_bonus);
    DBMS_OUTPUT.PUT_LINE('New Salary: $' || v_new_salary);
    
EXCEPTION
    WHEN invalid_percentage THEN
        RAISE_APPLICATION_ERROR(-20001, 
            'Bonus percentage must be between 0 and 1');
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20002, 
            'Employee ID ' || p_employee_id || ' not found');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLCODE || ' - ' || SQLERRM);
        RAISE;
END process_employee_bonus;
/

-- Test with valid data
BEGIN
    process_employee_bonus(100, 0.10);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
```

## Key Points to Remember

1. Always include exception handlers in production code
2. Handle specific exceptions before `WHEN OTHERS`
3. Use `RAISE_APPLICATION_ERROR` for user-defined errors
4. `SQLCODE` and `SQLERRM` provide error information
5. Exceptions propagate if not handled
6. Use `RAISE` to re-raise exceptions
7. Never leave exception handlers empty

## Practice Exercise

Create a procedure that:
1. Accepts an employee ID and new salary
2. Validates that the salary is positive and within a reasonable range (2000-100000)
3. Checks if the employee exists
4. Updates the salary
5. Handles all possible exceptions appropriately

## Course Completion

Congratulations! You've completed the Introduction to PL/SQL course. You now understand:

- PL/SQL block structure
- Variables and data types
- Control structures
- Cursors
- Procedures and functions
- Exception handling

Continue practicing with the exercises and examples provided. Good luck with your PL/SQL journey!

