
CREATE TABLE CIDADES
(
	CODIGO int IDENTITY(1,1) PRIMARY KEY,
	NOME varchar(100),
	ESTADO char(2),
	CEPINICIAL varchar(10),
	CEPFINAL varchar(10),
);
GO

CREATE TABLE CLIENTES
(
	CODIGO int IDENTITY (1,1) PRIMARY KEY,
	NOME varchar(100),
	CPFCNPJ varchar(14),
	FONE varchar(13),
	ENDERECO varchar(100),
	BAIRRO varchar(40),
	COMPLEMENTO varchar(100),
	CEP varchar(10),
	CODCIDADE int,
	EMAIL varchar(100),
	CONSTRAINT FK_CLIENTE_CIDADE FOREIGN KEY (CODCIDADE) REFERENCES CIDADES (CODIGO) ON UPDATE CASCADE ON DELETE SET NULL
);
GO

CREATE TRIGGER TRG_VERIFICACADASTROCLIENTE
ON CLIENTES
INSTEAD OF INSERT
AS
BEGIN
    DECLARE @Cep VARCHAR(10),
            @CepInicial VARCHAR(10),
            @CepFinal VARCHAR(10),
            @CodCidade int

    SELECT @Cep = TRY_CAST(replace(replace(CEP,'.',''),'-','') as int), @CodCidade = CODCIDADE from INSERTED

    SELECT @CepInicial = TRY_CAST(replace(replace(CEPINICIAL,'.',''),'-','') as int),
           @CepFinal = TRY_CAST(replace(replace(CEPFINAL,'.',''),'-','') as int) FROM CIDADES WHERE CODIGO = @CodCidade;
    
    IF (@CepInicial > 0 AND @CepFinal > 0 AND @Cep > 0)
    BEGIN
        IF (@Cep < @CepInicial) OR (@Cep > @CepFinal)    
        BEGIN
            RAISERROR('CEP inválido. O CEP informado deve estar dentro do intervalo da cidade.',16,1);
            ROLLBACK TRANSACTION;
            RETURN;        
        END
    END;

    INSERT INTO CLIENTES (NOME,CPFCNPJ,FONE,ENDERECO,BAIRRO,COMPLEMENTO,CEP,CODCIDADE,EMAIL)
    SELECT NOME,CPFCNPJ,FONE,ENDERECO,BAIRRO,COMPLEMENTO,CEP,CODCIDADE,EMAIL FROM inserted
END;

