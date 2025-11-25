--111
CREATE TABLE uczelnia_146
(
Id int primary key identity (1,1) Not Null,
StudentId INT Not Null,
StudentImie VARCHAR(100) Not Null,
StudentNazwisko VARCHAR(100) Not Null,
DataRozpoczeciaStudiow Date Null,
DataZakonczeniaStudiow Date Null,
Miasto VARCHAR(100) Null,
WykladowcaId INT Not Null,
WykladowcaImie VARCHAR(100) Not Null,
DataZatrudnienia Date Null,
PrzedmiotId INT Not Null,
PrzedmiotNazwa VARCHAR(100) Not Null,
Ocena INT Null,
KierunekId INT Not Null,
KierunerNazwa VARCHAR(100) Not Null
)

--112
CREATE TABLE studenci_146
(
StudentId INT PRIMARY KEY IDENTITY(1,1) Not Null,
StudentImie VARCHAR (100) Not Null,
StudentNazwisko VARCHAR(100) Not Null,
DataRozpoczeciaStudiow DATE Null,
DataZakonczeniaStudiow Date Null,
Miasto VARCHAR(100) Null
)
CREATE TABLE wykladowcy_146
(
WykladowcaId INT PRIMARY KEY IDENTITY (1,1) Not Null,
Wykladowcalmie VARCHAR(100) Not Null,
WykladowcaNazwisko VARCHAR(100) Not Null,
Datazatrudnienia DATE Null
)
Select * from uczelnia_146
Select * from studenci_146
Select * from wykladowcy_146

--113
CREATE TABLE kierunki_146
(
KierunekId INT PRIMARY KEY IDENTITY(1,1) Not Null, 
KierunekNazwa VARCHAR(100) Not Null,
)

DROP TABLE IF EXISTS studenci

CREATE TABLE studenci_146
(

StudentId INT PRIMARY KEY IDENTITY (1,1) Not Null, 
StudentImie VARCHAR(100) Not Null, 
StudentNazwisko VARCHAR(100) Not Null,
DataRozpoczeciaStudiow DATE NuLL,
DataZakonczeniaStudiow Date NulL,
Miasto VARCHAR(100) Null, KierunekId INT Null,
FOREIGN KEY (KierunekId) REFERENCES kierunki_146 (KierunekId)
)

--114
CREATE TABLE przedmoity_146
(
przedmiotId INT PRIMARY KEY IDENTITY(1,1) Not Null,
PrzedmiotNazwa VARCHAR(100) Not Null
)

--115
CREATE TABLE studenci_przedmioty
(
PrzedmiotId INT Not Null,
FOREIGN KEY (PrzedmiotId) REFERENCES przedmioty_146 (PrzedmiotId),
StudentId INT Not Null,
FOREIGN KEY (StudentId) REFERENCES studenci_146 (StudentId),
Ocena koncowa INT Null
)

--116
CREATE TABLE wykladowcy_przedmioty
(
Wykladowcald INT Not Null,
FOREIGN KEY (wykladowcald) REFERENCES wykladowcy_147 (Wykladowcald), PredmiotId INT Not Null,
FOREIGN KEY (PrzedmiotId) REFERENCES przedmioty_147 (PrzedmiotId)
)

-- zad 117
Insert into kierunki_146
(KierunekNazwa)
VALUES
('Psychologia') , ('Finanse')

select * from kierunki_146

Insert into studenci_146
(StudentImie, StudentNazwisko, DataRozpoczeciaStudiow, Miasto,KierunekId)
VALUES 
(' Leon''Zawodowiec', Null, 'Singapur', 1),
('Slim', 'Shady', '2009-08-11% ''Budapeszt', 2),
('Sasha', 'Cohen', '2024-01-01' 'Frankfurt', 1)

select * from studenci_146
Insert into wykladowcy_146
(WykladowcaImie, WykladowcaNazwisko , DataZatrudnienia)
VALUES
('Kazik','Szultz', 'null'),
('Smeralda', 'Ludvickowa','2012-03-13')

select * from wykladowcy_146

Insert into przedmioty_146
(PrzedmiotNazwa)
Values
('Konfigurowanie'),('Zaludnianie')
select * from przedmiot_146

-- zad 118
INSERT INTO studenci_przedmioty_146 (PrzedmiotId, StudentId, OcenaKoncowa) VALUES
(1, 1, 4.5),
(2, 1, 5.0),
(3, 2, 3.5),
(4, 3, 4.0)

INSERT INTO wykladowcy_przedmioty_146 (PrzedmiotID, WykladowcaID) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2)

-- zad 19
SELECT 
    s.StudentName,
    p.SubjectName,
    sp.OcenaKoncowa
FROM 
    studenci_146 s
JOIN 
    studenci_przedmioty_146 sp ON s.StudentID = sp.StudentID
JOIN 
    przedmioty_146 p ON sp.PrzedmiotID = p.PrzedmiotID


-- zad 120
DROP TABLE IF EXISTS uczelnia_146;
