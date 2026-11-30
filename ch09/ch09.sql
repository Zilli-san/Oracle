SELECT name, line, position, text
FROM user_errors
ORDER BY name, sequence;
-------Q9.1 ================================
DECLARE
    v_base NUMBER := 3;
BEGIN
    FOR i IN REVERSE 9..1
        LOOP
            DBMS_OUTPUT.PUT_LINE(v_base || '*' || i || '= ' || v_base * i);
        END LOOP;
END;
/

--- FIXED VERSION ==========
DECLARE
    v_base NUMBER := 3;
BEGIN
    FOR i IN REVERSE 1..9
        LOOP
            DBMS_OUTPUT.PUT_LINE(v_base || '*' || i || '= ' || v_base * i);
        END LOOP;
END;
/



















