# Lesson 5: Procedures and Functions

Procedures and functions are named PL/SQL blocks that can be stored in the database and reused. They help modularize code and improve maintainability.

## Procedures

A procedure is a subprogram that performs a specific action. It may or may not return values through parameters.

### Creating a Procedure

```sql
CREATE OR REPLACE PROCEDURE procedure_name
    (parameter1 [IN|OUT|IN OUT] datatype,
     parameter2 [IN|OUT|IN OUT] datatype, ...)
IS
    -- Local variable declarations
BEGIN
    -- Executable statements
[EXCEPTION]
    -- Exception handlers
END procedure_name;
/
```

### Simple Procedure Example

```sql
CREATE OR REPLACE PROCEDURE display_message
    (p_message VARCHAR2)
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Message: ' || p_message);
END display_message;
/

-- Calling the procedure
BEGIN
    display_message('Hello from procedure!');
END;
/
```

### Procedure with Multiple Parameters

```sql
CREATE OR REPLACE PROCEDURE calculate_total
    (p_price NUMBER,
     p_quantity NUMBER,
     p_total OUT NUMBER)
IS
    v_tax_rate NUMBER := 0.10;
    v_subtotal NUMBER;
BEGIN
    v_subtotal := p_price * p_quantity;
    p_total := v_subtotal + (v_subtotal * v_tax_rate);
END calculate_total;
/

-- Calling the procedure
DECLARE
    v_result NUMBER;
BEGIN
    calculate_total(100, 5, v_result);
    DBMS_OUTPUT.PUT_LINE('Total: $' || v_result);
END;
/
```

## Functions

A function is similar to a procedure but must return a value using the RETURN statement.

### Creating a Function

```sql
CREATE OR REPLACE FUNCTION function_name
    (parameter1 [IN] datatype,
     parameter2 [IN] datatype, ...)
RETURN return_datatype
IS
    -- Local variable declarations
BEGIN
    -- Executable statements
    RETURN value;
[EXCEPTION]
    -- Exception handlers
END function_name;
/
```

### Simple Function Example

```sql
CREATE OR REPLACE FUNCTION calculate_area
    (p_radius NUMBER)
RETURN NUMBER
IS
    pi CONSTANT NUMBER := 3.14159;
BEGIN
    RETURN pi * p_radius * p_radius;
END calculate_area;
/

-- Using the function
DECLARE
    v_area NUMBER;
BEGIN
    v_area := calculate_area(5);
    DBMS_OUTPUT.PUT_LINE('Area of circle with radius 5: ' || v_area);
END;
/

-- Can also be used in SQL
SELECT calculate_area(10) AS area FROM DUAL;
```

## Parameter Modes

### IN Parameters (Default)
- Used to pass values into the subprogram
- Cannot be modified inside the subprogram
- Default mode if not specified

```sql
CREATE OR REPLACE PROCEDURE display_employee
    (p_employee_id IN NUMBER)
IS
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
BEGIN
    SELECT first_name, last_name
    INTO v_first_name, v_last_name
    FROM employees
    WHERE employee_id = p_employee_id;
    
    DBMS_OUTPUT.PUT_LINE('Employee: ' || v_first_name || ' ' || v_last_name);
END display_employee;
/
```

### OUT Parameters
- Used to return values from the subprogram
- Must be assigned a value inside the subprogram
- Initial value is NULL

```sql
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
END get_employee_info;
/

-- Calling the procedure
DECLARE
    v_first_name employees.first_name%TYPE;
    v_last_name employees.last_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    get_employee_info(100, v_first_name, v_last_name, v_salary);
    DBMS_OUTPUT.PUT_LINE(v_first_name || ' ' || v_last_name || 
                        ' earns $' || v_salary);
END;
/
```

### IN OUT Parameters
- Used to pass values in and return modified values
- Can be read and modified

```sql
CREATE OR REPLACE PROCEDURE increment_value
    (p_value IN OUT NUMBER,
     p_increment IN NUMBER)
IS
BEGIN
    p_value := p_value + p_increment;
END increment_value;
/

-- Calling the procedure
DECLARE
    v_number NUMBER := 10;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Before: ' || v_number);
    increment_value(v_number, 5);
    DBMS_OUTPUT.PUT_LINE('After: ' || v_number);
END;
/
```

## Default Parameter Values

You can provide default values for parameters:

```sql
CREATE OR REPLACE PROCEDURE greet_person
    (p_name VARCHAR2,
     p_greeting VARCHAR2 := 'Hello')
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE(p_greeting || ', ' || p_name || '!');
END greet_person;
/

-- Calling with both parameters
BEGIN
    greet_person('John', 'Hi');
END;
/

-- Calling with default parameter
BEGIN
    greet_person('Jane'); -- Uses default 'Hello'
END;
/
```

## Named Parameter Notation

You can call procedures/functions using named notation:

```sql
CREATE OR REPLACE PROCEDURE create_employee
    (p_first_name VARCHAR2,
     p_last_name VARCHAR2,
     p_email VARCHAR2,
     p_salary NUMBER)
IS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Creating employee: ' || p_first_name || ' ' || p_last_name);
    -- Insert logic would go here
END create_employee;
/

-- Using named notation
BEGIN
    create_employee(
        p_first_name => 'John',
        p_last_name => 'Doe',
        p_email => 'john.doe@example.com',
        p_salary => 50000
    );
END;
/

-- Mixed notation (positional then named)
BEGIN
    create_employee(
        'Jane',
        'Smith',
        p_salary => 60000,
        p_email => 'jane.smith@example.com'
    );
END;
/
```

## Complete Example: Employee Management

```sql
-- Function to calculate annual bonus
CREATE OR REPLACE FUNCTION calculate_bonus
    (p_salary NUMBER,
     p_performance_rating NUMBER)
RETURN NUMBER
IS
    v_bonus_percentage NUMBER;
BEGIN
    CASE
        WHEN p_performance_rating >= 4 THEN v_bonus_percentage := 0.20;
        WHEN p_performance_rating >= 3 THEN v_bonus_percentage := 0.15;
        WHEN p_performance_rating >= 2 THEN v_bonus_percentage := 0.10;
        ELSE v_bonus_percentage := 0.05;
    END CASE;
    
    RETURN p_salary * v_bonus_percentage;
END calculate_bonus;
/

-- Procedure to update employee salary
CREATE OR REPLACE PROCEDURE update_employee_salary
    (p_employee_id IN NUMBER,
     p_new_salary IN NUMBER,
     p_rows_updated OUT NUMBER)
IS
BEGIN
    UPDATE employees
    SET salary = p_new_salary
    WHERE employee_id = p_employee_id;
    
    p_rows_updated := SQL%ROWCOUNT;
    
    IF p_rows_updated > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Salary updated successfully');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Employee not found');
    END IF;
END update_employee_salary;
/

-- Using both
DECLARE
    v_salary NUMBER := 50000;
    v_bonus NUMBER;
    v_rows NUMBER;
BEGIN
    -- Calculate bonus
    v_bonus := calculate_bonus(v_salary, 4);
    DBMS_OUTPUT.PUT_LINE('Bonus: $' || v_bonus);
    
    -- Update salary
    update_employee_salary(100, 55000, v_rows);
    DBMS_OUTPUT.PUT_LINE('Rows updated: ' || v_rows);
END;
/
```

## Dropping Procedures and Functions

```sql
-- Drop a procedure
DROP PROCEDURE procedure_name;

-- Drop a function
DROP FUNCTION function_name;
```

## Viewing Procedure/Function Source

```sql
-- View source code
SELECT text
FROM user_source
WHERE name = 'PROCEDURE_NAME'
AND type = 'PROCEDURE'
ORDER BY line;
```

## Key Differences: Procedures vs Functions

| Feature | Procedure | Function |
|---------|-----------|----------|
| Return Value | Via OUT parameters | Via RETURN statement |
| SQL Usage | Cannot be used in SQL | Can be used in SQL |
| Call Syntax | Standalone statement | Part of expression |
| Purpose | Perform actions | Calculate and return values |

## Best Practices

1. Use functions for calculations that return a single value
2. Use procedures for operations that perform actions or return multiple values
3. Use meaningful names for procedures and functions
4. Document parameters with comments
5. Handle exceptions appropriately
6. Use default parameters for optional values
7. Keep procedures and functions focused on a single task

## Practice Exercise

Create:
1. A function that calculates the tax amount based on salary and tax rate
2. A procedure that retrieves employee information and calculates their net salary (salary - tax)
3. Test both with sample data

## Next Steps

In the next lesson, we'll learn about exception handling, which allows you to gracefully handle errors in your PL/SQL programs.

