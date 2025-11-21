# Exercise 2: Variables and Data Types

## Objective
Practice declaring and using different data types in PL/SQL.

## Tasks

1. Create a PL/SQL block that:
   - Declares a constant `PI` with value 3.14159
   - Declares a variable `v_radius` with value 10
   - Calculates the area and circumference of a circle
   - Displays the results

2. Write a PL/SQL block that:
   - Declares variables for a student's information:
     - Name (VARCHAR2)
     - Age (NUMBER)
     - GPA (NUMBER with 2 decimal places)
     - Enrollment Date (DATE)
   - Assigns values to these variables
   - Displays all information in a formatted way

3. Create a PL/SQL block that:
   - Uses anchored data types (`%TYPE`) to declare variables
   - Selects employee information from the employees table (if available)
   - Displays the information
   - Handles the case when no data is found

## Hints
- Use `CONSTANT` keyword for constants
- Use `%TYPE` for anchored declarations
- Remember to handle `NO_DATA_FOUND` exception

## Solution
See `solutions/exercise2_solution.sql`

