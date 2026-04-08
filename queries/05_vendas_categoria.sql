
-- VENDAS POR CATEGORIA

SELECT 
	PSC.ProductCategoryID AS Id_Produto,
	PC.Name AS Nome,
	SUM(SOD.OrderQty) AS [Quantidade Vendida],
	CAST(SUM(SOD.LineTotal) AS DECIMAL(10,2)) AS [Valor Total],
	CAST(SUM(SOD.LineTotal)*1.0/SUM(SOD.OrderQty) AS DECIMAL(10,2)) AS [Ticket Médio]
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
	 