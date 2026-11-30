DROP TABLE IF EXISTS ch10_departments PURGE;

CREATE TABLE ch10_departments AS
SELECT department_id, department_name
FROM departments;

ALTER TABLE ch10_departments
    ADD CONSTRAINT pk_ch10_departments PRIMARY KEY (department_id);

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id    IN ch10_departments.department_id%TYPE,
    p_dept_name  IN ch10_departments.department_name%TYPE,
    p_flag       IN VARCHAR2
)
    IS
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dept_name
        WHERE department_id = p_dept_id;
    ELSIF p_flag = 'D' THEN
        DELETE FROM ch10_departments
        WHERE department_id = p_dept_id;
    END IF;

    COMMIT;
END;
/
---
--- test
BEGIN
    ch10_iud_dep_proc(300, '테스트부서', 'I');
END;
/

SELECT * FROM ch10_departments WHERE department_id = 300;

BEGIN
    ch10_iud_dep_proc(300, '테스트부서(수정)', 'U');
END;
/

SELECT * FROM ch10_departments WHERE department_id = 300;

BEGIN
    ch10_iud_dep_proc(300, NULL, 'D');
END;
/

SELECT COUNT(*) AS dept_300_left FROM ch10_departments WHERE department_id = 300;

--- Q10.2_ =============================================
-- Q2. 책/템플릿에서는 SQL*Plus 또는 SQL Developer에서 아래와 같이 실행한다.
--       EXEC ch10_iud_dep_proc(10, '총무기획부', 'I');
--     EXEC는 SQL문이 아니라 SQL*Plus 클라이언트 전용 명령이다. IntelliJ는 이 명령을
--     그대로 데이터베이스로 보내기 때문에 ORA-00900(invalid SQL statement) 오류가 발생한다.
--     그래서 IntelliJ에서는 같은 프로시저 호출을 아래의 익명 PL/SQL 블록으로 실행했다.
--     (CALL ch10_iud_dep_proc(...); 로 실행해도 된다.)
--
--     Docker 컨테이너 안의 SQL*Plus에서 실제 EXEC로도 확인했다.
--       docker exec -it -e NLS_LANG=AMERICAN_AMERICA.AL32UTF8 oracle-book sqlplus ora_user/hong@localhost/FREEPDB1
--       SQL> SET SERVEROUTPUT ON
--       SQL> EXEC ch10_iud_dep_proc(10, '총무기획부', 'I');
--     두 방법 모두 같은 결과가 나온다.
--       ORA-00001: unique constraint (ORA_USER.PK_CH10_DEPARTMENTS) violated
--     (IntelliJ: q2.png, SQL*Plus: q2_sqlplus.png)
BEGIN
    ch10_iud_dep_proc(10, '총무기획부', 'I');
END;
/

--- Q10.3 ================================
CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id    IN ch10_departments.department_id%TYPE,
    p_dept_name  IN ch10_departments.department_name%TYPE,
    p_flag       IN VARCHAR2
)
    IS
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dept_name
        WHERE department_id = p_dept_id;
    ELSIF p_flag = 'D' THEN
        DELETE FROM ch10_departments
        WHERE department_id = p_dept_id;
    END IF;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Message  : ' || SQLERRM);
        ROLLBACK;
END;
/

BEGIN
    ch10_iud_dep_proc(10, '총무기획부', 'I');
END;
/

--- Q10.4 =============================================
CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id    IN ch10_departments.department_id%TYPE,
    p_dept_name  IN ch10_departments.department_name%TYPE,
    p_flag       IN VARCHAR2
)
    IS
    v_emp_cnt     NUMBER;
    e_has_emps    EXCEPTION;
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dept_name
        WHERE department_id = p_dept_id;
    ELSIF p_flag = 'D' THEN
        SELECT COUNT(*)
        INTO v_emp_cnt
        FROM employees
        WHERE department_id = p_dept_id;

        IF v_emp_cnt > 0 THEN
            RAISE e_has_emps;
        END IF;

        DELETE FROM ch10_departments
        WHERE department_id = p_dept_id;
    END IF;

    COMMIT;
EXCEPTION
    WHEN e_has_emps THEN
        DBMS_OUTPUT.PUT_LINE('해당 부서에 사원이 있어 삭제할 수 없습니다');
        ROLLBACK;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Message  : ' || SQLERRM);
        ROLLBACK;
END;
/

BEGIN
    ch10_iud_dep_proc(50, NULL, 'D');
END;
/

SELECT * FROM ch10_departments WHERE department_id = 50;


--- Q10.5 map that exception to error code -20000 with PRAGMA EXCEPTION_INIT =================================================
CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id    IN ch10_departments.department_id%TYPE,
    p_dept_name  IN ch10_departments.department_name%TYPE,
    p_flag       IN VARCHAR2
)
    IS
    v_emp_cnt     NUMBER;
    e_has_emps    EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_has_emps, -20000);
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dept_name
        WHERE department_id = p_dept_id;
    ELSIF p_flag = 'D' THEN
        SELECT COUNT(*)
        INTO v_emp_cnt
        FROM employees
        WHERE department_id = p_dept_id;

        IF v_emp_cnt > 0 THEN
            RAISE e_has_emps;
        END IF;

        DELETE FROM ch10_departments
        WHERE department_id = p_dept_id;
    END IF;

    COMMIT;
EXCEPTION
    WHEN e_has_emps THEN
        DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('해당 부서에 사원이 있어 삭제할 수 없습니다');
        ROLLBACK;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Message  : ' || SQLERRM);
        ROLLBACK;
END;
/

BEGIN
    ch10_iud_dep_proc(50, NULL, 'D');
END;
/

--- Q10.6 =======================================
CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
    p_dept_id    IN ch10_departments.department_id%TYPE,
    p_dept_name  IN ch10_departments.department_name%TYPE,
    p_flag       IN VARCHAR2
)
    IS
    v_emp_cnt  NUMBER;
BEGIN
    IF p_flag = 'I' THEN
        INSERT INTO ch10_departments (department_id, department_name)
        VALUES (p_dept_id, p_dept_name);
    ELSIF p_flag = 'U' THEN
        UPDATE ch10_departments
        SET department_name = p_dept_name
        WHERE department_id = p_dept_id;
    ELSIF p_flag = 'D' THEN
        SELECT COUNT(*)
        INTO v_emp_cnt
        FROM employees
        WHERE department_id = p_dept_id;

        IF v_emp_cnt > 0 THEN
            RAISE_APPLICATION_ERROR(-20000, '해당 부서에 사원이 있어 삭제할 수 없습니다');
        END IF;

        DELETE FROM ch10_departments
        WHERE department_id = p_dept_id;
    END IF;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
        DBMS_OUTPUT.PUT_LINE('Message  : ' || SQLERRM);
        ROLLBACK;
END;
/

BEGIN
    ch10_iud_dep_proc(50, NULL, 'D');
END;
/




































