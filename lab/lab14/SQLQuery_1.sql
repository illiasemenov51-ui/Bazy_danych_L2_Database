/*
Zadanie 1
Z tabeli dbo.Countries wybierz kraje, które:
- położone są tylko w North America [Continent] ORAZ mają liczbę ludności powyżej 12000000 [Population]
- LUB mają powierzchnię [Area] większą od 300000000 milionów
- LUB mają currency 'United States dollar'
*/

SELECT *
FROM dbo.Countries
WHERE (Continent = 'North America' AND Population > 12000000)
   OR Area > 300000000
   OR Currency = 'United States dollar';
/*
Zadanie 2
Z tabeli dbo.Countries wybierz kraje [CountryName]:
- które zaczynają się na literę F
- lub kończą się na literę d
Wyniki posortuj alfabetycznie (rosnąco)

*/
SELECT CountryName
FROM dbo.Countries
WHERE CountryName LIKE 'F%' OR CountryName LIKE '%d'
ORDER BY CountryName ASC;

/*
Zadanie 3
Policz, ile razy nazwa kraju [CountryName] Polska oraz Poland (obie te nazwy)
występuje w tabeli dbo.Countries
*/
SELECT COUNT(*) AS CountryCount
FROM dbo.Countries
WHERE CountryName IN ('Polska', 'Poland');

/*
Zadanie 4
Wybierz listę pracowników z tabeli dbo.EMP którzy mają szefa [MGR] oraz pracują CHICAGO
*/
SELECT *
FROM dbo.EMP
WHERE MGR IS NOT NULL
  AND DEPTNO IN (
      SELECT DEPTNO
      FROM dbo.DEPT
      WHERE LOC = 'CHICAGO'
  );


/*
Zadanie 5
Jaka jest średnia pensja [SAL]
z uwzględnieniem prowizji [COMM] w departamentach SALES oraz ACCOUNTING? (Wykorzystaj EMP, DEPT)
*/
SELECT AVG(SAL + COALESCE(COMM, 0)) AS AverageTotalCompensation
FROM dbo.EMP e
JOIN dbo.DEPT d ON e.DEPTNO = d.DEPTNO
WHERE d.DNAME IN ('SALES', 'ACCOUNTING');

/*
Zadanie 6
Wybierz z tabeli dbo.Orders zgrupowaną liczbę zamówień wg lat, złożonych po 1 stycznia 2022 roku,
ale tylko w tych latach po tej dacie, w których złożono maksimum 30 zamówień
*/
WITH OrdersAfter2022 AS (
    SELECT 
        YEAR(OrderDate) AS OrderYear, 
        COUNT(*) AS OrderCount
    FROM dbo.Orders
    WHERE OrderDate > '2022-01-01'
    GROUP BY YEAR(OrderDate)
)
SELECT OrderYear, OrderCount
FROM OrdersAfter2022
WHERE OrderCount <= 30;

/*
Zadanie 7
Wylicz z tabeli [dbo.Countries]:
- średnią liczbę ludności, zatytułuj kolumnę AveragePopulation
- maksymalną liczbę ludności, zatytułuj kolumnę MaxPopulation
- minimalną liczbę ludności, zatytułuj kolumnę MinPopulation
- sumę liczby ludności, zatytułuj kolumnę SumPopulation
*/
GO
 SELECT 
    AVG(Population) AS AveragePopulation,
    MAX(Population) AS MaxPopulation,
    MIN(Population) AS MinPopulation,
    SUM(Population) AS SumPopulation
FROM dbo.Countries
go --?????? nie wiem 

/*
Zadanie 8
Używając operacji na zbiorach (z zajęć o logice zbiorów)
i właściwego operatora wybierz z tabeli dbo.DEPT listę departamentów
(bez duplikatów) które:
- mają nazwę departamentu [DNAME] równe ACCOUNTING
- albo mają pracowników bez szefa
- albo mają siedzibę w NEW YORK
*/
(
Select DNAME From dbo.DEPT 
WHEre DNAME = 'ACCOUNTING')
UNION(
 Select DNAME FRom dbo.DEPT d Where Not Exists (
	Select 1
	from dbo.Emp e 
	Where e.DEPTNO = d.DEPTNO and e.MGR is not null
 )
)
UNION(
	Select DNAME AS CITY
	From dbo.DEPT
	Where loc='NEW YORK'
)
/*
Zadanie 9
Z tabeli dbo.Countries wybierz listę krajów i ich powierzchnie [Area] a także
dodatkową kolumnę "Kategoria" wg poniższych zasad:
- jeśli powierzchnia jest niższa lub równa niż 3287263 - wartość  wynosi Low
- jeśli powierzchnia jest większa od 3287263 ale mniejsza od 8515768 mln - wartość Medium
- jeśli powierzchnia jest większa od 8515768 - wartość High
*/
Select CountryName, Area 
From dbo.Countries
Where Area >3287263 And Area < 8515768 OR Area > 8515768



/*
Zadanie 10
Wybierz z tabeli EMP pracowników, którzy:
- zostali zatrudnieni przed 1 czerwca 1982 roku [HIREDATE]
- ORAZ mają szefa [MGR]
- ORAZ pracują w departamencie w NEW YORK [DLOC]
- ORAZ pracują w departamencie o nazwie ACCOUNTING [DNAME]
*/
SELECT e.*
FROM dbo.EMP e
JOIN dbo.DEPT d ON e.DEPTNO = d.DEPTNO
WHERE e.HIREDATE < '1982-06-01'
  AND e.MGR IS NOT NULL
  AND d.LOC = 'NEW YORK'
  AND d.DNAME = 'ACCOUNTING';

      
