

#对数据库 表 字段 都可以指定字符集

CREATE DATABASE  test_shuju;
USE test_shuju;
SELECT DATABASE();

#int类型
CREATE TABLE inttest(
 a INT,b INT(5),c INT(5) ZEROFILL
);
DESC inttest;#在这里 int 和 int(5)没啥区别
#重点是 int 和 int(5) zerofill

INSERT INTO inttest(a,b,c)
VALUES(111,111,111),
(111111,111111,111111);

SELECT * FROM inttest;
#未满五位 c中自动用前置0补齐 满了五位无所谓 不超过int的最大范围就行
#使用zerofull 自动有unsigned


#浮点数
CREATE TABLE doubletest(
      a FLOAT,
      b FLOAT(5,2),#表示三位整数，两位小数 小数超了进位 整数超了报错
      c DOUBLE,
      d DOUBLE(5,2)

);

INSERT INTO DOUBLETEST
VALUES (12345.1123233,123.123,1234.1,123.1234);

SELECT * FROM DOUBLETEST;

#double 和 float 存在 精度不够的问题
#使用 定点数 解决

#DECIMAL(M,N) 表示 m-n位整数n位小数
#和double float 一样一旦整数超了会报错 小数超了进位
#但是DECIMAL更精确

#想要范围更大用浮点类型
#想要精度更高用定点数

#进制BIT 默认一位二进制数


#时间
#year  统一写成四位 加引号
#DATE  '2007-04-16'  CURRENT_DATE 显示当前时间   now 也是当前时间 保括年月日时分秒
#TIME   时分秒   CURRENT_TIME 当前时分秒
#DATETIME  年月日时分秒  8字节 时间范围大
#TIMESTAMP  年月日时分秒 4字节  时间范围小

#DATETIME存的是啥显示就是啥  
#TIMESTAMP 显示和时区有关


#字符
#char 固定长度  char()
#varchar 可变长度  varchar()
#char(5) varchar(5) 都可以存放任意小于5长度的 但是 char不管你存多少空间都定了 varchar就省空间
#同时 char运行速度更快 
#char后面的空格在检索时不会显示
#varchar 后面的空格在检索时可以显示


#enum 枚举类型 一次选一个  忽略大小写
#set  集合类型  一个可以选多个






