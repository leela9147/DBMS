set serveroutput on;

BEGIN
DBMS_OUTPUT.PUT_LINE('Hello LEELA');
END;
/
BEGIN
DBMS_OUTPUT.PUT_LINE('hello this is PLSQL');
END;
/

// DECLARATION OF VARIABLES
DECLARE
-- variable declaration-->variable_name,datatype
l int;
p int;
s int;
BEGIN
--Assignment Operator :=
l:=91;
p:=47;
s:=l+p;
DBMS_OUTPUT.PUT_LINE('Sum is: '||(l+p));
END;
/

-- to give values
DECLARE 
A INT;
B INT;
BEGIN
A:=&VAL1;
B:=&VAL2;
DBMS_OUTPUT.PUT_LINE('DIFFERENCE IS : '||(A-B));
END;
/

--AREA AND PERIMETER of Square

DECLARE
SIDE NUMBER;
BEGIN
SIDE:=&VAL;
DBMS_OUTPUT.PUT_LINE('AREA :' ||(SIDE * SIDE));
DBMS_OUTPUT.PUT_LINE('PERIMETER :'||(4* SIDE));
END;
/

--FETCHING VALUES USING INTO
DECLARE
sal1 NUMBER;
sal2 NUMBER;
BEGIN
 SELECT salary into sal1 from employee WHERE id=1;
 SELECT salary INTO sal2 FROM employee WHERE id=2;
 DBMS_OUTPUT.PUT_LINE('Sum of sal1 and sal2 :' ||(sal1+sal2));
END;
/

DECLARE
num NUMBER;
name VARCHAR2(20);
join_date date;
BEGIN
num :=91;
name:='Leela';
join_date:=CURRENT_DATE;
DBMS_OUTPUT.PUT_LINE('Number :'|| num);
DBMS_OUTPUT.PUT_LINE('IT''S MY NAME :'||name);
END;
/

DECLARE
doj DATE;
name VARCHAR2(20);
today_date date;
days NUMBER;
BEGIN
SELECT date_of_joining into doj from employee where id=1;
SELECT name INTO name from employee where id=1;
today_date:=CURRENT_DATE;
days:=today_date-doj;
DBMS_OUTPUT.PUT_LINE(name||'is working from:'||days||'days');
END;
/

--CONDITIONAL STATEMENTS
-- IF,ELSE ,ELSIF
-- Every if statement should end with end if

DECLARE
a int;
b int;
smallest int;
BEGIN
a:=&val1;
b:=&val2;
if a<b THEN 
   smallest:=a;
ELSE smallest :=b;
end if;
DBMS_OUTPUT.PUT_LINE('Smallest of '||a||' and '||b||' is :' ||smallest);
END;
/

--EVEN /ODD
DECLARE
num NUMBER;
BEGIN
num:=&val;
  IF MOD(num,2)=0 THEN
    DBMS_OUTPUT.PUT_LINE(num||' is even');
  ELSE 
    DBMS_OUTPUT.PUT_LINE(num||' is odd');
  END IF;
END;
/

//Largest of three
DECLARE
a NUMBER;
b NUMBER;
c NUMBER;
lar NUMBER;
BEGIN
a:=&val1;
b:=&val2;
c:=&val3;
  IF a>b AND a>c THEN
   lar:=a;
  ELSIF b>a AND b>c THEN 
   lar:=b;
  ELSE 
  lar:=c;
  END IF;
DBMS_OUTPUT.PUT_LINE('lARGEST OF '||a||' , '||b||' and '||c||' is : '||lar);
END;
/

//LOOPS 3 TYPES
--FOR,WHILE,SIMPLE LOOP
--Every loop must end with END LOOP;

DECLARE
n NUMBER;
i NUMBER;
BEGIN
 n:=&val;
 i:=1;
  WHILE i<=n/2 LOOP
     IF MOD(n,i)=0 THEN
        DBMS_OUTPUT.PUT_LINE('Factor of '||n||' : '||i);
     END IF;
     i:=i+1;
  END LOOP;
   DBMS_OUTPUT.PUT_LINE('Factor of '||n||' : '||n);
END;
/
