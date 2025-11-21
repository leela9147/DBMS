DROP TABLE student;
CREATE TABLE student(
roll_number NUMBER PRIMARY KEY,
name varchar2(20) NOT NULL,
math NUMBER,
phy NUMBER,
che NUMBER,
cs NUMBER,
es NUMBER,
eng NUMBER);

INSERT INTO student VALUES
(1,'Leela',98,97,99,96,100,97),
(2,'Lasya',99,98,97,95,99,98),
(3,'Satya',99,99,98,97,98,99),
(4,'Alekhya',98,97,96,97,98,99),
(5,'Yakshu',99,98,97,96,97,98),
(6,'Naveena',98,97,96,95,97,98);


with cte as(
SELECT roll_number,name,sum(math+phy+che+cs+es+eng) as t_score from student
group by roll_number,name,math
),
ranks as(
 SELECT roll_number,name,t_score,rank() over(order by t_score desc) as rank from cte order by rank)
SELECT name from ranks where rank=4;


--------------------------------------------------------------------------------------------------------------------------------------------------------------------
DROP TABLE STUDENTS CASCADE CONSTRAINTS;
CREATE TABLE students(
r_no NUMBER PRIMARY KEY,
name VARCHAR2(20),
branch VARCHAR2(20));

insert into students values
(1,'Leela','AIML'),
(2,'Satya','CSE'),
(3,'Varshini','AI ML');

CREATE MATERIALIZED VIEW my_view
as
SELECT * FROM students;

INSERT INTO students VALUES(4,'Chandhu','AIML');

SELECT * from my_view;
BEGIN
   DBMS_MVIEW.REFRESH('MY_VIEW');
END;
/
select * from my_view;

