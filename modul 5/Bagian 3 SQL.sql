-- Latihan 9 --
SELECT Name FROM Product WHERE Color = 'Blue'
UNION
SELECT Name FROM Product WHERE Color = 'Yellow';

-- Latihan 10 --
SELECT CustomerID FROM SalesOrder WHERE YEAR(OrderDate) = 2022
INTERSECT
SELECT CustomerID FROM SalesOrder WHERE YEAR(OrderDate) = 2023;

-- Latihan 11 --
SELECT ProductID FROM Product
EXCEPT
SELECT ProductID FROM SalesOrderDetail;