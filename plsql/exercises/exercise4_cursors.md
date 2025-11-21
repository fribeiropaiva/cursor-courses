# Exercise 4: Cursors

## Objective
Practice using explicit cursors and cursor FOR loops.

## Tasks

1. **Employee List**
   Write a PL/SQL block that:
   - Declares an explicit cursor to fetch employees
   - Uses a loop to fetch and display employee information
   - Displays the total number of employees processed
   - Uses cursor attributes (`%ROWCOUNT`, `%NOTFOUND`)

2. **Department Summary**
   Write a PL/SQL block that:
   - Uses a cursor FOR loop to iterate through departments
   - For each department, calculates:
     - Total number of employees
     - Total salary
     - Average salary
   - Displays a summary for each department

3. **Parameterized Cursor**
   Write a PL/SQL block that:
   - Creates a parameterized cursor that accepts a minimum salary
   - Fetches employees with salary above the minimum
   - Displays employee information
   - Test with different minimum salary values

4. **Salary Update**
   Write a PL/SQL block that:
   - Uses a cursor with `FOR UPDATE` clause
   - Updates employee salaries (e.g., give a 5% raise)
   - Uses `WHERE CURRENT OF` to update the current row
   - Displays the old and new salary for each employee

## Hints
- Remember to OPEN, FETCH, and CLOSE explicit cursors
- Use cursor FOR loops for simpler code
- Use `FOR UPDATE` when updating rows via cursor
- Use `WHERE CURRENT OF` to reference the current cursor row

## Solution
See `solutions/exercise4_solution.sql`

