

SELECT AVG(salary),SUM(salary),MAX(salary),MIN(salary)
FROM employees;
#自动过滤null

SELECT COUNT(salary),COUNT(employee_id),COUNT(1),COUNT(2),COUNT(commission_pct)
FROM employees;
#不包含null 输入任意数字1，2，3，。。。 都是可以查找到表格中数据行数

SELECT AVG(salary),SUM(salary)/COUNT(salary),AVG(commission_pct),SUM(commission_pct)/COUNT(commission_pct),
SUM(commission_pct)/107
FROM employees;

SELECT SUM(commission_pct)/COUNT(IFNULL(commission_pct,1))
FROM employees;

#GROUP BY
SELECT department_id,AVG(salary)
FROM employees
GROUP BY department_id;

SELECT department_id,job_id,AVG(salary)
FROM employees
GROUP BY department_id,job_id;

#select出现的非主函数字段必须声明在group by 中！！！！
#group by 声明在from where 后面    在 order by ,limit 前面！！

#with rollup  多一个把全部数据统计起来的一行
#使用 rollup 不能和 orderby 一起使用 是错误的！！
SELECT department_id,AVG(salary)
FROM employees
GROUP BY department_id WITH ROLLUP;


#HEAVING 涉及聚合函数使用heaving  不涉及用 where
SELECT department_id,MAX(salary)
FROM employees
GROUP BY department_id
HAVING MAX(salary)>10000;

SELECT department_id,MAX(salary)
FROM employees
WHERE department_id IN (10,20,30,40,50)
GROUP BY department_id
HAVING MAX(salary)>10000;

#WHERE 效率是高于 HAVING 因此没有聚合函数的情况下统一使用WHERE



#练习

SELECT MAX(salary),MIN(salary),AVG(salary),SUM(salary)
FROM employees;

SELECT  job_id,MAX(salary),MIN(salary),AVG(salary),SUM(salary)
FROM employees
GROUP BY job_id;

SELECT  job_id,COUNT(1)
FROM employees
GROUP BY job_id;

SELECT MAX(salary)-MIN(salary) different
FROM employees;

SELECT manager_id,MIN(salary)
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING MIN(salary)>=6000;


SELECT  s2.department_name,s2.location_id,COUNT(employee_id),AVG(salary)
FROM employees s1
RIGHT JOIN departments s2
ON s1.department_id=s2.department_id
GROUP BY s2.department_name,location_id
ORDER BY AVG(salary) ASC;

SELECT P2.department_name,P1.job_id,MIN(salary)
FROM employees P1
RIGHT JOIN departments P2
ON P1.department_id=P2.department_id
GROUP BY P2.department_id,P1.job_id;


















