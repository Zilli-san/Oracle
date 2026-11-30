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


--- Q9.2 ===========================================
CREATE OR REPLACE FUNCTION my_initcap (p_str VARCHAR2)
    RETURN VARCHAR2
    IS
    v_result  VARCHAR2(4000);
    v_char    VARCHAR2(10);
    v_prev    VARCHAR2(10) := ' ';
BEGIN
    FOR i IN 1 .. NVL(LENGTH(p_str), 0)
        LOOP
            v_char := SUBSTR(p_str, i, 1);

            IF v_prev = ' ' THEN
                v_result := v_result || UPPER(v_char);
            ELSE
                v_result := v_result || LOWER(v_char);
            END IF;

            v_prev := v_char;
        END LOOP;

    RETURN v_result;
END;
/
-- INITCAP TEST ==
SELECT my_initcap('hello oracle world') AS my_func,
       INITCAP('hello oracle world') AS oracle_func,
       my_initcap('sQL') AS one_word
FROM dual;















