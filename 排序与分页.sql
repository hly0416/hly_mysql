
#OEDER BY 排序
#ASC升序    DESC 降序    默认升序
SELECT department_id,salary
FROM employees
ORDER BY salary ASC;

SELECT department_id,salary
FROM employees
ORDER BY salary DESC;

#可以对列别名排序  where不行
SELECT department_id,salary,salary*12 YSALARY 
FROM employees
ORDER BY YSALARY ASC;

#多条件排序
SELECT department_id,salary
FROM employees
ORDER BY department_id ASC,salary ASC;

#分页 limit 开始位置 偏移量
SELECT department_id,salary
FROM employees
ORDER BY salary ASC
LIMIT 0,1;

SELECT department_id,salary
FROM employees
ORDER BY salary ASC
LIMIT 10,20;

#limit必须写在最后


#练习

SELECT first_name,department_id,salary*12 yearsalary
FROM employees
ORDER BY yearsalary ASC,first_name ASC;

SELECT first_name,department_id,salary
FROM employees
WHERE salary NOT BETWEEN 8000 AND 17000
ORDER BY salary DESC
LIMIT 20,20;























