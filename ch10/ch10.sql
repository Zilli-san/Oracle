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