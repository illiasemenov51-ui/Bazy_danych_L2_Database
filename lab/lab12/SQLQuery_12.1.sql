--zad 129
CREATE PROCEDURE UpdateEDD
  @EMPNO int,
  @NewSalary int
AS
BEGIN
  UPDATE dbo.EMP SET SAL = @NewSalary WHERE EMPNO = @EMPNO;
END;
go
select * from dbo.emp
EXECUTE UpdateEmployeSalary12 @EMPNO = 7499, @NewSalary = 3500

--zad 130
GO
CREATE PROCEDURE UpdateOrderStatus3
  @OrderId int
AS
BEGIN
  UPDATE dbo.Orders SET OrderStatus = 'Completed' WHERE OrderID = @OrderId;
END;
go

EXECUTE UpdateOrderStatus3 2
go
--zad 133
Go
DROP VIEW RandomView1
GO
CREATE VIEW RandomView1 AS
SELECT e.ENAME, e.EMPNO, e.JOB, d.DNAME, d.LOC
FROM dbo.EMP e
JOIN dbo.DEPT d ON d.DEPTNO = e.DEPTNO WHERE MGR IS NOT NULL
go
SELECT * FROM RandomView1
DENY SELECT ON RandomView TO mykytakos
 Go

--zad 133
CREATE ROLE Ref
ALTER ROLE randomrole ADD MEMBER random_member
DENY EXECUTE ON SCHEMA :: dbo TO Ref

-- zad 134
CREATE USER Illia123 WITH PASSWORD = 'Illia123'
ALTER ROLE db_datareader ADD MEMBER mykyta123

--zad 135
ALTER ROLE db_datareader DROP MEMBER mykyta123
DROP USER Illia123

--zad 136
DENY DELETE ON dbo.EMP TO [kostimy_aeh@students.vizja.pl]
DENY DELETE ON dbo.DEPT TO [kostimy_aeh@students.vizja.pl]
DENY DELETE ON dbo.SALGRADE TO [kostimy_aeh@students.vizja.pl]

--zad 137
SELECT * FROM fn_my_permissions('dbo.EMP', 'OBJECT');
GO