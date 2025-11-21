-- Example 2: Variables and Data Types
-- Demonstrates variable declaration and usage

SET SERVEROUTPUT ON;

DECLARE
    -- Numeric variables
    v_price NUMBER(10,2) := 99.99;
    v_quantity NUMBER := 5;
    v_total NUMBER(10,2);
    
    -- Character variables
    v_product_name VARCHAR2(100) := 'Laptop';
    v_description CHAR(200) := 'High-performance laptop';
    
    -- Date variable
    v_order_date DATE := SYSDATE;
    
    -- Boolean variable
    v_in_stock BOOLEAN := TRUE;
    
    -- Constant
    tax_rate CONSTANT NUMBER := 0.10;
BEGIN
    -- Calculate total
    v_total := v_price * v_quantity;
    
    -- Display information
    DBMS_OUTPUT.PUT_LINE('=== Product Information ===');
    DBMS_OUTPUT.PUT_LINE('Product: ' || v_product_name);
    DBMS_OUTPUT.PUT_LINE('Description: ' || v_description);
    DBMS_OUTPUT.PUT_LINE('Price: $' || v_price);
    DBMS_OUTPUT.PUT_LINE('Quantity: ' || v_quantity);
    DBMS_OUTPUT.PUT_LINE('Subtotal: $' || v_total);
    DBMS_OUTPUT.PUT_LINE('Tax (' || (tax_rate * 100) || '%): $' || (v_total * tax_rate));
    DBMS_OUTPUT.PUT_LINE('Total: $' || (v_total * (1 + tax_rate)));
    DBMS_OUTPUT.PUT_LINE('Order Date: ' || TO_CHAR(v_order_date, 'DD-MON-YYYY'));
    
    IF v_in_stock THEN
        DBMS_OUTPUT.PUT_LINE('Status: In Stock');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Status: Out of Stock');
    END IF;
END;
/

