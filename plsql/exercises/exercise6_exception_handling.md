# Exercise 6: Exception Handling

## Objective
Practice exception handling in PL/SQL.

## Tasks

1. **Safe Division**
   Write a PL/SQL block that:
   - Divides two numbers
   - Handles division by zero exception
   - Displays appropriate error messages

2. **Employee Lookup with Exception Handling**
   Create a procedure that:
   - Accepts an employee ID
   - Retrieves employee information
   - Handles `NO_DATA_FOUND` exception
   - Handles `TOO_MANY_ROWS` exception (if applicable)
   - Uses `RAISE_APPLICATION_ERROR` for custom errors

3. **Salary Validator**
   Create a procedure that:
   - Accepts a salary value
   - Validates that salary is:
     - Positive (>= 0)
     - Within reasonable range (2000 - 100000)
   - Raises user-defined exceptions for invalid values
   - Displays appropriate error messages

4. **Complete Employee Update Procedure**
   Create a procedure that:
   - Accepts employee ID and new salary
   - Validates the salary using your salary validator logic
   - Checks if employee exists
   - Updates the salary
   - Handles all possible exceptions
   - Uses `SQLCODE` and `SQLERRM` in the OTHERS handler

## Hints
- Always handle specific exceptions before `WHEN OTHERS`
- Use `RAISE_APPLICATION_ERROR` for user-defined errors
- Error codes must be between -20000 and -20999
- Use `SQLCODE` and `SQLERRM` for debugging

## Solution
See `solutions/exercise6_solution.sql`

