CREATE PROCEDURE SP_GRAVAR_CLIENTE
@Codigo_Cliente INT OUTPUT,
@CGC_CPF_Cliente VARCHAR(18),
@Nome VARCHAR(150),
@Telefone VARCHAR(15),
@Email VARCHAR(100),
@CEP CHAR(8),
@Codigo_Cidade INT
AS
BEGIN
	INSERT INTO Clientes (CGC_CPF_Cliente, Nome, Telefone, Email, CEP, Codigo_Cidade)
	VALUES (@CGC_CPF_Cliente, @Nome, @Telefone, @Email, @CEP, @Codigo_Cidade)

	SET @Codigo_Cliente = @@IDENTITY

	UPDATE Cidades
	SET Estado = 'SP'

	SELECT 'OK' AS Mensagem
END

/*Mudanças
Adicionando transaction 
Adicionando TRY CATCH
SCOPE_IDENTITY() ao invés de @@IDENTITY, pra obter o id do bloco em específico
SET NOCOUNT ON pra otimizar a procedure
Adicionando where no update da tabela CIDADES
Tratamento de erros 
*/

CREATE PROCEDURE SP_GRAVAR_CLIENTE
@Codigo_Cliente INT OUTPUT,
@CGC_CPF_Cliente VARCHAR(18),
@Nome VARCHAR(150),
@Telefone VARCHAR(15),
@Email VARCHAR(100),
@CEP CHAR(8),
@Codigo_Cidade INT
AS
BEGIN
	BEGIN TRY
		SET NOCOUNT ON

		BEGIN TRANSACTION;

		INSERT INTO Clientes (CGC_CPF_Cliente, Nome, Telefone, Email, CEP, Codigo_Cidade)
		VALUES (@CGC_CPF_Cliente, @Nome, @Telefone, @Email, @CEP, @Codigo_Cidade)

		SET @Codigo_Cliente = SCOPE_IDENTITY()

		UPDATE Cidades
		SET Estado = 'SP'
		where codigo = @Codigo_Cidade 

		COMMIT TRANSACTION;

		SELECT 'OK' AS Mensagem
	END TRY
	BEGIN CATCH
		IF @@TRANCOUNT > 0 --Erro
			ROLLBACK TRANSACTION;

		SELECT ERROR_MESSAGE() as MensagemErro;
	END CATCH
END
