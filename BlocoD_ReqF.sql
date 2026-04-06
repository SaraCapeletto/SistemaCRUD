SELECT c.Nome
FROM Clientes c
WHERE EXISTS (SELECT 1 FROM Cidades WHERE Nome = 'TUPA');

--Se queremos trazer somente os clientes dessa cidade, precisamos filtrar pelo código tambem

SELECT c.Nome
FROM Clientes c
WHERE EXISTS (SELECT 1 FROM Cidades WHERE Nome = 'TUPA' and codigo_cidade = c.codigo_cidade);
