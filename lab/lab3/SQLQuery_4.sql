--87
SELECT*FROM dbo.Countries
INSERT INTO  Countries (CountryName,Population, Continent)
VALUES  ('Poland', 15000000,'Europe')
--88
SELECT*FROM dbo.DEPT 
INSERT INTO dbo.DEPT (DEPTNO, DNAME, LOC) 
VALUES(41,'OPERATOR','Argentina')
--89
INSERT INTO dbo.Providers(CustomerName, Email, CountryID, IsActive)
SELECT CustomerID,'234', CountryID, IsActive FROM Customers  
WHERE CustomerID = 1 
--90
INSERT INTO dbo.DUMMY
SELECT Sal
FROM dbo.EMP
WHERE EMPNO = 7369 OR EMPNO = 7499
SELECT * FROM dbo.EMP
--91
INSERT INTO dbo.CurrentTime 
SELECT GETDATE() 
--92
DELETE FROM dbo.Countries
WHERE CountryID = (SELECT MAX(CountryID) FROM dbo.Countries)
--93
DELETE FROM dbo.DUMMY
WHERE DUMMY = (SELECT MAX(DUMMY) FROM dbo.DUMMY)
--94
DELETE cu FROM dbo.Customers cu Join dbo.Countries CO on cu.CountryID = co.CountryID
WHERE CountryName = 'Australia' and IsActive =7
--95
DELETE FROM dbo.CurrentTime
WHERE DAY(CurrentTime) = DAY(GETDATE()) - 1
--96 
UPDATE dbo.Customers
SET IsActive = 1
WHERE IsActive = 0
--97
UPDATE dbo.Customers
SET Email='email@example.pl'
WHERE CustomerID = 57
--98
Update dbo.EMP
SET SAL = sal*1.1
Where DEPTNO
In (select DEPTNO from dbo.DEPT Where LOC = 'DALLAS')