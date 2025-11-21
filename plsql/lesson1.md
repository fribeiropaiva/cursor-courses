# Lesson 1: Introduction to PL/SQL

## What is PL/SQL?

PL/SQL (Procedural Language/Structured Query Language) is Oracle Corporation's procedural extension for SQL and the Oracle relational database. PL/SQL is integrated with Oracle Database, allowing you to:

- Combine SQL statements with procedural constructs
- Process multiple rows of data efficiently
- Handle errors gracefully
- Create reusable code blocks

## PL/SQL Architecture

PL/SQL engine processes PL/SQL blocks and units. The engine separates PL/SQL units from SQL statements and sends SQL statements to the SQL Statement Executor in the Oracle Database.

## PL/SQL Block Structure

Every PL/SQL program is made up of blocks. A block has the following structure:

```sql
[DECLARE]
    -- Variable declarations
BEGIN
    -- Executable statements
[EXCEPTION]
    -- Exception handlers
END;
/
```

### Block Components:

1. **DECLARE** (optional): Contains variable declarations, constants, cursors, etc.
2. **BEGIN**: Contains executable statements (required)
3. **EXCEPTION** (optional): Contains error handling code
4. **END**: Marks the end of the block (required)

The `/` at the end executes the block.

## Your First PL/SQL Program

Let's start with a simple "Hello World" program:

```sql
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello, World!');
END;
/
```

**Note**: Make sure to enable output in your SQL client:
- SQL Developer: Go to View → DBMS Output, then click the green plus icon
- SQL*Plus: Run `SET SERVEROUTPUT ON;`

## Example: Simple Calculation

```sql
DECLARE
    num1 NUMBER := 10;
    num2 NUMBER := 20;
    result NUMBER;
BEGIN
    result := num1 + num2;
    DBMS_OUTPUT.PUT_LINE('The sum of ' || num1 || ' and ' || num2 || ' is ' || result);
END;
/
```

## Example: Using SQL in PL/SQL

```sql
DECLARE
    emp_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO emp_count
    FROM employees;
    
    DBMS_OUTPUT.PUT_LINE('Total employees: ' || emp_count);
END;
/
```

## Key Points to Remember

1. Every PL/SQL block must have a BEGIN and END
2. Statements end with semicolons (`;`)
3. Use `DBMS_OUTPUT.PUT_LINE()` to display output
4. The `/` executes the block
5. Variable assignment uses `:=`
6. SQL statements can be embedded directly in PL/SQL blocks

## Practice Exercise

Try writing a PL/SQL block that:
1. Declares a variable for your name
2. Assigns your name to the variable
3. Displays "Hello, [Your Name]!" using DBMS_OUTPUT

## Next Steps

In the next lesson, we'll dive deeper into variables, data types, and the syntax rules of PL/SQL.

