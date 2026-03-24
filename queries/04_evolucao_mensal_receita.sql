
--EVOLUÇÃO DE VENDAS POR MÊS

WITH ReceitaMensal AS (
    SELECT
        YEAR(OrderDate) AS Ano,
        MONTH(OrderDate) AS Mes,
        SUM(TotalDue) AS ReceitaTotal
    FROM Sales.SalesOrderHeader
    GROUP BY
        YEAR(OrderDate),
        MONTH(OrderDate)
)

SELECT
    Ano,
    Mes,
    ReceitaTotal,
    ReceitaTotal - LAG(ReceitaTotal) OVER (ORDER BY Ano, Mes) AS Evolucao
FROM ReceitaMensal
ORDER BY Ano, Mes;