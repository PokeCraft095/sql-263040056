-- Latihan 16 --
SELECT SalesOrderID, OrderDate,
 ROW_NUMBER() OVER(ORDER BY OrderDate DESC) as Urutan
FROM SalesOrder;

-- Latihan 17 --
SELECT TerritoryID, SalesPersonID, SalesYTD,
 RANK() OVER(PARTITION BY TerritoryID ORDER BY SalesYTD DESC)
as RankWilayah
FROM SalesPerson;

-- Latihan 18 --
SELECT SalesOrderID, OrderDate, TotalDue,
 SUM(TotalDue) OVER(ORDER BY OrderDate ROWS BETWEEN UNBOUNDED
PRECEDING AND CURRENT ROW) as RunningTotal
FROM SalesOrder;

-- Latihan 19 --
SELECT SalesOrderID, TotalDue,
 LAG(TotalDue, 1, 0) OVER(ORDER BY SalesOrderID) as
PreviousOrderAmt,
 TotalDue - LAG(TotalDue, 1, 0) OVER(ORDER BY SalesOrderID) as
Diff
FROM SalesOrder;

-- Latihan 20 --
SELECT Name, ListPrice,
 NTILE(4) OVER(ORDER BY ListPrice) as PriceQuartile
FROM Product
WHERE ListPrice > 0;
