## Análise de Vendas — AdventureWorks

### Contexto do Projeto

A Adventure Works Cycles é uma empresa fictícia presente na base de dados AdventureWorks2017, especializada na venda de bicicletas, acessórios e vestuário esportivo.
Nos últimos anos, a empresa observou variações no desempenho de vendas e solicitou uma análise de dados para compreender melhor o comportamento do faturamento e identificar oportunidades de melhoria na estratégia comercial.
Diante disso, foi realizada uma análise exploratória de vendas utilizando SQL, com o objetivo de responder algumas perguntas de negócio importantes.
As consultas foram executadas utilizando Microsoft SQL Server.

### Objetivo da Análise

O objetivo deste projeto é analisar o desempenho das vendas da empresa e gerar insights que possam auxiliar na tomada de decisões estratégicas.
As principais perguntas de negócio que nortearam a análise foram:

- Como evoluiu o faturamento da empresa ao longo do tempo?
- Quais produtos possuem maior impacto na receita?
- Quais são os clientes mais valiosos para o negócio?
- Existe variação significativa nas vendas ao longo dos meses?
- Quais categorias de produtos geram mais faturamento?

### Metodologia de Análise

A análise foi dividida em cinco etapas principais.

1. Visão Geral das Vendas
   Foi realizada uma análise do faturamento anual da empresa, considerando:

- Receita total
- Número de pedidos realizados
- Quantidade total de produtos vendidos
  Essa análise permite entender a evolução geral do desempenho comercial da empresa.

2. Produtos com Maior Faturamento
   Foram identificados os 10 produtos que mais geraram receita ao longo do período analisado.
   Essa análise ajuda a compreender:

- Quais produtos possuem maior impacto financeiro
- Quais itens podem receber maior foco em estratégias de marketing ou vendas

3.  Ranking de Clientes
    Foi criado um ranking de clientes com base no valor total gasto, incluindo também:

- Número de pedidos realizados
- Ticket médio por cliente
  Essa análise permite identificar clientes de alto valor, que podem ser alvo de estratégias de fidelização ou programas de relacionamento.

4. Evolução Mensal de Vendas
   Foi analisada a evolução do faturamento ao longo dos meses, permitindo identificar:

- Períodos de crescimento ou queda nas vendas
- Possíveis padrões de sazonalidade
  Esse tipo de análise é comum em cenários reais de negócios para monitorar tendências de desempenho.

5. Desempenho por Categoria de Produto
   Por fim, foi analisado o desempenho de vendas por categoria de produto, permitindo identificar quais categorias possuem maior participação na receita total da empresa.
   Essa análise ajuda na tomada de decisões relacionadas a:

- Gestão do portfólio de produtos
- Priorização de investimentos comerciais

### Critérios Técnicos Utilizados na Análise

Durante a análise foi necessário considerar a estrutura do modelo de dados da base AdventureWorks2017.
Para garantir consistência nas métricas utilizadas, foram adotados os seguintes critérios:

- Para análises de receita de pedidos, foi utilizada a coluna TotalDue, que representa o valor final pago pelo cliente, incluindo impostos e frete.
- Para análises de desempenho de produtos, foi utilizada a coluna LineTotal, que representa a receita gerada pelos itens vendidos em cada pedido.
  Essa distinção é importante porque TotalDue representa o valor financeiro completo da transação, enquanto LineTotal reflete apenas o valor relacionado aos produtos.

### Ferramentas Utilizadas

- SQL
- Microsoft SQL Server
- AdventureWorks2017

### Aprendizados

Durante o desenvolvimento deste projeto foi possível praticar e aplicar conceitos importantes de SQL para análise de dados, como:

- Agregações (SUM, COUNT)
- JOIN entre múltiplas tabelas
- CTE (Common Table Expressions)
- Window Functions (RANK, LAG)
- Análise temporal de dados
