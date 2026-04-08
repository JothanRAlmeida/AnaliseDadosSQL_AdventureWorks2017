
--EVOLUÇÃO DE VENDAS POR MÊS
WITH ReceitaMensal AS (
	SELECT
		YEAR(SH.OrderDate) AS Ano,
		MONTH(SH.OrderDate) AS Mes,
		CAST(SUM(SD.LineTotal) AS DECIMAL(10,2)) AS Faturamento
	FROM Sales.SalesOrderHeader SH
	JOIN Sales.SalesOrderDetail SD
		ON SH.SalesOrderID = SD.SalesOrderID
	GROUP BY 
		YEAR(SH.OrderDate),
		MONTH(SH.OrderDate)
)

SELECT 
	Ano,
	Mes,
	Faturamento,
	CAST(Faturamento - LAG(Faturamento) OVER (ORDER BY Ano, Mes) AS DECIMAL(10,2)) AS Evolucao
FROM ReceitaMensal 
ORDER BY 
	Ano,
	Mes