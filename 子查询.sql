
SELECT EMP1.last_name,EMP1.salary
FROM employees EMP1
JOIN employees EMP2
ON EMP1.salary>EMP2.salary AND EMP2.last_name='Abel';


#子查询  
#查询里面嵌套查询
SELECT last_name,salary
FROM employees
WHERE salary>(
              SELECT salary
              FROM employees
              WHERE last_name='Abel'
              );
              

#单行子查询 
#比如工资10000 已经确定了就只有一个 
SELECT last_name,salary
FROM employees
WHERE salary>(  
            SELECT salary
            FROM employees
            WHERE employee_id=149
            );
            
            
SELECT last_name,job_id,salary
FROM employees
WHERE job_id=(
             SELECT job_id
             FROM employees
             WHERE employee_id=141
             )
AND salary>(
             SELECT salary
             FROM employees
             WHERE employee_id=143
             );


SELECT last_name,employee_id,salary
FROM employees
WHERE salary=(
            SELECT MIN(salary)
            FROM employees
);

#题目：查询与141号员工的manager_id和department_id相同的其他员工的employee_id，
#manager_id，department_id

SELECT employee_id,manager_id,department_id
FROM employees
WHERE manager_id=(
                SELECT manager_id
                FROM employees
                WHERE employee_id=141
)
AND department_id=(
                SELECT department_id
                FROM employees
                WHERE employee_id=141
)
AND employee_id != 141;

#成对查询 
SELECT employee_id,manager_id,department_id
FROM employees
WHERE (manager_id,department_id)=(
                       SELECT manager_id,department_id
                       FROM employees
                       WHERE employee_id=141
)
AND employee_id!=141;


SELECT department_id,MIN(salary)
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING MIN(salary)>(
                  SELECT MIN(salary)
                  FROM employees
                  WHERE department_id=50
                  GROUP BY department_id

);

SELECT employee_id,last_name,
CASE department_id
	WHEN
      (SELECT department_id
      FROM departments
      WHERE location_id=1800)
  THEN
		'Canada'
	ELSE
		'USA'
  END  location
FROM employees;  
    
#多行子查询
#有多个 比如工资 1000 10000 3000 都满足

SELECT employee_id,last_name,salary
FROM employees
WHERE salary IN(
               SELECT MIN(salary)
               FROM employees
               GROUP BY department_id
);

#ANY ALL
#ANY 表示一个满足就行
#all 表示所有


SELECT department_id,AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) <= ALL(
                        SELECT AVG(salary)
                        FROM employees
                        GROUP BY department_id
);




#对于select出来的数据可以再次汇成一张表 就可以再对这张表用函数
SELECT department_id
FROM employees
GROUP BY department_id
HAVING AVG(salary) = (
            SELECT MIN(avg_sal)
            FROM (
                SELECT AVG(salary) avg_sal
                FROM employees
                GROUP BY department_id
                ) dept_avg_sal
            );


#空值问题
#使用in all 的时候如果数据当中有null的数据 就会返回空值 这是要特别注意到


#相关子查询
#内部查询与外部有关

#题目：查询员工中工资大于本部门平均工资的员工的last_name,salary和其department_id
#1.
SELECT last_name,salary,department_id
FROM employees EMP1
WHERE salary > (
              SELECT AVG(salary)
              FROM employees EMP2
              WHERE EMP2.department_id=EMP1.department_id
);

#2.
SELECT EMP1.last_name,EMP1.salary,EMP1.department_id
FROM employees EMP1,
(
SELECT department_id,AVG(salary) AVG_SALARY
FROM employees
GROUP BY department_id     
) EMP2
WHERE EMP1.department_id=EMP2.department_id
AND EMP1.salary>EMP2.AVG_SALARY;


#题目：查询员工的id,salary,按照department_name 排序
SELECT employee_id,salary
FROM employees EMP1
ORDER BY (
       SELECT department_name
       FROM departments DEP1
       WHERE EMP1.department_id=DEP1.department_id
);

#若employees表中employee_id与job_history表中employee_id相同的数目不小于2，
#输出这些相同id的员工的employee_id,last_name和其job_id


SELECT employee_id,last_name,job_id
FROM employees EMP1
WHERE 2<=(
       SELECT COUNT(1)
       FROM job_history JB1
       WHERE JB1.employee_id=EMP1.employee_id
);

#查询公司管理者的employee_id，last_name，job_id，department_id信息
#1自连接 
#DISTINCT 去重 
SELECT DISTINCT EMP1.employee_id,EMP1.last_name,EMP1.job_id,EMP1.department_id
FROM employees EMP1
JOIN employees EMP2
ON EMP2.manager_id=EMP1.employee_id;

#2 子查询
SELECT DISTINCT EMP1.employee_id,EMP1.last_name,EMP1.job_id,EMP1.department_id
FROM employees EMP1
WHERE EMP1.employee_id IN(
                    SELECT manager_id
                    FROM employees EMP2
);

#3.EXISTS 一旦找到直接结束单次 不用担心重复问题
SELECT EMP1.employee_id,EMP1.last_name,EMP1.job_id,EMP1.department_id
FROM employees EMP1
WHERE EXISTS(
           SELECT *
           FROM employees EMP2
           WHERE EMP1.employee_id=EMP2.manager_id 

);

#NOT EXISTS
#题目：查询departments表中，不存在于employees表中的部门的department_id和department_name

SELECT department_id,department_name
FROM departments dep1
WHERE NOT EXISTS(
            SELECT *
            FROM employees emp1
            WHERE dep1.department_id=emp1.department_id
);











            
            