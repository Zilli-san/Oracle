DECLARE
    v_base NUMBER := 3;
BEGIN
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 1 = ' || v_base * 1);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 2 = ' || v_base * 2);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 3 = ' || v_base * 3);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 4 = ' || v_base * 4);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 5 = ' || v_base * 5);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 6 = ' || v_base * 6);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 7 = ' || v_base * 7);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 8 = ' || v_base * 8);
    DBMS_OUTPUT.PUT_LINE(v_base || ' * 9 = ' || v_base * 9);
END;
/

--- Q8.2 =====Employee 201's name & email
DECLARE
    v_name   employees.emp_name%TYPE;
    v_email  employees.email%TYPE;
BEGIN
    SELECT emp_name, email
    INTO v_name, v_email
    FROM employees
    WHERE employee_id = 201;

    DBMS_OUTPUT.PUT_LINE('Name : ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Email: ' || v_email);
END;
/


















