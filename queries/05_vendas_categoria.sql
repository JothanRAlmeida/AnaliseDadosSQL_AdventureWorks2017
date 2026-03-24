
-- VENDAS POR CATEGORIA

SELECT 
	PSC.ProductCategoryID,
	PC.Name,
	SUM(SOD.OrderQty) AS [Quantidade Vendida],
	SUM(SOD.LineTotal) AS [Valor Total],
	SUM(SOD.LineTotal)*1.0/SUM(SOD.OrderQty) AS [Ticket Médio]
FROM Sales.SalesOrderDetail SOD
INNER JOIN Production.Product PP
	ON SOD.ProductID = PP.ProductID
INNER JOIN Production.ProductSubcategory PSC
	ON PP.ProductSubcategoryID = PSC.ProductSubcategoryID
INNER JOIN Production.ProductCategory PC
	ON PSC.ProductCategoryID = PC.ProductCategoryID
GROUP BY
	PSC.ProductCategoryID,
	PC.Name
ORDER BY 
	[Valor Total] DESC;
	 