# Lesson 2: Variables, Data Types, and Basic Syntax

## Variable Declaration

Variables in PL/SQL must be declared before they can be used. The syntax is:

```sql
variable_name [CONSTANT] datatype [NOT NULL] [:= initial_value];
```

### Examples:

```sql
DECLARE
    -- Simple variable
    v_name VARCHAR2(50);
    
    -- Variable with initial value
    v_age NUMBER := 25;
    
    -- Constant
    pi CONSTANT NUMBER := 3.14159;
    
    -- NOT NULL constraint
    v_id NUMBER NOT NULL := 1;
BEGIN
    -- Your code here
END;
/
```

## PL/SQL Data Types

### Scalar Data Types

#### 1. Numeric Types
- **NUMBER**: Stores numeric data (integers and decimals)
- **BINARY_INTEGER**: Stores signed integers
- **PLS_INTEGER**: Similar to BINARY_INTEGER, but faster
- **SIMPLE_INTEGER**: Fastest integer type (not NULL)

```sql
DECLARE
    v_salary NUMBER(10,2) := 50000.50;
    v_count PLS_INTEGER := 100;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Count: ' || v_count);
END;
/
```

#### 2. Character Types
- **VARCHAR2(n)**: Variable-length character string (max 32,767 bytes)
- **CHAR(n)**: Fixed-length character string (padded with spaces)
- **LONG**: Variable-length character string (up to 32,760 bytes)
- **CLOB**: Character Large Object

```sql
DECLARE
    v_first_name VARCHAR2(50) := 'John';
    v_last_name CHAR(50) := 'Doe';
    v_full_name VARCHAR2(100);
BEGIN
    v_full_name := v_first_name || ' ' || v_last_name;
    DBMS_OUTPUT.PUT_LINE('Full Name: ' || v_full_name);
END;
/
```

#### 3. Date and Time Types
- **DATE**: Stores date and time (to the second)
- **TIMESTAMP**: Stores date and time with fractional seconds
- **TIMESTAMP WITH TIME ZONE**: Includes time zone information

```sql
DECLARE
    v_birth_date DATE := DATE '1990-01-15';
    v_current_date DATE := SYSDATE;
    v_days_old NUMBER;
BEGIN
    v_days_old := v_current_date - v_birth_date;
    DBMS_OUTPUT.PUT_LINE('Days old: ' || v_days_old);
END;
/
```

#### 4. Boolean Type
- **BOOLEAN**: Stores TRUE, FALSE, or NULL

```sql
DECLARE
    v_is_active BOOLEAN := TRUE;
BEGIN
    IF v_is_active THEN
        DBMS_OUTPUT.PUT_LINE('Account is active');
    END IF;
END;
/
```

### Composite Data Types

#### 1. Records
A record is a composite data type that groups related fields:

```sql
DECLARE
    TYPE emp_record IS RECORD (
        emp_id NUMBER,
        emp_name VARCHAR2(100),
        salary NUMBER
    );
    
    v_employee emp_record;
BEGIN
    v_employee.emp_id := 101;
    v_employee.emp_name := 'John Doe';
    v_employee.salary := 50000;
    
    DBMS_OUTPUT.PUT_LINE('Employee: ' || v_employee.emp_name);
END;
/
```

#### 2. Collections
- **VARRAY**: Variable-size array
- **Nested Table**: Unbounded array
- **Associative Array**: Key-value pairs (like a hash table)

```sql
DECLARE
    TYPE name_array IS VARRAY(5) OF VARCHAR2(50);
    v_names name_array := name_array('Alice', 'Bob', 'Charlie');
BEGIN
    FOR i IN 1..v_names.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('Name ' || i || ': ' || v_names(i));
    END LOOP;
END;
/
```

## Anchored Data Types

You can anchor a variable's data type to a database column or another variable:

```sql
DECLARE
    -- Anchored to a table column
    v_employee_name employees.last_name%TYPE;
    v_employee_salary employees.salary%TYPE;
    
    -- Anchored to another variable
    v_name2 v_employee_name%TYPE;
BEGIN
    SELECT last_name, salary
    INTO v_employee_name, v_employee_salary
    FROM employees
    WHERE employee_id = 100;
    
    DBMS_OUTPUT.PUT_LINE(v_employee_name || ' earns ' || v_employee_salary);
END;
/
```

## Constants

Constants are declared using the CONSTANT keyword and must be initialized:

```sql
DECLARE
    tax_rate CONSTANT NUMBER := 0.15;
    company_name CONSTANT VARCHAR2(50) := 'Oracle Corporation';
BEGIN
    DBMS_OUTPUT.PUT_LINE('Tax Rate: ' || tax_rate);
    DBMS_OUTPUT.PUT_LINE('Company: ' || company_name);
END;
/
```

## Variable Scope

Variables have scope - they are visible only within the block where they are declared:

```sql
DECLARE
    -- Outer block variable
    v_outer NUMBER := 10;
BEGIN
    DECLARE
        -- Inner block variable
        v_inner NUMBER := 20;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Outer: ' || v_outer);
        DBMS_OUTPUT.PUT_LINE('Inner: ' || v_inner);
    END;
    
    -- v_inner is not accessible here
    DBMS_OUTPUT.PUT_LINE('Outer again: ' || v_outer);
END;
/
```

## Literals

### Numeric Literals
```sql
123          -- Integer
123.45       -- Decimal
1.23E-4      -- Scientific notation
```

### String Literals
```sql
'Hello World'           -- Single quotes
'It''s a nice day'      -- Escaped single quote
```

### Boolean Literals
```sql
TRUE
FALSE
NULL
```

## Example: Complete Variable Usage

```sql
DECLARE
    -- Constants
    discount_rate CONSTANT NUMBER := 0.10;
    
    -- Variables
    v_product_name VARCHAR2(100) := 'Laptop';
    v_price NUMBER(10,2) := 1000.00;
    v_discount NUMBER(10,2);
    v_final_price NUMBER(10,2);
BEGIN
    -- Calculate discount
    v_discount := v_price * discount_rate;
    v_final_price := v_price - v_discount;
    
    -- Display results
    DBMS_OUTPUT.PUT_LINE('Product: ' || v_product_name);
    DBMS_OUTPUT.PUT_LINE('Original Price: $' || v_price);
    DBMS_OUTPUT.PUT_LINE('Discount (' || (discount_rate * 100) || '%): $' || v_discount);
    DBMS_OUTPUT.PUT_LINE('Final Price: $' || v_final_price);
END;
/
```

## Key Points to Remember

1. Always declare variables before using them
2. Use `%TYPE` for anchored declarations to maintain consistency
3. Constants must be initialized and cannot be changed
4. Variable names are case-insensitive but should follow naming conventions
5. Use meaningful variable names (e.g., `v_employee_name` instead of `v1`)

## Practice Exercise

Create a PL/SQL block that:
1. Declares variables for a student's name, age, and GPA
2. Declares a constant for the passing grade (3.0)
3. Determines if the student passed (GPA >= passing grade)
4. Displays all the information

## Next Steps

In the next lesson, we'll learn about control structures like IF-THEN-ELSE statements and loops.

