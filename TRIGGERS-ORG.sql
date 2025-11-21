                                                                             TRIGGERS
SET SERVEROUTPUT ON;
SYNTAX

    CREATE OR REPLACE TRIGGER
     trigger_name
     [BEFORE | AFTER] -- FIRING ACTION
     [INSERT | UPDATE | DELETE]--DML OPERATION
     [FOR EACH ROW]--ROW LEVEL TRIGGERS
     ON table_name
     
     DECLARE
     BEGIN
     END;
     /

CREATE TABLE salary_change_log(
log_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
emp_id NUMBER REFERENCES employee(id),
prev_sal NUMBER NOT NULL,
new_sal NUMBER NOT NULL,
updated_on DATE DEFAULT CURRENT_DATE);


UPDATE employee SET salary=salary+5000 WHERE department='SW' AND salary IS NOT NULL;

-- PSEUDO RECORDS
-- These are the records
CREATE OR REPLACE TRIGGER 
sal_change_trigger
AFTER UPDATE OF SALARY ON employee 
FOR EACH ROW
BEGIN
INSERT INTO salary_change_log (emp_id,prev_sal,new_sal) VALUES(:OLD.id,:OLD.salary,:NEW.salary);
END;
/
SELECT * FROM salary_change_log;

DROP TABLE CUSTOMER;
DROP TABLE ORDERS;
DROP TABLE PRODUCTS;

CREATE TABLE customer (c_id NUMBER PRIMARY KEY,c_name VARCHAR2(100) NOT NULL,email VARCHAR2(200) UNIQUE);
INSERT INTO CUSTOMER VALUES
(1,'Alice','alice@gmail.com'),
(2,'Bob','bob@gmail.com'),
(3,'Charlie','charlie@gmail.com'),
(4,'Diana','diana@gmail.com');

CREATE TABLE products
(p_id NUMBER PRIMARY KEY,
p_name VARCHAR2(100) NOT NULL,
price NUMBER NOT NULL);

INSERT INTO products VALUES
(1,'Laptop',60000),
(2,'Table',8000),
(3,'Mouse',1000),
(4,'Keyboard',3000),
(5,'Tablet',36000);

CREATE TABLE orders (
ord_id NUMBER PRIMARY KEY,
c_id NUMBER REFERENCES customer(c_id),
p_id NUMBER REFERENCES products(p_id),
quantity NUMBER NOT NULL);

CREATE SEQUENCE seq START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE FUNCTION genarate_inv_id RETURN VARCHAR2 IS 
BEGIN
 RETURN 'INV-'||LPAD(seq.NEXTVAL,5,0);
END;
/

CREATE TABLE invoices (
inv_id VARCHAR2(20) PRIMARY KEY,
ord_id NUMBER REFERENCES orders(ord_id),
invoice_date DATE DEFAULT CURRENT_DATE,
total_amount NUMBER NOT NULL);

CREATE OR REPLACE TRIGGER 
ord_invoice_trigger
AFTER INSERT ON ORDERS
FOR EACH ROW
BEGIN
      INSERT INTO invoices(inv_id,ord_id,total_amount) VALUES(
      genarate_inv_id(),
      :new.ord_id,
      :new.quantity *(SELECT price from products where p_id=:new.p_id)); 
END;
/

INSERT INTO orders VALUES
(101,1,3,10),
(102,4,1,5),
(103,3,4,100);

SELECT * FROM orders;

SELECT * from invoices;









