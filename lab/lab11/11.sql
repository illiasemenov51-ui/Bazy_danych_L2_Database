--121
Create Schema Rising;
go
Create Table Rising.Tablica (Id INT);
go
Drop Table Rising.Tablica
go
Drop Schema Rising;
go
---122
CREATE VIEW Risiing AS
SELECT e.EMPNO, e.ENAME, e.JOB, e.MGR, d.DNAME, d.LOC
FROM dbo.EMP e
JOIN DEPT d ON e.DEPTNO = d.DEPTNO
go
SELECT * FROM Risiing WHERE MGR IS NOT NULL
go
DROP VIEW IF EXISTS Risiing
---123
Go
CREATE FUNCTION dbo.DDATE
(@HIREDATE DATE)
RETURNS INT
AS BEGIN
RETURN DATEDIFF(YEAR, @HIREDATE, GETDATE())
END 
GO
SELECT ENAME, HIREDATE, dbo.DDATE(HIREDATE)
FROM dbo.EMP;
---124
GO
CREATE FUNCTION dbo.DDAY(@INPUTDATE DATE)
RETURNS INT
AS
BEGIN
    DECLARE @day INT;
    SET @day = DAY(@INPUTDATE);
 
    RETURN (
        SELECT CASE
            WHEN @day % 2 = 0 THEN 1
            ELSE 0
        END
    );
END;
---126
GO
CREATE PROCEDURE dbo.SSSALARY
AS
BEGIN
    DECLARE @averageSalary DECIMAL(10, 2);
    SELECT @averageSalary = AVG(Sal) FROM EMP;
    SELECT @averageSalary AS AverageSalary;
END;
GO
EXECUTE GetAverageSal
---127
GO
CREATE PROCEDURE dbo.OORDER
    @CustomerId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        OrderId,       
        OrderDate,      
        TotalAmount     
    FROM 
        dbo.Orders
    WHERE 
        CustomerId = @CustomerId;
END
GO
---128
GO
CREATE PROCEDURE dbo.CCcUSTOMER
    @CustomerId INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Customers
    SET IsActive = 0 
    WHERE CustomerId = @CustomerId;
END
GO
---129
GO
CREATE PROCEDURE dbo.EeeMPLOYE
    @EMPNO INT,
    @NewSalary DECIMAL(10, 2)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.EMP
    SET SAL = @NewSalary
    WHERE EMPNO = @EMPNO;
END
GO
---130
GO
CREATE PROCEDURE dbo.OOeoRDER
    @OrderId INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Orders
    SET OrderStatus = 'Completed'
    WHERE OrderId = @OrderId;
END
GO