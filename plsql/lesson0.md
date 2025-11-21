# Lesson 0: SQL Fundamentals for PL/SQL

## Introduction

Before diving into PL/SQL, you need a solid foundation in SQL (Structured Query Language). This lesson covers the essential SQL concepts you'll need throughout this PL/SQL course.

## What is SQL?

SQL is the standard language for managing and manipulating relational databases. PL/SQL extends SQL with procedural programming capabilities, allowing you to write more complex and powerful database applications.

## Basic SQL Concepts

### 1. SELECT Statement

The `SELECT` statement retrieves data from database tables.

**Basic Syntax:**
```sql
SELECT column1, column2, ...
FROM table_name;
```

**Examples:**
```sql
-- Select all columns
SELECT * FROM employees;

-- Select specific columns
SELECT employee_id, first_name, last_name FROM employees;

-- Select with column aliases
SELECT employee_id AS id, 
       first_name AS "First Name",
       last_name AS "Last Name"
FROM employees;
```

### 2. WHERE Clause

The `WHERE` clause filters rows based on specified conditions.

```sql
SELECT * FROM employees
WHERE salary > 5000;

SELECT * FROM employees
WHERE department_id = 10 AND salary > 3000;

SELECT * FROM employees
WHERE last_name LIKE 'S%';  -- Names starting with 'S'
```

**Common Operators:**
- `=` (equals)
- `<>` or `!=` (not equals)
- `>` (greater than)
- `<` (less than)
- `>=` (greater than or equal)
- `<=` (less than or equal)
- `LIKE` (pattern matching)
- `IN` (matches any value in a list)
- `BETWEEN` (range of values)
- `IS NULL` / `IS NOT NULL` (null checks)

### 3. ORDER BY Clause

Sorts the result set.

```sql
SELECT * FROM employees
ORDER BY salary DESC;  -- Descending order

SELECT * FROM employees
ORDER BY last_name ASC, first_name ASC;  -- Multiple columns
```

### 4. Aggregate Functions

Functions that perform calculations on a set of rows.

```sql
-- COUNT: Count rows
SELECT COUNT(*) FROM employees;

-- SUM: Sum of values
SELECT SUM(salary) FROM employees;

-- AVG: Average value
SELECT AVG(salary) FROM employees;

-- MAX: Maximum value
SELECT MAX(salary) FROM employees;

-- MIN: Minimum value
SELECT MIN(salary) FROM employees;
```

### 5. GROUP BY Clause

Groups rows that have the same values in specified columns.

```sql
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id;

SELECT department_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 5000;  -- HAVING filters grouped results
```

### 6. JOIN Operations

Combine rows from two or more tables.

**INNER JOIN:**
```sql
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;
```

**LEFT JOIN (LEFT OUTER JOIN):**
```sql
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;
```

**RIGHT JOIN (RIGHT OUTER JOIN):**
```sql
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
RIGHT JOIN departments d ON e.department_id = d.department_id;
```

### 7. INSERT Statement

Adds new rows to a table.

```sql
-- Insert with all columns
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
VALUES (1001, 'John', 'Doe', 'john.doe@example.com', SYSDATE, 'IT_PROG');

-- Insert multiple rows
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
VALUES 
    (1002, 'Jane', 'Smith', 'jane.smith@example.com', SYSDATE, 'IT_PROG'),
    (1003, 'Bob', 'Johnson', 'bob.johnson@example.com', SYSDATE, 'SA_REP');
```

### 8. UPDATE Statement

Modifies existing rows.

```sql
-- Update specific rows
UPDATE employees
SET salary = 6000
WHERE employee_id = 1001;

-- Update multiple columns
UPDATE employees
SET salary = 7000, department_id = 20
WHERE employee_id = 1001;
```

### 9. DELETE Statement

Removes rows from a table.

```sql
-- Delete specific rows
DELETE FROM employees
WHERE employee_id = 1001;

-- Delete all rows (use with caution!)
-- DELETE FROM employees;
```

### 10. Subqueries

A query nested inside another query.

```sql
-- Subquery in WHERE clause
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Subquery in SELECT clause
SELECT employee_id, 
       first_name,
       (SELECT department_name FROM departments 
        WHERE department_id = employees.department_id) AS dept_name
FROM employees;

-- Subquery with IN
SELECT * FROM employees
WHERE department_id IN (SELECT department_id FROM departments WHERE location_id = 1700);
```

### 11. Common Functions

**String Functions:**
```sql
SELECT UPPER(first_name) FROM employees;  -- Convert to uppercase
SELECT LOWER(last_name) FROM employees;   -- Convert to lowercase
SELECT LENGTH(first_name) FROM employees;  -- String length
SELECT SUBSTR(first_name, 1, 3) FROM employees;  -- Substring
SELECT CONCAT(first_name, ' ', last_name) FROM employees;  -- Concatenate
SELECT first_name || ' ' || last_name FROM employees;  -- Concatenate (Oracle)
```

**Numeric Functions:**
```sql
SELECT ROUND(salary, 2) FROM employees;  -- Round to 2 decimal places
SELECT TRUNC(salary, 0) FROM employees;  -- Truncate decimal part
SELECT MOD(salary, 1000) FROM employees;  -- Modulo
```

**Date Functions:**
```sql
SELECT SYSDATE FROM dual;  -- Current date and time
SELECT TO_CHAR(SYSDATE, 'YYYY-MM-DD') FROM dual;  -- Format date
SELECT TO_DATE('2024-01-15', 'YYYY-MM-DD') FROM dual;  -- Convert string to date
SELECT MONTHS_BETWEEN(SYSDATE, hire_date) FROM employees;  -- Months between dates
SELECT ADD_MONTHS(SYSDATE, 3) FROM dual;  -- Add months
```

### 12. NULL Handling

NULL represents missing or unknown data.

```sql
-- Check for NULL
SELECT * FROM employees WHERE commission_pct IS NULL;

-- Check for NOT NULL
SELECT * FROM employees WHERE commission_pct IS NOT NULL;

-- Handle NULL with NVL (Oracle)
SELECT NVL(commission_pct, 0) FROM employees;  -- Replace NULL with 0

-- Handle NULL with COALESCE (Standard SQL)
SELECT COALESCE(commission_pct, 0) FROM employees;
```

### 13. DISTINCT Keyword

Removes duplicate rows from the result set.

```sql
SELECT DISTINCT department_id FROM employees;
```

### 14. ROWNUM (Oracle-specific)

Limits the number of rows returned.

```sql
SELECT * FROM employees
WHERE ROWNUM <= 10;
```

## SQL in PL/SQL Context

In PL/SQL, you'll use SQL statements within blocks. Here are key patterns:

**SELECT INTO:**
```sql
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM employees;
    -- Use v_count variable here
END;
```

**DML in PL/SQL:**
```sql
BEGIN
    INSERT INTO employees (employee_id, first_name, last_name)
    VALUES (1001, 'John', 'Doe');
    
    UPDATE employees
    SET salary = 5000
    WHERE employee_id = 1001;
    
    DELETE FROM employees
    WHERE employee_id = 1001;
    
    COMMIT;  -- Save changes
END;
```

## Practice Exercises

Before moving to Lesson 1, make sure you can:

1. Write SELECT statements with WHERE, ORDER BY, and aggregate functions
2. Use JOINs to combine data from multiple tables
3. Write INSERT, UPDATE, and DELETE statements
4. Use subqueries in WHERE and SELECT clauses
5. Understand NULL handling and common SQL functions

## Key Takeaways

- SQL is the foundation for PL/SQL
- PL/SQL extends SQL with procedural capabilities
- You'll frequently use SELECT, INSERT, UPDATE, DELETE in PL/SQL blocks
- Understanding SQL joins, subqueries, and functions is essential
- Practice writing SQL queries before starting PL/SQL

## Next Steps

Once you're comfortable with these SQL concepts, you're ready to start Lesson 1: Introduction to PL/SQL!

