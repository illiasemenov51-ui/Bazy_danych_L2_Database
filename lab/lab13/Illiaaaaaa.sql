with DepsNomanager As(
Select DEPTNO from dbo.Emp where mgr is null )
Select * from DepsNomanager--143


;With MaxSalar AS (
Select MAX(sal) as max_sal
from dbo.Emp AS max_salary),
LowEarrners as(
Select EMPNO, Ename, sal FRom dbo.emp Where sal<(select max_sal From MaxSalar)
)
Select * FROM LowEarrners
--144 

;With avgsal as (select avg(sal) as avgsal from emp) ,
	score as ( select DEPTNO, avg(sal) as score from emp group by DEPTNO having (select avgsal from avgsal) < avg(sal)
	)
	select * from score --145 

--146 
Go 
Select name
From sys.all_columns
Where name Like 'S%' Or name Like '%A'
Go

Select  s.name,  Count(*) as ile 
FRom sys.columns s
group by s.name order by ile desc --147
GO


WITH TableColumnCounts AS (
   SELECT t.object_id, t.name AS table_name,
       COUNT(c.column_id) AS column_count
   FROM sys.tables AS t
   JOIN sys.columns AS c ON t.object_id = c.object_id
   GROUP BY t.object_id, t.name
),
AverageColumnCount AS (
   SELECT AVG(column_count) AS avg_column_count
   FROM TableColumnCounts
)
SELECT
tcc.table_name, tcc.column_count
FROM
   TableColumnCounts AS tcc
CROSS JOIN
   AverageColumnCount AS acc
WHERE
   tcc.column_count > acc.avg_column_count
ORDER BY
   tcc.column_count DESC;--148