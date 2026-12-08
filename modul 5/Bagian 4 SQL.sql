-- Latihan 12 --
SELECT YEAR(OrderDate) as Year, MONTH(OrderDate) as Month,
SUM(TotalDue) as Total
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate), MONTH(OrderDate));

-- Latihan 13 --
SELECT ProductID, LocationID, SUM(Quantity)
FROM ProductInventory
GROUP BY CUBE(ProductID, LocationID);

-- Lathian 14 --
SELECT
 CASE WHEN GROUPING(YEAR(OrderDate)) = 1 THEN 'Grand Total' ELSE
CAST(YEAR(OrderDate) AS VARCHAR) END as Year,
 SUM(TotalDue)
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate));

-- Latihan 15 --
SELECT YEAR(OrderDate), CustomerID, SUM(TotalDue)
FROM SalesOrder
WHERE YEAR(OrderDate) = 2023
GROUP BY GROUPING SETS ( (YEAR(OrderDate)), (CustomerID) );