SELECT Codigo_Cidade, Nome
FROM Cidades
HAVING Estado = 'SP';

--Não funciona porque having é usado com funções de agregação, ele filtra grupos de informação 

SELECT Codigo_Cidade, Nome
FROM Cidades
where Estado = 'SP';