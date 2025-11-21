set serveroutput on;
CREATE OR REPLACE PROCEDURE print_rev_num(n NUMBER) IS 
i NUMBER;
BEGIN
     FOR i IN REVERSE 1..n LOOP
           DBMS_OUTPUT.PUT(i||' ');
     END LOOP;
     DBMS_OUTPUT.NEW_LINE;
END;
/

EXEC print_rev_num(10);

CREATE OR REPLACE PROCEDURE num_in_range(a IN NUMBER,b IN NUMBER) IS
i NUMBER;
BEGIN
    FOR i IN a..b LOOP
       DBMS_OUTPUT.PUT(i||' ');
    END LOOP;
       DBMS_OUTPUT.NEW_LINE;
END;
/

EXEC num_in_range(11,20); 

CREATE OR REPLACE FUNCTION fact_cnt(n NUMBER) RETURN NUMBER IS
c NUMBER;
i NUMBER;
BEGIN
     c:=0;
     FOR i IN 1..n LOOP
         IF MOD(n,i)=0 THEN 
           c:=c+1;
         END IF;
     END LOOP;
     return c;
END;
/

CREATE OR REPLACE PROCEDURE fact_cnt_in_range(a IN NUMBER,b IN NUMBER) IS
i NUMBER;
l NUMBER;
BEGIN
    FOR i IN a..b LOOP
        l:=fact_cnt(i);
        DBMS_OUTPUT.PUT(l||' ');
    END LOOP;
      DBMS_OUTPUT.NEW_LINE;
END;
/
EXEC fact_cnt_in_range(1,10);


CREATE OR REPLACE PROCEDURE print_prime(a IN NUMBER,b IN NUMBER) IS
i NUMBER;
l NUMBER;
BEGIN
    FOR i IN a..b LOOP
        l:=fact_cnt(i);
        IF l=2 THEN 
        DBMS_OUTPUT.PUT(i||' ');
        END IF;
    END LOOP;
      DBMS_OUTPUT.NEW_LINE;
END;
/
EXEC print_prime(1,10);

CREATE OR REPLACE PROCEDURE upd_age(d_name varchar2,new_age IN NUMBER) IS
