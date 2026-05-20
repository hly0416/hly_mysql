
#NOT NULL
#设置 NOT NULL 约束后不能设置为NULL 
#有NULL 的数据不能添加 NOT NULL 约束
#添加 删除 约束 用 alter 。。。modify 修改字段的约束
#删除时 直接 modeify 列名 类型  就行了 这样就没有not null 约束了

#唯一性约束 unique
CREATE DATABASE TESTYUESHU;
USE TESTYUESHU;
SELECT DATABASE();

CREATE TABLE EMP(
      ID INT UNIQUE,
      M_NAME VARCHAR(30),
      EMAIL VARCHAR(30) UNIQUE
);

INSERT INTO EMP(ID,M_NAME,EMAIL)
VALUES(1,'张三','123');

SELECT * FROM EMP;
INSERT INTO EMP(ID,M_NAME,EMAIL)
VALUES(1,'李四','1234');

#添加了unique 那么该列数据不能重复 不过如果是NULL 那么是可以重复的 可以都是NULL
CREATE TABLE STU(
        ID INT,
        M_NAME VARCHAR(30),
        CONSTRAINT STUID UNIQUE KEY(ID)
);
INSERT INTO STU
VALUES(1,'ASD'),
(2,'AWE');

INSERT INTO STU
VALUES(1,'QWER');

ALTER TABLE STU
MODIFY M_NAME VARCHAR(30) UNIQUE;

ALTER TABLE STU
MODIFY ID INT;

DESC STU;

#复合的唯一性约束
#只要有一个不一样都可以添加 只有完全相同才会禁止

#删除唯一性
ALTER TABLE STU
DROP INDEX M_NAME;


#主键约束 一个表中最多只能有一个主键约束
#说白了就是 唯一性约束+非空约束
CREATE TABLE ZHUJIAN(
      ID INT,
      M_NAME VARCHAR(30),
      CONSTRAINT IDYS PRIMARY KEY(ID)
);
DESC ZHUJIAN;
INSERT INTO ZHUJIAN
VALUES(1,'HHH');

INSERT INTO ZHUJIAN
VALUES(1,'QWE');#报错 主键不能重复

INSERT INTO ZHUJIAN
VALUES(NULL,'QAS')；#报错 逐渐不能为空NULL


#对于多列组合的主键约束 全部相同才报错  有一个为null就报错

CREATE TABLE ZHUJIAN2(
      ID INT,
      M_NAME VARCHAR(30)
);
DESC ZHUJIAN2;

#添加主键约束
ALTER TABLE ZHUJIAN2
MODIFY ID INT PRIMARY KEY;

#删除主键约束  在实际开发中不会去删除主键约束
ALTER TABLE ZHUJIAN2
DROP PRIMARY KEY;


#自增列 auto_increment
#一个表最多只能有一个自增长列
#自增长列约束的列必须是键列（主键列，唯一键列）
#自增约束的列的数据类型必须是整数类型

CREATE TABLE AUTO(
      ID INT PRIMARY KEY auto_increment,
      M_NAME VARCHAR(30)
);
DESC AUTO;

INSERT INTO AUTO(M_NAME)
VALUES('ASD'),('LNH'),('QWE');
SELECT * FROM AUTO;#这里id不写那么自增长 分别为 1 2 3 

#实现 添加
#alter table 表名称 modify 字段名 数据类型 auto_increment

#去除
#alter table 表名称 modify 字段名 数据类型;


SELECT DATABASE();
#外键约束
CREATE TABLE DEP1(
      DEP_ID INT PRIMARY KEY
);
CREATE TABLE EMP1(
      ID INT PRIMARY KEY,
      DEPA_ID INT,
      CONSTRAINT F_EMP_DEP FOREIGN KEY (DEPA_ID) REFERENCES DEP1(DEP_ID)
);
INSERT INTO DEP1
VALUES(1),(3);

INSERT INTO EMP1
VALUES(1,1),(2,3);

SELECT *
FROM EMP1;

INSERT INTO EMP1
VALUES(4,2);#失败

#添加外键约束
#ALTER TABLE emp1
#ADD [CONSTRAINT emp_dept_id_fk] FOREIGN KEY(dept_id) REFERENCES dept(dept_id);

DESC EMP1;

#删
ALTER TABLE EMP1
DROP FOREIGN KEY F_EMP_DEP;
#再删索引
SHOW INDEX FROM EMP1;

ALTER TABLE EMP1
DROP INDEX F_EMP_DEP;#删除外键约束对应的索引



#check约束  check条件 需要满足条件才能操作

#default 默认值

#练习


CREATE DATABASE test04_emp;
use test04_emp;
SELECT DATABASE();
CREATE TABLE emp2(
id INT,
emp_name VARCHAR(15)
);
CREATE TABLE dept2(
id INT,
dept_name VARCHAR(15)
);

#1.向表emp2的id列中添加PRIMARY KEY约束
ALTER TABLE emp2
MODIFY id INT PRIMARY KEY;
#2. 向表dept2的id列中添加PRIMARY KEY约束
ALTER TABLE dept2
MODIFY id INT PRIMARY KEY;
#3. 向表emp2中添加列dept_id，并在其中定义FOREIGN KEY约束，与之相关联的列是dept2表中的id列。
ALTER TABLE emp2
ADD dept_id INT;

ALTER TABLE emp2
ADD CONSTRAINT emp_dep FOREIGN KEY (dept_id) REFERENCES dept2(id);



























