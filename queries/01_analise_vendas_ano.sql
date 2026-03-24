--ANÁLISE DE VENDAS POR ANO

WITH Pedidos AS (
	SELECT 
		SH.SalesOrderID,
		DATEPART(YEAR,OrderDate) AS [Ano],
		SH.TotalDue,
		SUM(SD.OrderQty) AS [Total Produtos]
	FROM Sales.SalesOrderHeader SH
	INNER JOIN Sales.SalesOrderDetail SD
	ON SH.SalesOrderID = SD.SalesOrderID
	GROUP BY
		SH.SalesOrderID,
		DATEPART(YEAR,OrderDate),
		SH.TotalDue
)

SELECT 
	Ano, 
	SUM(TotalDue) AS [Receita Total],
	SUM([Total Produtos]) AS [Quantidade de Produtos Vendidos],
	COUNT(SalesOrderID) AS [Número de Pedidos],
	SUM(TotalDue)/SUM([Total Produtos]) AS [Ticket Médio]
FROM Pedidos
GROUP BY Ano
ORDER BY Ano
