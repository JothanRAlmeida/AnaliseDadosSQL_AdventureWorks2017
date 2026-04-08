
-- RANKING DE CLIENTES POR VALOR COMPRADO

SELECT 
	RANK() OVER (ORDER BY SUM(SD.LineTotal) DESC) AS Ranking,
	SH.CustomerID AS Id_Cliente,
	CONCAT(PP.FirstName,' ',PP.LastName) AS Nome,
	COUNT(DISTINCT SH.SalesOrderID) AS [Qtde. Compras],
	CAST(SUM(SD.LineTotal) AS DECIMAL(10,2)) AS [Total Gasto],
	CAST((SUM(SD.LineTotal)*1.0)/COUNT(SD.LineTotal) AS DECIMAL(10,2)) AS [Ticket Médio Cliente]
FROM Sales.SalesOrderHeader SH
INNER JOIN Sales.SalesOrderDetail SD
	ON SH.SalesOrderID = SD.SalesOrderID
INNER JOIN Sales.Customer SC
	ON SH.CustomerID = SC.CustomerID
INNER JOIN Person.Person PP
	ON SC.PersonID = PP.BusinessEntityID
GROUP BY
	SH.CustomerID,
	CONCAT(PP.FirstName,' ',PP.LastName)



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


