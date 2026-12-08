-- Latihan 1 --
SELECT Name, ListPrice
FROM Product
WHERE ListPrice > (SELECT AVG (ListPrice) FROM Product);

-- Latihan 2 --
SELECT CustomerID FROM Customer c
WHERE NOT EXISTS (
	SELECT 1 FROM SalesOrder s WHERE s.CustomerID = c.CustomerID
);

-- Latihan 3 --
SELECT Name, ListPrice, ProductCategoryID
FROM Product p1
WHERE ListPrice = (
	SELECT MAX(ListPrice)
	FROM Product p2
	WHERE p2.ProductCategoryID = p1.ProductCategoryID
);

-- Latihan 4 --
SELECT AVG(OrderTotal)
FROM (
	SELECT SalesOrderID, SUM(LineTotal) as OrderTotal
	FROM SalesOrderDetail
	GROUP BY SalesOrderID
) AS SubTable;