SELECT c.Codigo_Cidade, c.Nome, COUNT(*) AS Total
FROM Clientes c
GROUP BY c.Codigo_Cidade;

--Não funciona porque o group by deve conter todas as colunas do select (menos as agregadas)

SELECT c.Codigo_Cidade, c.Nome, COUNT(*) AS Total
FROM Clientes c
GROUP BY c.Codigo_Cidade, c.Nome;

