DELETE FROM Clientes
WHERE Codigo_Cliente BETWEEN 200 AND 100;

--Não funciona porque o primeiro valor do between precisa ser menor que o segundo

DELETE FROM Clientes
WHERE Codigo_Cliente BETWEEN 100 AND 200;