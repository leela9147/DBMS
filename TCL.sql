show user;
select table_name from user_tables;
SELECT * FROM xyz;
---------------------------------------SAVEPOINT, ROLLBACK, COMMIT------------------------------
--6 rows selected.

--SQL> UPDATE xyz SET age=18 WHERE id=1;
--
--1 row updated.
--
--SQL> SAVE POINT afer_update;
--SP2-0116: Illegal SAVE command
--Help: https://docs.oracle.com/error-help/db/sp2-0116/
--SQL> SAVEPOINT afer_update;
--
--Savepoint created.
--
--SQL> UPDATE xyz SET age=18 WHERE id=2;
--
--1 row updated.
--
--SQL> ROLLBACK to after_update;
--ROLLBACK to after_update
--*
--ERROR at line 1:
--ORA-01086: savepoint 'AFTER_UPDATE' never established in this session or is
--invalid
--Help: https://docs.oracle.com/error-help/db/ora-01086/
--
--
--SQL> ROLLBACK to afer_update;
--
--Rollback complete.
--
--SQL> SELECT * FROM xyz;
--
--        ID NAME                AGE
------------ ------------ ----------
--         1 Lasya                18
--         2 Satya
--         3 Alekya
--         4 Yakshu
--         5 Naveena
--         6 Leela
--
--6 rows selected.
--
--SQL> commit;
--
--Commit complete.

select * from bank_account;

UPDATE bank_account SET balence=balence+4500 WHERE id=112;
UPDATE bank_account SET balence=balence+1000 WHERE id=111;
commit;
