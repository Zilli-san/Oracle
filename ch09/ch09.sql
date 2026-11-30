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

--- Q9.3 my_last_day======================================
CREATE OR REPLACE FUNCTION my_last_day (p_date VARCHAR2)
    RETURN VARCHAR2
    IS
    v_date   VARCHAR2(20);
    v_year   NUMBER;
    v_month  NUMBER;
BEGIN
    v_date := REPLACE(p_date, '-', '');

    IF NVL(LENGTH(v_date), 0) <> 8 THEN
        RETURN '입력일자 오류';
    END IF;

    v_year  := TO_NUMBER(SUBSTR(v_date, 1, 4));
    v_month := TO_NUMBER(SUBSTR(v_date, 5, 2));

    IF v_month = 12 THEN
        v_year  := v_year + 1;
        v_month := 1;
    ELSE
        v_month := v_month + 1;
    END IF;

    RETURN TO_CHAR(
            TO_DATE(v_year || LPAD(v_month, 2, '0') || '01', 'YYYYMMDD') - 1,
            'YYYYMMDD'
           );
END;
/

-- TEST ===============
SELECT my_last_day('2026-02-15') AS feb_2026,
       my_last_day('20241210') AS dec_2024,
       my_last_day('2024-02-01') AS leap_year,
       TO_CHAR(LAST_DAY(DATE '2026-02-15'), 'YYYYMMDD') AS oracle_last_day,
       my_last_day('2026-2-1') AS bad_input
FROM dual;

---Q9.4 dept table + my_hier_dept_proc==========================================
DROP TABLE IF EXISTS ch09_dept PURGE;

CREATE TABLE ch09_dept (
                           department_id    NUMBER,
                           department_name  VARCHAR2(100),
                           levels           NUMBER
);

CREATE OR REPLACE PROCEDURE my_hier_dept_proc
    IS
BEGIN
    DELETE FROM ch09_dept;

    INSERT INTO ch09_dept (department_id, department_name, levels)
    SELECT department_id,
           LPAD(' ', 3 * (LEVEL - 1)) || department_name,
           LEVEL
    FROM departments
    START WITH parent_id IS NULL
    CONNECT BY PRIOR department_id = parent_id;

    COMMIT;
END;
/
---
BEGIN
    my_hier_dept_proc;
END;
/

SELECT *
FROM ch09_dept;

--- Q9.5 my_new_job_proc2==========================================
CREATE OR REPLACE PROCEDURE my_new_job_proc2 (
    p_job_id     IN jobs.job_id%TYPE,
    p_job_title  IN jobs.job_title%TYPE,
    p_min_sal    IN jobs.min_salary%TYPE,
    p_max_sal    IN jobs.max_salary%TYPE
)
    IS
BEGIN
    MERGE INTO jobs j
    USING (SELECT p_job_id AS job_id FROM dual) src
    ON (j.job_id = src.job_id)
    WHEN MATCHED THEN
        UPDATE SET j.job_title   = p_job_title,
                   j.min_salary  = p_min_sal,
                   j.max_salary  = p_max_sal,
                   j.update_date = SYSDATE
    WHEN NOT MATCHED THEN
        INSERT (j.job_id, j.job_title, j.min_salary, j.max_salary, j.create_date, j.update_date)
        VALUES (p_job_id, p_job_title, p_min_sal, p_max_sal, SYSDATE, SYSDATE);

    COMMIT;
END;
/

--- TEST1-A NEW JOB
BEGIN
    my_new_job_proc2('SM_JOB2', 'Sample JOB2', 1000, 5000);
END;
/

SELECT *
FROM jobs
WHERE job_id = 'SM_JOB2';

--- TEST2
BEGIN
    my_new_job_proc2('SM_JOB2', 'Sample JOB2 Updated', 2000, 6000);
END;
/

SELECT *
FROM jobs
WHERE job_id = 'SM_JOB2';


--- Q9.6 ===================================
DROP TABLE IF EXISTS ch09_departments PURGE;

CREATE TABLE ch09_departments AS
SELECT department_id, department_name, parent_id
FROM departments;

CREATE OR REPLACE PROCEDURE my_dept_manage_proc (
    p_dept_id    IN ch09_departments.department_id%TYPE,
    p_dept_name  IN ch09_departments.department_name%TYPE,
    p_parent_id  IN ch09_departments.parent_id%TYPE,
    p_flag       IN VARCHAR2
)
    IS
    v_dept_cnt  NUMBER;
    v_emp_cnt   NUMBER;
BEGIN
    IF LOWER(p_flag) = 'upsert' THEN
        MERGE INTO ch09_departments d
        USING (SELECT p_dept_id AS department_id FROM dual) src
        ON (d.department_id = src.department_id)
        WHEN MATCHED THEN
            UPDATE SET d.department_name = p_dept_name,
                       d.parent_id       = p_parent_id
        WHEN NOT MATCHED THEN
            INSERT (d.department_id, d.department_name, d.parent_id)
            VALUES (p_dept_id, p_dept_name, p_parent_id);

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('부서 ' || p_dept_id || ' 저장 완료');

    ELSIF LOWER(p_flag) = 'delete' THEN
        SELECT COUNT(*)
        INTO v_dept_cnt
        FROM ch09_departments
        WHERE department_id = p_dept_id;

        IF v_dept_cnt = 0 THEN
            DBMS_OUTPUT.PUT_LINE('부서 ' || p_dept_id || '이(가) 없어 삭제할 수 없습니다');
            RETURN;
        END IF;

        SELECT COUNT(*)
        INTO v_emp_cnt
        FROM employees
        WHERE department_id = p_dept_id;

        IF v_emp_cnt > 0 THEN
            DBMS_OUTPUT.PUT_LINE('부서 ' || p_dept_id || '에 사원이 ' || v_emp_cnt || '명 있어 삭제할 수 없습니다');
            RETURN;
        END IF;

        DELETE FROM ch09_departments
        WHERE department_id = p_dept_id;

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('부서 ' || p_dept_id || ' 삭제 완료');

    ELSE
        DBMS_OUTPUT.PUT_LINE('flag는 upsert 또는 delete만 가능합니다');
    END IF;
END;
/

---
BEGIN
    my_dept_manage_proc(300, '신규부서', 10, 'upsert');
END;
/

SELECT *
FROM ch09_departments
WHERE department_id = 300;

BEGIN
    my_dept_manage_proc(300, '신규부서(수정)', 10, 'upsert');
END;
/

SELECT *
FROM ch09_departments
WHERE department_id = 300;

BEGIN
    my_dept_manage_proc(50, NULL, NULL, 'delete');
END;
/

BEGIN
    my_dept_manage_proc(300, NULL, NULL, 'delete');
END;
/
--- CH9 Q6.3
SELECT COUNT(*) AS dept_300_left
FROM ch09_departments
WHERE department_id = 300;





