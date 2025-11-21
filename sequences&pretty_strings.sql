--DROP TABLE CUSTOMER;
CREATE TABLE customer(c_id NUMBER PRIMARY KEY,c_name VARCHAR2(100) NOT NULL);
INSERT INTO customer VALUES
(1,'Alice'),
(2,'Bob'),
(3,'Charlie');

SELECT * FROM CUSTOMER;

--DROP TABLE PRODUCTS;
CREATE TABLE products (
p_id NUMBER PRIMARY KEY,
p_name VARCHAR2(100) NOT NULL,
price NUMBER NOT NULL);

INSERT INTO products VALUES
(101,'Laptop',56000),
(102,'Table',8000),
(103,'Mouse',500);

SELECT * FROM PRODUCTS;

--DROP TABLE ORDERS;
CREATE TABLE orders(
order_id VARCHAR2(100) PRIMARY KEY,
customer_id NUMBER REFERENCES CUSTOMER(c_id),
product_id NUMBER REFERENCES products(p_id),
ord_date DATE DEFAULT CURRENT_DATE);

SELECT * FROM ORDERS;

--SEQUENCES
-- sequeses  helps to generate numbers in sequences
-- TO SEE THE NEXT VALUEIN THAT SEQUENCE then we have to use SEQ.NEXTVAL;--> here seq is your seq name
--to restart the seq u have to use -- ALTER SEQUENCE seq_name RESTART START WITH 1;
 CREATE SEQUENCE my_sequence START WITH 1 INCREMENT BY 1;
 
--To Generate pretty string like ord-00001 our sequence will generate the last number but to take 5 digit padding we using LPAD 
-- the LPAD means the left padding
--SYNTAX ==LPAD(seq_name,number of digits to pad, if number is less than no digits to pad then pad 0;
ALTER SEQUENCE my_sequence RESTART START WITH 1;

CREATE OR  REPLACE FUNCTION gen_ord_id  RETURN VARCHAR2 IS
BEGIN
 RETURN 'ORD-'||LPAD(my_sequence.NEXTVAL,5,0);
END;
/

INSERT INTO orders(order_id, customer_id,product_id)
VALUES
(gen_ord_id,1,102),
(gen_ord_id,2,103),
(gen_ord_id,3,103),
(gen_ord_id,1,101);

