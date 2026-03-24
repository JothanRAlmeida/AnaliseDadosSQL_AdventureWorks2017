
-- RANKING DE CLIENTES POR VALOR COMPRADO
SELECT 
	RANK() OVER (ORDER BY SUM(SS.TotalDue) DESC) AS [Ranking],
	SS.CustomerID, 
	CONCAT(PP.FirstName,' ',PP.LastName) AS [Nome],
	SUM(SS.TotalDue) AS [Valor Comprado],
	COUNT(SS.SalesOrderID) AS [Número de Pedidos],
	(SUM(SS.TotalDue)*1.0)/COUNT(SS.SalesOrderID) AS [Ticket Médio Cliente]
FROM Sales.SalesOrderHeader SS
INNER JOIN Sales.Customer SC
	ON SS.CustomerID = SC.CustomerID
INNER JOIN Person.Person PP
	ON SC.PersonID = PP.BusinessEntityID
GROUP BY 
	SS.CustomerID,
	PP.FirstName,
	PP.LastName


-- VALIDAÇÃO DOS DADOS
/*
VERIFICANDO SE AS COLUNAS COM PERSONID = NULL NA TABELA 
CUSTOMERID POSSUEM CORRESPONDENTES NAS OUTRAS TABELAS UTILIZADAS
*/
SELECT * FROM Sales.SalesOrderHeader SS
INNER JOIN Sales.Customer SC
ON SS.CustomerID = SC.CustomerID
WHERE SC.PersonID IS NULL

SELECT * FROM Person.Person WHERE BusinessEntityID IN(
SELECT PersonID FROM Sales.Customer
WHERE PersonID IS NULL)


