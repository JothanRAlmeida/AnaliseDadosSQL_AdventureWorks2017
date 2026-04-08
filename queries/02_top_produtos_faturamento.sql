
--TOP 10 PRODUTOS MAIS VENDIDOS

WITH FaturamentoProdutos AS (
	SELECT 
		S.ProductID AS Id_Produto, 
		P.Name AS Nome,
		SUM(S.OrderQty) AS [Qtde. Vendas],
		CAST(SUM(S.LineTotal) AS DECIMAL(10,2)) AS [Faturamento]
	FROM Sales.SalesOrderDetail S
	INNER JOIN Production.Product P
		ON S.ProductID = P.ProductID
	GROUP BY 
		S.ProductID,
		p.Name
)

SELECT TOP 10 *
FROM FaturamentoProdutos
ORDER BY Faturamento DESC




--VALIDAÇÃO OS DADOS
/*
Verificando se o ticket médio seria igual ao valor
unitário do produto
*/
SELECT TOP 10
	ProductID, 
	SUM(OrderQty) AS [Qtde. Vendas],
	CAST(SUM(LineTotal) AS DECIMAL(10,2)) AS [Faturamento],
	UnitPrice,
	CAST(SUM(LineTotal)/SUM(OrderQty) AS DECIMAL(10,2)) AS [Ticket Médio]
FROM Sales.SalesOrderDetail
GROUP BY ProductID, UnitPrice
ORDER BY Faturamento DESC
