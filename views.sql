------------------------------------------------------------------------------VIEWS----------------------------------------------------------------------------------------------------
--The views holds the  queries that we often use and they execute freshly whenever we call a views
--There are three types
--1) UPDATABLE VIEWS
--       allows you to write the update statements on them
--       when you write a updatable statement on them ,then the underlying table gets updated
--     *CONDITIONS
--      --> Views should not contain derived columns
--      --> View should be based on single table
--      --> View should not contain aggregations and group by s
--      -->View should not contain SET operations
--      --> it should not contain distinct keys
--      --> it should not be made up of subqueries
--      -->It should not contain joins
--2) NON-UPDATABLE VIEWS
--3) MATERIALISED VIEWS
--      It stores the data in the disk unlike the other views 
--      Inorder to get the correct data after change on the table you should do a refresh manually using a plsql block
CREATE MATERIALIZED VIEW dep_emp_cnt
as
SELECT department, count(*) as cnt
FROM employee
GROUP BY department;

SELECT * FROM dep_emp_cnt;

BEGIN
   DBMS_MVIEW.REFRESH('DEP_EMP_CNT');
END;
/
DELETE FROM employee where id=117;


CREATE VIEW topranked_emp_dept_wise
AS
WITH cte AS(
SELECT id,name,salary,department,
RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rank
from employee
WHERE salary IS NOT NULL)
select * from cte WHERE rank=1;

SELECT * FROM topranked_emp_dept_wise;

CREATE VIEW customer_order_cnt AS
SELECT c_name,count(*) as order_cnt FROM 
orders o
join 
customer c
on o.c_id=c.c_id
group by c_name,ord_id;

SELECT * FROM customer_order_cnt;