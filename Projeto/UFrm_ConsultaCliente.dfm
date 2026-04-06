object Frm_ConsultaCliente: TFrm_ConsultaCliente
  Left = 0
  Top = 0
  Caption = 'Consulta de Cliente'
  ClientHeight = 441
  ClientWidth = 703
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object DBGrid1: TDBGrid
    Left = 0
    Top = 0
    Width = 703
    Height = 441
    Align = alClient
    DataSource = sClientes
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'CODIGO'
        Title.Caption = 'C'#243'digo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOME'
        Title.Caption = 'Nome'
        Width = 241
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CPFCNPJ'
        Title.Caption = 'CPF/CNPJ'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'FONE'
        Title.Caption = 'Telefone'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CIDADE'
        Title.Caption = 'Cidade'
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ESTADO'
        Title.Caption = 'Estado'
        Width = 51
        Visible = True
      end>
  end
  object Clientes2: TADOQuery
    Connection = Dados.SQLConexao
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT C.CODIGO, C.NOME, C.CPFCNPJ, C.FONE, C.ENDERECO, C.BAIRRO' +
        ', C.CEP, CI.NOME CIDADE, CI.ESTADO'
      'FROM CLIENTES c'
      'LEFT JOIN CIDADES CI ON (CI.CODIGO = C.CODCIDADE)')
    Left = 264
    Top = 160
    object Clientes2CODIGO: TIntegerField
      FieldName = 'CODIGO'
    end
    object Clientes2NOME: TStringField
      FieldName = 'NOME'
      Size = 100
    end
    object Clientes2CPFCNPJ: TStringField
      FieldName = 'CPFCNPJ'
      Size = 14
    end
    object Clientes2FONE: TStringField
      FieldName = 'FONE'
      Size = 13
    end
    object Clientes2ENDERECO: TStringField
      FieldName = 'ENDERECO'
      Size = 100
    end
    object Clientes2BAIRRO: TStringField
      FieldName = 'BAIRRO'
      Size = 40
    end
    object Clientes2CEP: TStringField
      FieldName = 'CEP'
      Size = 10
    end
    object Clientes2CIDADE: TStringField
      FieldName = 'CIDADE'
      Size = 100
    end
    object Clientes2ESTADO: TStringField
      FieldName = 'ESTADO'
      FixedChar = True
      Size = 2
    end
  end
  object sClientes: TDataSource
    DataSet = Clientes
    Left = 368
    Top = 256
  end
  object Clientes: TFDQuery
    Connection = Dados.SQLConexao
    SQL.Strings = (
      
        'SELECT C.CODIGO, C.NOME, C.CPFCNPJ, C.FONE, C.ENDERECO, C.BAIRRO' +
        ', C.CEP, CI.NOME CIDADE, CI.ESTADO'
      'FROM CLIENTES c'
      'LEFT JOIN CIDADES CI ON (CI.CODIGO = C.CODCIDADE)')
    Left = 400
    Top = 128
    object ClientesCODIGO: TFDAutoIncField
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object ClientesNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 100
    end
    object ClientesCPFCNPJ: TStringField
      FieldName = 'CPFCNPJ'
      Origin = 'CPFCNPJ'
      Size = 14
    end
    object ClientesFONE: TStringField
      FieldName = 'FONE'
      Origin = 'FONE'
      Size = 13
    end
    object ClientesENDERECO: TStringField
      FieldName = 'ENDERECO'
      Origin = 'ENDERECO'
      Size = 100
    end
    object ClientesBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BAIRRO'
      Size = 40
    end
    object ClientesCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      Size = 10
    end
    object ClientesCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'CIDADE'
      Size = 100
    end
    object ClientesESTADO: TStringField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
      FixedChar = True
      Size = 2
    end
  end
end
