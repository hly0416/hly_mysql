DESC employees;
DESC locations;
DESC departments;

#三表查询 员工城市
SELECT *
FROM employees
WHERE last_name='Abel';

SELECT *
FROM departments
WHERE department_id=80;

SELECT *
FROM locations
WHERE location_id=2500;

#关联查询
SELECT employee_id,department_name
FROM employees,departments
WHERE employees.department_id=departments.department_id;


SELECT employees.department_id,departments.department_name,departments.department_id
FROM employees,departments
WHERE employees.department_id=departments.department_id;

#起别名
SELECT emp.department_id,dept.department_name,dept.department_id
FROM employees emp,departments dept
WHERE emp.department_id=dept.department_id;

#练习
SELECT S1.employee_id,S1.last_name,S1.department_id,S3.city
FROM employees S1,departments S2,locations S3
WHERE S1.department_id=S2.department_id AND S2.location_id=S3.location_id;


#非等值连接
SELECT S1.employee_id,S1.last_name,S1.SALARY,S2.grade_level
FROM employees S1,job_grades S2
WHERE S1.salary BETWEEN S2.lowest_sal AND S2.highest_sal;


#自连接  给一张表起多个别名
SELECT S1.employee_id,S1.last_name,S2.employee_id,S2.last_name
FROM employees S1,employees S2
WHERE S1.manager_id=S2.employee_id;


#内外连接
#sql99 实现内连接
SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
JOIN departments S2 
ON S1.department_id=S2.department_id;

SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name,S3.city
FROM employees S1 
JOIN departments S2 
ON S1.department_id=S2.department_id
JOIN locations S3
ON S2.location_id=S3.location_id;

#使用 JOIN ON 语句实现内连接  麻烦了点 但问题不大 
#一次一个JOIN ON 连接新的一张表


#sql99 实现外连接
#外连接 表示不满足条件的也显示 分为左外 右外 满外

#左外
SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
LEFT JOIN departments S2 
ON S1.department_id=S2.department_id;

#右外
SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
RIGHT JOIN departments S2 
ON S1.department_id=S2.department_id;

#MySQL不支持 full
SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
FULL JOIN departments S2 
ON S1.department_id=S2.department_id;


#unio  unio all
#unio all 不去重 尽可能都用这个

SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
LEFT JOIN departments S2 
ON S1.department_id=S2.department_id
WHERE S1.department_id IS NULL;

SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
RIGHT JOIN departments S2 
ON S1.department_id=S2.department_id
WHERE S1.department_id IS NULL;

#满外

SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
LEFT JOIN departments S2 
ON S1.department_id=S2.department_id
WHERE S1.department_id IS NULL
UNION ALL
SELECT S1.employee_id,S1.last_name,S2.department_id,S2.department_name
FROM employees S1 
RIGHT JOIN departments S2 
ON S1.department_id=S2.department_id;


#SQL99新特性

#1
SELECT S1.employee_id,S1.last_name,S2.department_name
FROM employees S1
JOIN departments S2 
ON S1.department_id=S2.department_id
AND S1.manager_id=S2.manager_id;

#自然连接
SELECT S1.employee_id,S1.last_name,S2.department_name
FROM employees S1
NATURAL JOIN departments S2;

#把表格里所有有公共部分的都进行等值连接 上面两种写法等价


#2
#using连接同名字段



#练习

SELECT S1.last_name,S1.department_id,S2.department_name
FROM employees S1
LEFT JOIN departments S2
ON S2.department_id=S1.department_id;


SELECT S1.job_id,S2.location_id
FROM employees S1
JOIN departments S2
ON S1.department_id=S2.department_id
WHERE S2.department_id=90;

SELECT S1.last_name,S2.department_name,S3.location_id,S3.city
FROM employees S1
LEFT JOIN departments S2
ON S1.department_id=S2.department_id
LEFT JOIN locations S3
ON S2.location_id=S3.location_id
WHERE S1.commission_pct IS NOT NULL;

SELECT S1.last_name,S1.job_id,S2.department_id,S2.department_name
FROM employees S1
JOIN departments S2
ON S1.department_id=S2.department_id
JOIN locations S3
ON S2.location_id=S3.location_id
WHERE S3.city='Toronto';

SELECT S2.department_name,S1.last_name,S1.salary,S3.street_address
FROM employees S1
JOIN departments S2
ON S1.department_id=S2.department_id
JOIN locations S3
ON S2.location_id=S3.location_id
WHERE S2.department_name='Executive';

SELECT S2.department_id
FROM employees S1
RIGHT JOIN departments S2
ON S1.department_id=S2.department_id
WHERE S1.department_id IS NULL;

SELECT S2.city
FROM departments S1
RIGHT JOIN locations S2
ON S1.location_id=S2.location_id
WHERE S1.department_id IS NULL;
















