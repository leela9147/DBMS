--DROP TABLE account;
CREATE TABLE account(
id NUMBER PRIMARY KEY,
name VARCHAR2(20) NOT NULL,
mail VARCHAR(30) UNIQUE);

--DROP TABLE orders CASCADE CONSTRAINTS;
CREATE TABLE orders(
o_id NUMBER PRIMARY KEY,
name VARCHAR2(20) NOT NULL,
price NUMBER NOT NULL,
a_id NUMBER REFERENCES account(id) ON DELETE CASCADE);

INSERT INTO account VALUES
(101,'Alice','alice@gmail.com'),
(102,'Bob','bob@gmail.com'),
(103,'Charlie','charlie@gmail.com');

INSERT INTO orders VALUES 
(1,'Blue Dress',3000,101),
(2,'Red Dress',4000,102),
(3,'Red heart',8000,103),
(4,'Gucci Bag',86000,101),
(5,'Channel Bag',74000,103),
(6,'Ferari',20000000,102);

SELECT * FROM account;

SELECT * FROM orders;

DELETE FROM account WHERE id=101;