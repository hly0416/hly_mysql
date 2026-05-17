
#1.查询和Zlotkey相同部门的员工姓名和工资
SELECT EMP1.last_name,EMP1.salary
FROM employees EMP1
WHERE EMP1.department_id=(
                          SELECT department_id
                          FROM employees EMP2
                          WHERE EMP2.last_name='Zlotkey'
);

#2.查询工资比公司平均工资高的员工的员工号，姓名和工资
SELECT EMP1.employee_id,EMP1.last_name,EMP1.salary
FROM employees EMP1
WHERE EMP1.salary>(
                   SELECT AVG(salary)
                   FROM employees
);


#3.选择工资大于所有JOB_ID = 'SA_MAN'的员工的工资的员工的last_name, job_id, salary
SELECT EMP1.last_name,EMP1.job_id,EMP1.salary
FROM employees EMP1
WHERE EMP1.salary> ALL(
                      SELECT salary
                      FROM employees
                      WHERE job_id='SA_MAN'
);

#4.查询和姓名中包含字母u的员工在相同部门的员工的员工号和姓名
SELECT employee_id,last_name
FROM employees
WHERE department_id IN(SELECT DISTINCT department_id
                        FROM employees
                        WHERE last_name LIKE '%U%');

SELECT employee_id, last_name
FROM employees
WHERE department_id = ANY(
             SELECT DISTINCT department_id
             FROM employees
             WHERE last_name LIKE '%u%'
);

#5.查询在部门的location_id为1700的部门工作的员工的员工号
SELECT employee_id
FROM employees emp1
WHERE emp1.department_id=(
              SELECT department_id
              FROM departments dep1
              WHERE emp1.department_id=dep1.department_id
              AND dep1.location_id=1700
);

SELECT employee_id
FROM employees
WHERE department_id IN (
SELECT department_id
FROM departments
WHERE location_id = 1700
);

#6.查询管理者是King的员工姓名和工资
SELECT last_name,salary
FROM employees emp1
WHERE manager_id=(
               SELECT employee_id
               FROM employees emp2
               WHERE emp1.manager_id=emp2.employee_id
               AND emp2.last_name='King'
);

SELECT emp1.last_name,emp1.salary
FROM employees emp1
JOIN employees emp2
ON emp1.manager_id=emp2.employee_id
AND emp2.last_name='King';


#7.查询工资最低的员工信息: last_name, salary
SELECT last_name,salary
FROM employees
WHERE salary<=(
             SELECT MIN(salary)
             FROM employees
             );


#8.查询平均工资最低的部门信息
#1
SELECT *
FROM departments
WHERE department_id = (
                  SELECT department_id
                  FROM employees
                  GROUP BY department_id
                  HAVING AVG(salary)=
                  (
                  SELECT MIN(avg_salary)
                  FROM   (SELECT AVG(salary) avg_salary
                           FROM employees
                           GROUP BY department_id) avg_sal
                           )
);
#2

SELECT *
FROM departments
WHERE department_id=(

SELECT department_id
FROM employees
GROUP BY department_id
HAVING AVG(salary)<=ALL(
                     SELECT AVG(salary)
                     FROM employees
                     GROUP BY department_id
)
);


#9.查询平均工资最低的部门信息和该部门的平均工资（相关子查询）

SELECT dep1.*,(SELECT AVG(salary) FROM employees WHERE department_id=dep1.department_id)avgsal
FROM departments dep1
WHERE department_id = (
                  SELECT department_id
                  FROM employees
                  GROUP BY department_id
                  HAVING AVG(salary)=
                  (
                  SELECT MIN(avg_salary)
                  FROM   (SELECT AVG(salary) avg_salary
                           FROM employees
                           GROUP BY department_id) avg_sal
                           )
);
#10.查询平均工资最高的 job 信息

SELECT *
FROM jobs
WHERE job_id=(
         SELECT job_id 
         FROM employees
         GROUP BY job_id
         HAVING AVG(salary)<=ALL(
             SELECT AVG(salary)
             FROM employees
             GROUP BY job_id
             )

);
#11.查询平均工资高于公司平均工资的部门有哪些?
SELECT department_id
FROM employees
WHERE department_id IS NOT NULL
GROUP BY employee_id
HAVING AVG(salary)>(
          SELECT AVG(salary)
          FROM employees
);


#12.查询出公司中所有 manager 的详细信息
SELECT *
FROM employees emp1
WHERE EXISTS
(         SELECT manager_id
          FROM employees emp2
          WHERE  emp1.employee_id=emp2.manager_id 
);

SELECT *
FROM employees
WHERE employee_id IN(
               SELECT DISTINCT manager_id
               FROM employees
);

#13.各个部门中 最高工资中最低的那个部门的 最低工资是多少?


SELECT MIN(salary)
FROM employees emp1
WHERE department_id=(
SELECT department_id
FROM employees
GROUP BY department_id
HAVING MAX(salary)<=ALL(
                      SELECT MAX(salary)
                      FROM employees
                      GROUP BY department_id
                        )

);



#14.查询平均工资最高的部门的 manager 的详细信息: last_name, department_id, email, salary
SELECT last_name,department_id,email,salary
FROM employees
WHERE employee_id IN(
 SELECT DISTINCT manager_id
 FROM employees
)
AND department_id=(
SELECT department_id
FROM employees
GROUP BY department_id
HAVING AVG(salary)>=ALL(
SELECT AVG(salary)
FROM employees
GROUP BY department_id
)
);

#15. 查询部门的部门号，其中不包括job_id是"ST_CLERK"的部门号

SELECT department_id
FROM departments
WHERE department_id NOT IN(
SELECT DISTINCT department_id
FROM employees
WHERE job_id='st_clerk'
);

#16. 选择所有没有管理者的员工的last_name

SELECT last_name
FROM employees emp1
WHERE NOT EXISTS(
            SELECT *
            FROM employees emp2
            WHERE emp1.manager_id=emp2.employee_id
);

#17．查询员工号、姓名、雇用时间、工资，其中员工的管理者为 'De Haan'

SELECT employee_id,last_name,hire_date,salary
FROM employees emp1
WHERE manager_id=(
SELECT employee_id
FROM employees
WHERE last_name='De haan');

#18.查询各部门中工资比本部门平均工资高的员工的员工号, 姓名和工资（相关子查询）

SELECT employee_id,last_name,salary
FROM employees EMP1
WHERE salary>(SELECT AVG(salary)
              FROM employees EMP2
              GROUP BY department_id
              HAVING EMP2.department_id=EMP1.department_id
              );
#19.查询每个部门下的部门人数大于 5 的部门名称（相关子查询)

SELECT department_name
FROM departments DEP1
WHERE 5<(
SELECT COUNT(employee_id)
FROM employees EMP1
WHERE EMP1.department_id=DEP1.department_id
);


SELECT department_name
FROM departments DEP1
WHERE department_id IN(
                     SELECT department_id
                     FROM employees EMP1
                     WHERE 5<(
                            SELECT COUNT(employee_id)
                            FROM employees EMP2
                            WHERE EMP2.department_id=EMP1.department_id
                     )
                     
                     );



#20.查询每个国家下的部门个数大于 2 的国家编号（相关子查询）



         SELECT country_id
         FROM locations LOC1
         WHERE 2<(SELECT COUNT(department_id)
                            FROM departments DEP1
                            WHERE DEP1.location_id=LOC1.location_id
                            );





























