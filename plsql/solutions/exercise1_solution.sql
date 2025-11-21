-- Exercise 1 Solution: PL/SQL Basics

SET SERVEROUTPUT ON;

-- Task 1: Display name and welcome message
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello, my name is John Doe');
    DBMS_OUTPUT.PUT_LINE('Welcome to PL/SQL Programming!');
END;
/

-- Task 2: Basic calculations
DECLARE
    v_num1 NUMBER := 15;
    v_num2 NUMBER := 25;
    v_sum NUMBER;
    v_diff NUMBER;
    v_product NUMBER;
    v_quotient NUMBER;
BEGIN
    v_sum := v_num1 + v_num2;
    v_diff := v_num1 - v_num2;
    v_product := v_num1 * v_num2;
    v_quotient := v_num1 / v_num2;
    
    DBMS_OUTPUT.PUT_LINE('=== Calculations ===');
    DBMS_OUTPUT.PUT_LINE('Number 1: ' || v_num1);
    DBMS_OUTPUT.PUT_LINE('Number 2: ' || v_num2);
    DBMS_OUTPUT.PUT_LINE('Sum: ' || v_sum);
    DBMS_OUTPUT.PUT_LINE('Difference: ' || v_diff);
    DBMS_OUTPUT.PUT_LINE('Product: ' || v_product);
    DBMS_OUTPUT.PUT_LINE('Quotient: ' || v_quotient);
END;
/

-- Task 3: Product cost calculation
DECLARE
    v_product_name VARCHAR2(100) := 'Widget';
    v_price NUMBER(10,2) := 29.99;
    v_quantity NUMBER := 10;
    v_total_cost NUMBER(10,2);
BEGIN
    v_total_cost := v_price * v_quantity;
    
    DBMS_OUTPUT.PUT_LINE('=== Product Information ===');
    DBMS_OUTPUT.PUT_LINE('Product: ' || v_product_name);
    DBMS_OUTPUT.PUT_LINE('Price: $' || v_price);
    DBMS_OUTPUT.PUT_LINE('Quantity: ' || v_quantity);
    DBMS_OUTPUT.PUT_LINE('Total Cost: $' || v_total_cost);
END;
/

