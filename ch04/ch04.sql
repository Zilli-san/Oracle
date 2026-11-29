SELECT employee_id,
       emp_name,
       phone_number,
       '(02)' || SUBSTR(phone_number, 5) AS new_phone
FROM employees
ORDER BY employee_id;


--- Q4.2 =======================================================

SELECT employee_id AS 사원번호,
       emp_name AS 사원명,
       hire_date AS 입사일자,
       TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date) / 12) AS 근속년수
FROM employees
WHERE MONTHS_BETWEEN(SYSDATE, hire_date) / 12 >= 10
ORDER BY 근속년수 DESC, hire_date;

--- 4.3 =====================================================

SELECT cust_name,
       cust_main_phone_number,
       REPLACE(cust_main_phone_number, '-', '/') AS new_phone_number
FROM customers;

--- 4.4 =====================================================

SELECT cust_name,
       cust_main_phone_number,
       TRANSLATE(cust_main_phone_number, '0123456789', 'acielsifke') AS new_phone_number
FROM customers;

--- 4.5 =====================================================

SELECT cust_name,
       cust_year_of_birth,
       DECODE(TRUNC((TO_NUMBER(TO_CHAR(SYSDATE, 'YYYY')) - cust_year_of_birth) / 10),
              3, '30대',
              4, '40대',
              5, '50대',
              '기타') AS generation
FROM customers;





















