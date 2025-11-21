# PL/SQL Course - Quick Start Guide

## Getting Started

1. **Read the README.md** for course overview
2. **Set up your Oracle account** using `ORACLE_FREE_ACCOUNT_SETUP.md` (if you don't have database access)
3. **Review SQL fundamentals** in `lesson0.md` (if you need a SQL refresher)
4. **Start with lesson1.md** and work through each lesson sequentially
5. **Run the examples** in the `examples/` directory as you learn
6. **Complete the exercises** in the `exercises/` directory
7. **Check your solutions** against the files in `solutions/`

## Course Structure

```
plsql/
├── README.md                    # Course overview
├── QUICK_START.md              # This file
├── ORACLE_FREE_ACCOUNT_SETUP.md # Guide to setup free Oracle account
├── lesson0.md                  # SQL Fundamentals (prerequisites)
├── lesson1.md                  # Introduction to PL/SQL
├── lesson2.md                  # Variables and Data Types
├── lesson3.md                  # Control Structures
├── lesson4.md                  # Cursors
├── lesson5.md                  # Procedures and Functions
├── lesson6.md                  # Exception Handling
├── examples/                   # Working code examples
│   ├── example1_hello_world.sql
│   ├── example2_variables.sql
│   ├── example3_control_structures.sql
│   ├── example4_cursors.sql
│   ├── example5_procedures_functions.sql
│   └── example6_exception_handling.sql
├── exercises/                  # Practice exercises
│   ├── exercise1_basics.md
│   ├── exercise2_variables.md
│   ├── exercise3_control_structures.md
│   ├── exercise4_cursors.md
│   ├── exercise5_procedures_functions.md
│   └── exercise6_exception_handling.md
└── solutions/                  # Exercise solutions
    ├── exercise1_solution.sql
    ├── exercise2_solution.sql
    ├── exercise3_solution.sql
    ├── exercise4_solution.sql
    ├── exercise5_solution.sql
    └── exercise6_solution.sql
```

## Prerequisites

- Basic SQL knowledge (see `lesson0.md` for SQL fundamentals review)
- Access to Oracle Database (see `ORACLE_FREE_ACCOUNT_SETUP.md` for free account setup)
- SQL Developer, SQL*Plus, or similar tool

## Important Notes

- Always run `SET SERVEROUTPUT ON;` before executing PL/SQL blocks
- In SQL Developer, enable DBMS Output: View → DBMS Output, then click the green plus icon
- Some examples use the `employees` table - adjust table/column names to match your database schema
- Exercise solutions that update data have those statements commented out for safety

## Learning Path

1. **Week 1**: Lessons 1-2 (Basics and Variables)
2. **Week 2**: Lesson 3 (Control Structures)
3. **Week 3**: Lesson 4 (Cursors)
4. **Week 4**: Lessons 5-6 (Procedures/Functions and Exception Handling)

## Tips for Success

- Type out the examples yourself rather than just copying
- Experiment with modifying the examples
- Complete all exercises before moving to the next lesson
- Review previous lessons if you get stuck
- Practice regularly to reinforce concepts

Good luck with your PL/SQL learning journey!

