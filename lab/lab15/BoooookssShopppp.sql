
IF OBJECT_ID('[dbo].[Klients]', 'U') IS NOT NULL
DROP TABLE [dbo].[Klients];
GO

CREATE TABLE [dbo].[Klients]
(
    [numer_order] INT NOT NULL PRIMARY KEY,
    [id] INT NOT NULL,
    [email] NVARCHAR(100) NOT NULL,
    [num_tel] NVARCHAR(20) NOT NULL,
    [cost_orders] DECIMAL(10, 2) NOT NULL,
    [book_id] INT NOT NULL
);
GO

---- Znak N przed num. tel. pozwala na użycie znaku +
INSERT INTO [dbo].[Klients]([numer_order], [id], [email], [num_tel], [cost_orders], [book_id])
VALUES
(1, 101, 'jan.kowalski@example.com', N'+48 123-456-789', 39.99, 501), -- Polska
(2, 102, 'anna.nowak@example.com', N'+49 987-654-321', 29.99, 502), -- Niemcy
(3, 103, 'piotr.wisniewski@example.com', N'+44 456-789-123', 19.99, 503), -- Wielka Brytania
(4, 104, 'katarzyna.kowalczyk@example.com', N'+33 321-654-987', 24.99, 504), -- Francja
(5, 105, 'tomasz.zielinski@example.com', N'+39 654-321-987', 34.99, 505), -- Włochy
(6, 106, 'monika.lewandowska@example.com', N'+34 789-123-456', 14.99, 506), -- Hiszpania
(7, 107, 'michal.wozniak@example.com', N'+1 123-987-654', 44.99, 507), -- USA
(8, 108, 'aleksandra.dabrowska@example.com', N'+1 654-987-321', 22.99, 508), -- USA
(9, 109, 'adam.kaczmarek@example.com', N'+61 789-456-123', 27.99, 509), -- Australia
(10, 110, 'justyna.pawlowska@example.com', N'+86 321-123-456', 32.99, 510), -- Chiny
(11, 111, 'krzysztof.kwiatkowski@example.com', N'+48 321-654-987', 28.99, 511), -- Polska
(12, 112, 'ewelina.makowska@example.com', N'+49 123-789-456', 18.99, 512), -- Niemcy
(13, 113, 'lukasz.janowski@example.com', N'+44 321-987-654', 21.99, 513), -- Wielka Brytania
(14, 114, 'agata.pawlak@example.com', N'+33 456-123-789', 19.99, 514), -- Francja
(15, 115, 'mateusz.wrobel@example.com', N'+39 789-321-654', 25.99, 515), -- Włochy
(16, 116, 'maria.kaminska@example.com', N'+34 654-789-123', 29.99, 516), -- Hiszpania
(17, 117, 'pawel.michalski@example.com', N'+1 456-321-987', 22.99, 517), -- USA
(18, 118, 'julia.korzeniowska@example.com', N'+1 123-456-789', 31.99, 518), -- USA
(19, 119, 'rafal.piatek@example.com', N'+61 987-654-321', 27.99, 519), -- Australia
(20, 120, 'natalia.kowalczyk@example.com', N'+86 456-789-123', 35.99, 520); -- Chiny
GO

GO


IF OBJECT_ID('[dbo].[Workers]', 'U') IS NOT NULL
DROP TABLE [dbo].[Workers];
GO
cREATE TABLE [dbo].[Workers]
(
    [StatusID] INT NOT NULL PRIMARY KEY,
    [Position] NVARCHAR(50) NOT NULL,
    [Sal] INT NOT NULL,
    [FirstName] NVARCHAR(50) NOT NULL,
    [LastName] NVARCHAR(50) NOT NULL,
    [email] NVARCHAR(100) NOT NULL,
    [num_tel] NVARCHAR(20) NOT NULL,
    [StartedDate] DATE NOT NULL,
    [Nation] NVARCHAR(100) NOT NULL,
    [City] int NOT NULL
);
GO

INSERT INTO [dbo].[Workers] ([StatusID], [Position], [Sal], [FirstName], [LastName], [email], [num_tel], [StartedDate], [Nation], [City])
VALUES 
(1, 'Store Manager', 4000, 'Jan', 'Kowalski', 'jan.kowalski@example.com', N'+48 123-456-789', '2020-01-01', 'Poland', 501),
(2, 'Cashier', 2500, 'Anna', 'Nowak', 'anna.nowak@example.com', N'+49 987-654-321', '2021-02-15', 'Germany',502 ),
(3, 'Sales Associate', 3000, 'Piotr', 'Wisniewski', 'piotr.wisniewski@example.com', N'+44 456-789-123', '2019-03-20', 'United Kingdom', 503),
(4, 'Inventory Specialist', 3200, 'Katarzyna', 'Kowalczyk', 'katarzyna.kowalczyk@example.com', N'+33 321-654-987', '2018-04-10', 'France', 504),
(5, 'Customer Service Representative', 2700, 'Tomasz', 'Zielinski', 'tomasz.zielinski@example.com', N'+39 654-321-987', '2022-05-05', 'Italy', 505),
(6, 'Bookkeeper', 3500, 'Monika', 'Lewandowska', 'monika.lewandowska@example.com', N'+34 789-123-456', '2020-06-25', 'Spain', 506),
(7, 'Assistant Manager', 3800, 'Michal', 'Wozniak', 'michal.wozniak@example.com', N'+1 123-987-654', '2017-07-30', 'USA', 507),
(8, 'Marketing Specialist', 3600, 'Aleksandra', 'Dabrowska', 'aleksandra.dabrowska@example.com', N'+7 654-987-321', '2021-08-12', 'Ukraine', 508),
(9, 'Online Sales Coordinator', 3400, 'Adam', 'Kaczmarek', 'adam.kaczmarek@example.com', N'+61 789-456-123', '2019-09-23', 'Australia', 509),
(10, 'Warehouse Associate', 2800, 'Justyna', 'Pawlowska', 'justyna.pawlowska@example.com', N'+86 321-123-456', '2018-10-17', 'China', 510),
(11, 'Store Manager', 4000, 'Pawel', 'Adamski', 'pawel.adamski@example.com', N'+48 321-987-654', '2017-11-01', 'Poland', 511),
(12, 'Cashier', 2500, 'Joanna', 'Walczak', 'joanna.walczak@example.com', N'+49 654-321-789', '2022-12-14', 'Germany', 512),
(13, 'Sales Associate', 3000, 'Marek', 'Lis', 'marek.lis@example.com', N'+44 987-123-456', '2021-01-20', 'United Kingdom', 513),
(14, 'Inventory Specialist', 3200, 'Agnieszka', 'Mazur', 'agnieszka.mazur@example.com', N'+33 123-654-789', '2020-02-29', 'France', 514),
(15, 'Customer Service Representative', 2700, 'Krzysztof', 'Zajac', 'krzysztof.zajac@example.com', N'+39 789-654-123', '2019-03-15', 'Italy', 515),
(16, 'Bookkeeper', 3500, 'Ewa', 'Kaczor', 'ewa.kaczor@example.com', N'+34 123-987-321', '2018-04-18', 'Spain', 516),
(17, 'Assistant Manager', 3800, 'Andrzej', 'Wisniewski', 'andrzej.wisniewski@example.com', N'+1 456-789-123', '2017-05-22', 'USA', 517),
(18, 'Marketing Specialist', 3600, 'Beata', 'Kowalska', 'beata.kowalska@example.com', N'+7 321-987-654', '2022-06-30', 'Poland', 518),
(19, 'Online Sales Coordinator', 3400, 'Piotr', 'Nowak', 'piotr.nowak@example.com', N'+61 654-123-789', '2021-07-10', 'Germany', 519),
(20, 'Warehouse Associate', 2800, 'Marcin', 'Zielinski', 'marcin.zielinski@example.com', N'+86 789-321-456', '2020-08-01', 'Korea', 520);
GO

SELECT * FROM dbo.Workers;
IF OBJECT_ID('[dbo].[Costs]', 'U') IS NOT NULL
DROP TABLE [dbo].[Costs];
GO
CREATE TABLE [dbo].[Costs]
(
    [rent_office] DECIMAL(10, 2) NOT NULL, -- Koszt wynajmu biura
    [salary] DECIMAL(10, 2) NOT NULL, -- Wynagrodzenie
    [piar] DECIMAL(10, 2) NOT NULL -- Koszty reklamy
);
GO


INSERT INTO [dbo].[Costs] ([rent_office], [salary], [piar])
VALUES
(1580.25, 5120.75, 980.50), 
(1940.60, 6800.20, 1250.40), 
(1720.80, 5900.00, 1130.75), 
(1600.50, 5450.30, 1080.60), 
(1800.90, 6280.90, 1190.35), 
(1490.75, 4780.45, 970.25), 
(1980.30, 7000.50, 1270.60), 
(1750.40, 6050.10, 1145.80), 
(1650.60, 5550.70, 1090.45), 
(1850.80, 6350.85, 1210.55); 
GO
SELECT * FROM dbo.Costs;
GO
IF OBJECT_ID('[dbo].[StoreInfo]', 'U') IS NOT NULL
DROP TABLE [dbo].[StoreInfo];
GO

CREATE TABLE [dbo].[StoreInfo]
(
    Adres NVARCHAR(255),
    Name_Shef NVARCHAR(255),
    StartDate DATE,
    TimeWork INT
);

-- Insert sample data for 10 stores
INSERT INTO [dbo].[StoreInfo] (Adres, Name_Shef, StartDate, TimeWork) VALUES
('123 Sand Str', 'Illia Semenov', '2021-01-15', 8),
('456 Main Str', 'Ilon Mask', '2021-02-10', 10),
('59 Okopowa', 'Megan Fox', '2021-03-05', 9),
('124 Swieto', 'Bob Brown', '2021-04-20', 7),
('202 Cedar St', 'Volodymyr Godunko', '2021-05-30', 8),
('17 Smolycza', 'Misha kuz', '2021-06-25', 9),
('221 Br Str', 'Anna Korobka', '2021-07-14', 10),
('17 Jakubowycza', 'Andrey Anaiko', '2021-08-19', 8),
('17 Apple Str', 'Steve Jobs', '2021-09-22', 7),
('707 Willow St', 'Nicolas Kim Coppola', '2021-10-30', 9);
GO
Select * from dbo.StoreInfo;
GO
IF OBJECT_ID('[dbo].[OrderDetails]', 'U') IS NOT NULL
DROP TABLE [dbo].[OrderDetails];
GO

CREATE TABLE dbo.OrderDetails (
    [OrderID] INT NOT NULL PRIMARY KEY,
    [Amount]DECIMAL(10, 2) NOT NULL, 
    Country NVARCHAR(50) NOT NULL, 
    Quantity INT NOT NULL, -- Quantity of orders
    City NVARCHAR(50) NOT NULL 
);
GO

INSERT INTO [dbo].[OrderDetails] (Amount, OrderID, Country, Quantity, City)
VALUES
(39.99, 345, N'Poland', 2, N'Warsaw'),
(29.99, 678, N'Germany', 1, N'Berlin'),
(19.99, 932, N'United Kingdom', 1, N'London'),
(24.99, 124, N'France', 1, N'Paris'),
(34.99, 556, N'Italy', 1, N'Rome'),
(14.99, 782, N'Spain', 1, N'Madrid'),
(44.99, 212, N'USA', 3, N'New York'),
(22.99, 987, N'USA', 2, N'Los Angeles'),
(27.99, 543, N'Australia', 1, N'Sydney'),
(32.99, 456, N'China', 1, N'Beijing'),
(28.99, 672, N'Poland', 2, N'Krakow'),
(18.99, 135, N'Germany', 1, N'Hamburg'),
(21.99, 789, N'United Kingdom', 1, N'Manchester'),
(19.99, 908, N'France', 1, N'Lyon'),
(25.99, 302, N'Italy', 1, N'Milan'),
(29.99, 754, N'Spain', 1, N'Barcelona'),
(22.99, 431, N'USA', 1, N'San Francisco'),
(31.99, 219, N'USA', 2, N'Seattle'),
(27.99, 821, N'Australia', 1, N'Melbourne'),
(35.99, 342, N'China', 2, N'Shanghai');
GO
SELECT* From dbo.OrderDetails
GO


IF OBJECT_ID('[dbo].[Books1]', 'U') IS NOT NULL
DROP TABLE [dbo].[Books1];
GO

CREATE TABLE [dbo].[Books1]
(
    [BooksID] INT NOT NULL PRIMARY KEY,
    [Title] NVARCHAR(200) NOT NULL,
    [Author] NVARCHAR(100) NOT NULL,
    [Price] DECIMAL(10, 2) NOT NULL,
    [Publisher] NVARCHAR(100) NOT NULL,
    [YearPublished] INT NOT NULL
);
GO

-- Insert data into the Books table
INSERT INTO [dbo].[Books1] ([BooksID], [Title], [Author], [Price], [Publisher], [YearPublished])
VALUES
(501, 'The Great Gatsby', 'F. Scott Fitzgerald', 15.99, 'Scribner', 1925),
(502, 'To Kill a Mockingbird', 'Harper Lee', 10.99, 'J.B. Lippincott & Co.', 1960),
(503, '1984', 'George Orwell', 12.99, 'Secker & Warburg', 1949),
(504, 'Pride and Prejudice', 'Jane Austen', 9.99, 'T. Egerton', 1813),
(505, 'Moby-Dick', 'Herman Melville', 14.99, 'Harper & Brothers', 1851),
(506, 'War and Peace', 'Leo Tolstoy', 19.99, 'The Russian Messenger', 1869),
(507, 'The Odyssey', 'Homer', 11.99, 'Penguin Classics', -800),
(508, 'Ulysses', 'James Joyce', 13.99, 'Shakespeare and Company', 1922),
(509, 'The Catcher in the Rye', 'J.D. Salinger', 10.99, 'Little, Brown and Company', 1951),
(510, 'The Brothers Karamazov', 'Fyodor Dostoevsky', 17.99, 'The Russian Messenger', 1880);
GO

-- Drop and create the Promotion table
IF OBJECT_ID('[dbo].[Promotion12]', 'U') IS NOT NULL
DROP TABLE [dbo].[Promotion12];
GO

CREATE TABLE [dbo].[Promotion12]
(
    [Promotion12ID] INT NOT NULL PRIMARY KEY,
    [PromotionName] NVARCHAR(100) NOT NULL,
    [DiscountPercent] DECIMAL(5, 2) NOT NULL,
    [StartDate] DATE NOT NULL,
    [EndDate] DATE NOT NULL
);
GO

-- Insert data into the Promotion table
INSERT INTO [dbo].[Promotion12] ([Promotion12ID], [PromotionName], [DiscountPercent], [StartDate], [EndDate])
VALUES
(1, 'Summer Sale', 10.00, '2024-06-01', '2024-06-30'),
(2, 'Back to School', 15.00, '2024-08-15', '2024-09-15'),
(3, 'Black Friday', 25.00, '2024-11-25', '2024-11-30'),
(4, 'Holiday Sale', 20.00, '2024-12-15', '2024-12-31'),
(5, 'Spring Promotion', 12.00, '2024-03-01', '2024-03-31');
GO

SELECT b.Author, b.Price FROM dbo.Books1 b
WHERE  b.Author = 'James Joyce' 
AND Price > 10;
GO


SELECT book_id AS BookID, COUNT(*) AS TotalSales
FROM dbo.Klients
GROUP BY book_id;

SELECT book_id, COUNT(*) AS TotalOrders 
FROM Klients 
GROUP BY book_id 
HAVING COUNT(*) > 0;
GO

UPDATE Klients
SET email = 'new.email@example.com'
WHERE id = 1;
SELECT * FROM dbo.Klients
GO

UPDATE dbo.Workers
SET email = 'new.email@example.com'
WHERE StatusID = 11;
SELECT * FROM dbo.Workers
WHERE StatusID=11;
Go
