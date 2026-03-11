CREATE TABLE Customers (
CustomerID int PRIMARYkey NOT NULL,
Name varchar(50) NOT NULL,
city varchar(50) NOT NULL
);
CREATE TABLE Orders (
OrderID int PRIMARY key NOT NULL,
CustomerID int   NOT NULL,
OrderTotal int NOT NULL
);
INSERT INTO Customers (CustomerID, Name, City)
VALUES 
(1, 'Usman Ali', 'Lahore'),
(2, 'Ali Khan', 'Karachi'),
(3, 'Ahmed Raza', 'Islamabad'),
(4, 'Sara Ahmed', 'Karachi'),
(5, 'Zainab Bibi', 'Faisalabad'),
(6, 'Omer Sheikh', 'Karachi'),
(7, 'Hamza Malik', 'Lahore'),
(8, 'Ayesha Gul', 'Peshawar');
INSERT INTO Orders (OrderID, CustomerID, OrderTotal)
VALUES 
(101, 2, 50000),  -- Ali (Karachi)
(102, 2, 60000),  -- Ali (Karachi) -> Total 110,000 (VIP)
(103, 4, 15000),  -- Sara (Karachi)
(104, 4, 10000),  -- Sara (Karachi) -> Total 25,000 (Regular)
(105, 1, 5000),   -- Usman
(106, 6, 120000), -- Omer (Karachi) -> Total 120,000 (VIP)
(107, 3, 30000),  -- Ahmed
(108, 6, 5000),   -- Omer (Karachi)
(109, 2, 5000),   -- Ali (Karachi)
(110, 5, 12000),  -- Zainab
(111, 4, 2000),   -- Sara (Karachi)
(112, 7, 45000);  -- Hamza
SELECT 
    c.Name,
    SUM(o.OrderTotal) AS totallifetimespend,
    CASE 
        WHEN SUM(o.OrderTotal) > 100000 THEN 'VIP'
        ELSE 'REGULAR'
    END AS CustmerStatus
FROM Customers c 
JOIN Orders o ON c.CustomerID = o.CustomerID
-- LOWER() use karne se 'Karachi' khud-ba-khud 'karachi' ban jaye ga match ke liye
WHERE LOWER(c.city) = 'karachi' 
GROUP BY c.CustomerID, c.Name
HAVING SUM(o.OrderTotal) > 20000
ORDER BY totallifetimespend DESC;