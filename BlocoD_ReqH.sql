SELECT Nome
FROM Clientes
WHERE Codigo_Cidade = 10
AND Nome LIKE 'MARIA%'

--Se for uma consulta feita com muita frequência, criaria um index 
CREATE NONCLUSTERED INDEX IDX_CLIENTECIDADE
ON CLIENTES (Codigo_Cidade, Nome);