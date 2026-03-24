
--TOP 10 PRODUTOS MAIS VENDIDOS

SELECT TOP 10
	S.ProductID, 
	P.Name,
	SUM(S.OrderQty) AS [Qtde. Vendas],
	SUM(S.LineTotal) AS [Faturamento]
FROM Sales.SalesOrderDetail S
INNER JOIN Production.Product P
	ON S.ProductID = P.ProductID
GROUP BY 
	S.ProductID,
	p.Name
ORDER BY Faturamento DESC


--VALIDAR OS DADOS
/*
Verificando se o ticket médio seria igual ao valor
unitário do produto
*/
SELECT TOP 10
	ProductID, 
	SUM(OrderQty) AS [Qtde. Vendas],
	SUM(LineTotal) AS [Faturamento],
	UnitPrice,
	SUM(LineTotal)/SUM(OrderQty) AS [Ticket Médio]
FROM Sales.SalesOrderDetail
GROUP BY ProductID, UnitPrice
ORDER BY Faturamento DESC
