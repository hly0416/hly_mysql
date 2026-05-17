
#创建表
CREATE TABLE IF NOT EXISTS EMPH
(
ID INT,
M_NAME VARCHAR(20),
HIRE_DATE DATE,
SALARY DOUBLE(10,2)

);

#增   
#如果为指明就是null
#一条记录
INSERT INTO EMPH(M_NAME,ID,HIRE_DATE,SALARY)
VALUES('HLY',0416,'2007-04-16',11451400);

#多条
INSERT INTO EMPH(M_NAME,ID,HIRE_DATE,SALARY)
VALUES
('111',122,'2001-01-02',123344),
('123',12344,'1233-12-21',12);#这里的时间必须合法。

SELECT *FROM EMPH;


#把另外一个表的数据添加过来
INSERT INTO EMPH(M_NAME,ID,HIRE_DATE,SALARY)
SELECT last_name,employee_id,hire_date,salary
FROM employees
WHERE department_id IN(10,20,30,40);

#注意一下这种形式添加有一个风险就是当另一个表的数据大小比我们这个表大的时候会报错
#所以要提前弄好防止错误


#update
UPDATE EMPH
SET HIRE_DATE=CURDATE(),SALARY=1
WHERE ID=122;


#delete
DELETE FROM EMPH
WHERE ID=122;

#MySQL8 新特性
#计算列

CREATE TABLE EXAMPLE
(
a INT,
b INT,
c INT GENERATED ALWAYS AS (a+b) VIRTUAL
);

INSERT INTO EXAMPLE(a,b)
VALUES (10,20);

SELECT * FROM EXAMPLE;

UPDATE EXAMPLE 
SET A=100;

# 1、创建数据库test01_library
CREATE DATABASE TEST01_LIBRARY;
USE TEST01_LIBRARY;
SELECT DATABASE();
# 2、创建表 books，表结构如下
CREATE TABLE BOOKS
(
ID INT,B_NAME VARCHAR(50),AUTHOR VARCHAR(50),PRICR FLOAT,
PUDATE YEAR,NOTE VARCHAR(50),NUM INT
);
DESC BOOKS;
# 3、向books表中插入记录

# 1）不指定字段名称，插入第一条记录
# 2）指定所有字段名称，插入第二记录
# 3）同时插入多条记录（剩下的所有记录）
INSERT INTO BOOKS
VALUES (1,'Tal of AAA','Dickes',23,'1995','novel',11);

INSERT INTO BOOKS(ID,B_NAME,AUTHOR,PRICR,PUDATE,NOTE,NUM)
VALUES (2,'EmmaT','Jane lura',35,'1993','joke',22);

INSERT INTO BOOKS
VALUES
(3,'Story of Jane','Jane Tim',40,'2001','novel',0),
(4,'Lovey Day','George Byron',20,'2005','novel',30),
(5,'Old land','Honore Blade',30,'2010','law',0),
(6,'The Battle','Upton Sara',30,'1999','medicine',40),
(7,'Rose Hood','Richard haggard',28,'2008','cartoon',28);

SELECT * FROM BOOKS;
# 4、将小说类型(novel)的书的价格都增加5。
UPDATE BOOKS
SET NUM=NUM+5
WHERE NOTE='novel';
SELECT * FROM BOOKS;

# 5、将名称为EmmaT的书的价格改为40，并将说明改为drama。
UPDATE BOOKS
SET PRICR=40,NOTE='dtama'
WHERE B_NAME='EmmaT';
SELECT * FROM BOOKS;
# 6、删除库存为0的记录。
DELETE FROM BOOKS
WHERE NUM=0;
SELECT * FROM BOOKS;
# 7、统计书名中包含a字母的书
SELECT *
FROM BOOKS
WHERE B_NAME LIKE '%a%';
# 8、统计书名中包含a字母的书的数量和库存总量
SELECT COUNT(*),SUM(NUM)
FROM BOOKS
WHERE B_NAME LIKE '%a%';
# 9、找出“novel”类型的书，按照价格降序排列
SELECT *
FROM BOOKS
WHERE NOTE='novel'
ORDER BY PRICR DESC;

# 10、查询图书信息，按照库存量降序排列，如果库存量相同的按照note升序排列
SELECT *
FROM BOOKS
ORDER BY NUM DESC,NOTE ASC;

# 11、按照note分类统计书的数量
SELECT SUM(NUM)
FROM BOOKS
GROUP BY NOTE;
# 12、按照note分类统计书的库存量，显示库存量超过30本的
SELECT NOTE,SUM(NUM)
FROM BOOKS
GROUP BY NOTE
HAVING SUM(NUM)>30;
# 13、查询所有图书，每页显示5本，显示第二页
SELECT *
FROM BOOKS
LIMIT 5,5;
# 14、按照note分类统计书的库存量，显示库存量最多的
#1.
SELECT MAX(SUM1)
FROM (SELECT SUM(NUM) SUM1
      FROM BOOKS
      GROUP BY NOTE 
      )NOTE1;
#2.
SELECT SUM(NUM)
FROM BOOKS
GROUP BY NOTE
HAVING SUM(NUM)>=ALL(SELECT SUM(NUM)
FROM BOOKS
GROUP BY NOTE);      
# 15、查询书名达到10个字符的书，不包括里面的空格
SELECT B_NAME
FROM BOOKS
WHERE CHAR_LENGTH(REPLACE(B_NAME,' ',''))>=10;
# 16、查询书名和类型，其中note值为novel显示小说，law显示法律，medicine显示医药，cartoon显示卡通，
#joke显示笑话
SELECT B_NAME "书名",NOTE,(CASE NOTE
	WHEN 'novel' THEN '小说'
  WHEN 'law' THEN '法律'
  WHEN 'medicine' THEN '医药'
  WHEN 'cartoon' THEN '卡通'
	ELSE '笑话'
  END
) "类型"
FROM BOOKS;
# 17、查询书名、库存，其中num值超过30本的，显示滞销，大于0并低于10的，显示畅销，为0的显示需要无货
SELECT B_NAME "书名",NUM "库存",(CASE NUM WHEN NUM>30 THEN '滞销'
                                           WHEN NUM>0 AND NUM<10 THEN '畅销'
                                           WHEN NUM=0 THEN '无货'
                                           ELSE '正常'
                                           END) "状态"
FROM BOOKS;

# 18、统计每一种note的库存量，并合计总量
SELECT SUM(NUM) SUM1 (SUM(SUM1))SUM2
FROM BOOKS
GROUP BY NOTE;

# 19、统计每一种note的数量，并合计总量
SELECT IFNULL(NOTE,'总数'),SUM(NUM)
FROM BOOKS
GROUP BY NOTE
WITH ROLLUP;

# 20、统计库存量前三名的图书
SELECT *
FROM BOOKS
ORDER BY NUM DESC
LIMIT 0,3;

# 21、找出最早出版的一本书
SELECT *
FROM BOOKS
ORDER BY PUDATE ASC
LIMIT 0,1;
# 22、找出novel中价格最高的一本书
SELECT *
FROM BOOKS
WHERE NOTE='novel'
ORDER BY PRICR DESC
LIMIT 0,1;
# 23、找出书名中字数最多的一本书，不含空格
SELECT *
FROM BOOKS
ORDER BY CHAR_LENGTH(REPLACE(B_NAME,' ','')) DESC
LIMIT 0,1;


#课后练习

CREATE DATABASE IF NOT EXISTS dbtest11 CHARACTER SET 'utf8';

USE DBTEST11;
SELECT DATABASE();

CREATE TABLE my_employees(
id INT(10),
first_name VARCHAR(10),
last_name VARCHAR(10),
userid VARCHAR(10),
salary DOUBLE(10,2)
);
CREATE TABLE users(
id INT,
userid VARCHAR(10),
department_id INT
);

SHOW TABLES;

#3. 显示表my_employees的结构
DESC my_employees;

#4. 向my_employees表中插入下列数据
INSERT INTO my_employees
VALUES
(1,'patel','ralph','rpatel',895),
(2,'dancs','betty','bdances',860),
(3,'biri','ben','bbiri',1100),
(4,'newman','chad','cnewman',750),
(5,'ropeburn','audrey','aropebur',1550);

SELECT *FROM my_employees;

INSERT INTO USERS
VALUES
(1,'rpatel',10),
(2,'bdances',10),
(3,'bbiri',20),
(4,'cnewman',30),
(5,'aropebur',40);

SELECT * FROM users;

UPDATE my_employees
SET last_name='drelxer'
WHERE id=3;

UPDATE my_employees
SET salary=1000
WHERE salary<900;


#多表删除操作
DELETE emp1,u1
FROM my_employees emp1
JOIN users u1
ON emp1.userid=u1.userid
AND emp1.userid='drelxer';

TRUNCATE TABLE my_employees












