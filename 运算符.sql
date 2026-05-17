#1.
#算术运算符
# 对字符串来说 数字字符串直接当数字 字母字符串等于0
SELECT 1+1,2+1,3+1,114514-114514,1*2,2*5+1,100+3.14159,100+'1',100*'2',100+'a',100*'a',100*'abcd','A'+'A'
FROM DUAL;

#除法得到的是浮点型 不管是否除尽
SELECT 100/2,100/1,100/0
FROM DUAL;

#取模
SELECT 100%3
FROM DUAL;

#查询员工id为偶数的员工
SELECT *
FROM employees
WHERE employee_id%2=0;


#2.
#比较运算符
SELECT 1=1,1='a',1='b',1='A',0='a','a'='a','a'='b',1=NULL #有NULL就是NULL
FROM DUAL;

SELECT last_name,commission_pct
FROM employees
WHERE commission_pct=NULL;    #无结果


#安全等于<=>  唯一区别是可以对null判断  为判断NULL而生
SELECT NULL<=>NULL
FROM DUAL;

SELECT last_name,commission_pct
FROM employees
WHERE commission_pct<=>NULL;   #可以找到所有为NULL的员工

#!= < <= > >=  遇到null都是null
SELECT 1!=1,1!=2,1<2,1<=2,1>2,1>=2
FROM DUAL;

#  IS NULL    IS NOT NULL    ISNULL(函数)

SELECT last_name,commission_pct
FROM employees
WHERE commission_pct IS NULL;

SELECT last_name,commission_pct
FROM employees
WHERE commission_pct IS NOT NULL;

SELECT last_name,commission_pct
FROM employees
WHERE ISNULL(commission_pct);

SELECT last_name,commission_pct
FROM employees
WHERE NOT commission_pct<=>NULL;

#LEAST GREAST

#都是数字比较大小 都是字符串比较字典序 有字符串和数字就都当字符串处理
#不过多深究 会用就行
SELECT LEAST(23,123,12),GREATEST('A','b','a','c'),LEAST('a',98,99),LEAST(NULL,1)
FROM DUAL;

#BETWEEN AND

SELECT employee_id,salary
FROM employees
WHERE salary BETWEEN 6000 AND 10000;

SELECT employee_id,salary
FROM employees
WHERE salary NOT BETWEEN 6000 AND 10000;

# IN   NOT IN
SELECT employee_id,salary
FROM employees
WHERE salary IN (6000,7000,8000,9000);

SELECT employee_id,salary
FROM employees
WHERE salary NOT IN(6000,7000,8000,9000);

# LIKE
#%表示任意个
SELECT first_name,salary
FROM employees
WHERE first_name LIKE '%a%';

SELECT first_name,salary
FROM employees
WHERE first_name LIKE '%a%' AND first_name LIKE '%e%';

#_表示仅仅一个
SELECT first_name,salary
FROM employees
WHERE first_name LIKE '_a%';

#\实现转义
SELECT first_name,salary
FROM employees
WHERE first_name LIKE '_\_a%';#结果得到第二个字符是_ ,第三个是a的所有字符串

#使用其他字符实现转义
SELECT last_name,salary
FROM employees
WHERE last_name LIKE '_$_a%' ESCAPE '$';

#正则表达式  REGEXP  
SELECT  'QWERT' REGEXP '^Q','ASDFGH' REGEXP '^a','zxcvb' REGEXP 'B$'
FROM DUAL;

#逻辑运算符 比较简单  AND OR NOT XOR(异或)不同为真 
#AND 优先级高于 OR

#位运算
SELECT 1&10,1|10,1>>1,1<<1,~1,1^10
FROM DUAL;


#练习

SELECT employee_id,first_name,last_name,salary
FROM employeeS
WHERE salary NOT BETWEEN 5000 AND 12000;

SELECT employee_id,first_name,last_name,salary,department_id
FROM employees
WHERE department_id IN (20,50);

SELECT employee_id,first_name,last_name,salary
FROM employeeS
WHERE salary NOT BETWEEN 5000 AND 12000;

SELECT employee_id,first_name,last_name,salary
FROM employeeS
WHERE commission_pct IS NOT NULL;

SELECT employee_id,first_name,last_name,salary
FROM employeeS
WHERE first_name LIKE '__a%';

SELECT employee_id,first_name,last_name,salary
FROM employeeS
WHERE first_name LIKE '%a%';

SELECT employee_id,first_name,last_name,salary
FROM employeeS
WHERE first_name LIKE '%a%' AND first_name LIKE '%e%';

SELECT employee_id,first_name,last_name,salary
FROM employeeS
WHERE first_name REGEXP 'E$';








































