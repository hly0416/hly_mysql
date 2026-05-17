SELECT *FROM employees;

SELECT DISTINCT department_id
FROM employees;

SELECT *FROM employees;

SELECT employee_id emp_id,salary "月工资",salary*12*(1+commission_pct) "年工资"
FROM employees;

SELECT employee_id emp_id,salary "月工资",salary*12*(1+IFNULL(commission_pct,0)) "年工资"
FROM employees;

SELECT *FROM `order`;

SELECT '尚硅谷',114514,employee_id,salary
FROM employees;

DESCRIBE employees;

DESC employees;

SELECT *
FROM employees
WHERE department_id=90;

SELECT *
FROM employees
WHERE last_name='king';

SELECT employee_id,last_name,salary*12 "YEAR SALAEY"
FROM employees;

SELECT DISTINCT job_id
FROM employees;

SELECT employee_id,salary
FROM employees
WHERE salary>12000;

SELECT employee_id,department_id
FROM employees
WHERE department_id=176;


DESC departments;

DESC employees;





















