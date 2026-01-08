------------------------- sales reason ---------------------
SELECT TOP 1 
    p.EnglishProductName, 
    COUNT(r.SalesOrderNumber) AS number_of_sales
FROM dbo.FactInternetSalesReason r
JOIN dbo.DimSalesReason sr 
    ON r.SalesReasonKey = sr.SalesReasonKey
JOIN dbo.FactInternetSales fis 
    ON r.SalesOrderNumber = fis.SalesOrderNumber 
    AND r.SalesOrderLineNumber = fis.SalesOrderLineNumber
JOIN dbo.DimProduct p 
    ON fis.ProductKey = p.ProductKey
WHERE sr.SalesReasonName = 'Review'
GROUP BY p.EnglishProductName
ORDER BY number_of_sales DESC;


-------------Regional Sales Analysis------------------------------

SELECT SUM(fis.SalesAmount) as Total_Amount
FROM dbo.FactInternetSales fis
JOIN dbo.DimDate d 
    ON fis.OrderDateKey = d.DateKey
JOIN dbo.DimCustomer c 
    ON fis.CustomerKey = c.CustomerKey
JOIN dbo.DimGeography g 
    ON c.GeographyKey = g.GeographyKey
WHERE g.StateProvinceName = 'Ontario'   
  AND d.CalendarYear = 2012         
  AND d.WeekNumberOfYear = 39;



-------------Customer Analysis (Quarterly)---------

SELECT TOP 1 
    c.LastName, 
    COUNT(fis.SalesOrderNumber) as SalesCount
FROM dbo.FactInternetSales fis
JOIN dbo.DimDate d 
    ON fis.OrderDateKey = d.DateKey
JOIN dbo.DimCustomer c 
    ON fis.CustomerKey = c.CustomerKey
WHERE d.CalendarQuarter = 4 
GROUP BY c.LastName
ORDER BY SalesCount DESC;
