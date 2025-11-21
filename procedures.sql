CREATE OR REPLACE PROCEDURE print_num(n NUMBER) IS
i NUMBER;
BEGIN
    FOR i IN 1..n LOOP 
        DBMS_OUTPUT.PUT_LINE(i);
    END LOOP;
END;
/

--to execute  procedures u can use EXEC pro_name;
-- or general pl sql way
-- OUT PARAMETER AND IN PARAMETER
-- IN PARAMETER
--     these can't be changed inside the procedure
--OUT PARAMETER
--      these are used to store the output from the procedures alternative for returns;

set serveroutput on;
EXEC print_num(10);

-- EXAMPLE FOR INPARAMETER AND OUT PARAMETER

CREATE OR REPLACE PROCEDURE square(a in number,b OUT NUMBER) IS
BEGIN
    b:=a*a;
    
END;
/

CREATE OR REPLACE PROCEDURE updsalary(e_id IN NUMBER,new_sal in NUMBER) IS
BEGIN
     UPDATE employee SET salary=new_sal where id=e_id;
END;
/

EXEC updsalary(113,65000);
select * from employee where id=113;

CREATE OR REPLACE PROCEDURE del_employee(emp_id NUMBER) IS
BEGIN
    DELETE FROM employee where id=emp_id;
END;
/

exec del_employee(113);

CREATE OR REPLACE PROCEDURE max_min_of_dep(d_name varchar2) is
min_sal NUMBER;
max_sal NUMBER;
BEGIN
    SELECT MIN(SALARY),MAX(SALARY) INTO MIN_SAL,MAX_SAL
    FROM EMPLOYEE WHERE DEPARTMENT=D_NAME;
    DBMS_OUTPUT.PUT_LINE('Highest salary from '||d_name||' department is '||max_sal);
    DBMS_OUTPUT.PUT_LINE('Lowest salary from '||d_name||' department is '||min_sal);   
END;
/
EXEC max_min_of_dep('HR');
select max(salary),min(salary) from employee where department='HR';


