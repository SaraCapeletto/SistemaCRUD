SELECT c.Nome, ci.Nome AS Cidade
FROM Clientes c
INNER JOIN Cidades ci ON c.Codigo_Cidade = ci.Codigo_Cidade
WHERE cidade.Estado = 'SP';

--Não funciona porque o apelido da tabela cidades é ci

SELECT c.Nome, ci.Nome AS Cidade
FROM Clientes c
INNER JOIN Cidades ci ON c.Codigo_Cidade = ci.Codigo_Cidade
WHERE ci.Estado = 'SP';
