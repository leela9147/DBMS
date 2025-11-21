--FUNCTIONS
 --in plsql the  functions are stored permanantly and can  be called using select and also in another plsql block
 -- SYNTAX==  CREATE FUNCTION fun_name (parameters) RETURN return_type IS/AS
 --Whenever we want to declare something then we can declare after is and before begin
 
 --EX
 CREATE FUNCTION add_two(a NUMBER,b NUMBER) RETURN NUMBER AS
 C NUMBER;
 BEGIN
  C:=a+b;
  return c;
END;
/
drop function add_two;

SELECT add_two(10,20) from dual;

CREATE OR REPLACE FUNCTION wish(gender VARCHAR2,name VARCHAR) RETURN VARCHAR2 AS
res VARCHAR2(200);
BEGIN
  IF gender='Male' THEN
     res:='Hi, Mr.'||name;
  ELSE  
     res:='Hi, Ms.'||name;
  END IF;
  return res;
END;
/

SELECT wish(gender,name) from employee;
