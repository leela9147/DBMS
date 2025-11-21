set serveroutput on;

declare
   n number;
   r number;
   m number;
   l int;
begin
  n:=&val1;
  m:=n;
  r:=0;
  while n>0 loop
    l:=mod(n,10);
    r:=r*10+l;
    n:=n/10;
  end loop;
  DBMS_OUTPUT.PUT_LINE('1 '||r);
  if m=r then 
    DBMS_OUTPUT.PUT_LINE(n||' is a palindrome.');
  else
    DBMS_OUTPUT.PUT_LINE(n||' is not a palindrome.');
    end if;
end;
/

// To print every thing side by side you can use DBMS_OUTPUT.PUT() then all the things we have to print are appended like long string and to print that string you have to  use DBMS_OUTPUT.NEW_LINE

// FOR LOOP

DECLARE
 i NUMBER;
BEGIN
  for i in 1..10 loop
    DBMS_OUTPUT.PUT_LINE(i);
  end loop;
END;
/

//FOR REVERSE ORDER
DECLARE
 i NUMBER;
BEGIN
  for i in REVERSE 1..10 loop
    DBMS_OUTPUT.PUT_LINE(i);
  end loop;
END;
/

//NESTED LOOPS

DECLARE
i NUMBER;
j NUMBER;
BEGIN
  FOR i in 1..5 loop
    FOR j in 1..i LOOP
    DBMS_OUTPUT.PUT(j ||' ');
    END LOOP;
    DBMS_OUTPUT.NEW_LINE;
  end loop;
END;
/










