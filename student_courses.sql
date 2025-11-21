DROP TABLE student;
drop table courses;
 CREATE TABLE student(
 s_id int PRIMARY KEY,
 name VARCHAR2(30) NOT NULL,
 age int,
 branch VARCHAR2(10));
 
  
 INSERT INTO student VALUES
 (409,'Leela',19,'AIML'),
 (408,'Lasya',18,'AIML'),
 (069,'Satya',18,'CSE');
 
  CREATE TABLE courses(
  c_id NUMBER PRIMARY KEY,
  name VARCHAR2(30) NOT NULL,
  duration NUMBER,
  price NUMBER);
  drop table courses;
  INSERT INTO courses VALUES
  (101,'Java',18,4000),
  (102,'Python',19,5000),
  (103,'DBMS',20,6000);
  
  CREATE TABLE faculty(
  f_id NUMBER PRIMARY KEY,
  name VARCHAR2(30) NOT NULL,
  salary NUMBER,
  age NUMBER CHECK(age>18));
  
  DROP TABLE  faculty;
  drop table staff_course_mapping;
  CREATE TABLE staff_course_mapping(
  feedback VARCHAR2(30),
  mapp_id NUMBER,
  faculty_id NUMBER REFERENCES faculty(f_id),
  course_id NUMBER REFERENCES courses(c_id),
  PRIMARY KEY(faculty_id,course_id));
  
  INSERT INTO faculty VALUES
  (1,'Pavan',50000,31,101),
  (2,'Ashok',75000,30,102),
  (3,'Babji',100000,34,103);
  Drop table enrollment;
  CREATE TABLE enrollment(
  enroll_id NUMBER,
  enroll_date DATE,
  grade VARCHAR2(2),
  course_id NUMBER REFERENCES courses(c_id),
  student_id NUMBER REFERENCES student(s_id),
  PRIMARY KEY(course_id,student_id));
  
  INSERT INTO enrollment VALUES
  (1,TO_DATE('01-01-2020','DD-MM-YYYY'),'A',101,409),
  (2,TO_DATE('02-01-2020','DD-MM-YYYY'),'A',102,409),
  (3,TO_DATE('02-01-2020','DD-MM-YYYY'),'A',103,409);
  
  
  
  
 
 