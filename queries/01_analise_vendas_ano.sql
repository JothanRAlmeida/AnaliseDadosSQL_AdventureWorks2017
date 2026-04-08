--ANÁLISE DE VENDAS POR ANO

SELECT 
	DATEPART(YEAR, SH.OrderDate) AS Ano,
	CAST(SUM(LineTotal) AS DECIMAL(10,2)) AS Faturamento,
	COUNT(SH.SalesOrderID) AS [Número de Pedidos],
	SUM(SD.OrderQty) AS [Qtde. Itens Vendidos],
	CAST(SUM(LineTotal)/COUNT(SH.SalesOrderID) AS DECIMAL(10,2)) AS [Ticket Médio]
FROM Sales.SalesOrderHeader SH
INNER JOIN Sales.SalesOrderDetail SD
	ON SH.SalesOrderID = SD.SalesOrderID
GROUP BY DATEPART(YEAR, SH.OrderDate)
ORDER BY Ano