object Frm_ConsultaCidade: TFrm_ConsultaCidade
  Left = 0
  Top = 0
  Caption = 'Consulta de Cidade'
  ClientHeight = 268
  ClientWidth = 497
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
    Width = 497
    Height = 268
    Align = alClient
    DataSource = sCidades
    Font.Charset = DEFAULT_CHARSET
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
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = []
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOME'
        Title.Caption = 'Nome'
        Width = 186
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ESTADO'
        Title.Caption = 'Estado'
        Width = 53
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CEPINICIAL'
        Title.Caption = 'CEP Inicial'
        Width = 66
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CEPFINAL'
        Title.Caption = 'CEP Final'
        Width = 79
        Visible = True
      end>
  end
  object sCidades: TDataSource
    DataSet = Cidades
    Left = 336
    Top = 144
  end
  object Cidades2: TADOQuery
    Connection = Dados.SQLConexao
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from cidades')
    Left = 272
    Top = 144
    object Cidades2CODIGO: TIntegerField
      FieldName = 'CODIGO'
    end
    object Cidades2NOME: TStringField
      FieldName = 'NOME'
      Size = 100
    end
    object Cidades2ESTADO: TStringField
      FieldName = 'ESTADO'
      FixedChar = True
      Size = 2
    end
    object Cidades2CEPINICIAL: TStringField
      FieldName = 'CEPINICIAL'
      Size = 10
    end
    object Cidades2CEPFINAL: TStringField
      FieldName = 'CEPFINAL'
      Size = 10
    end
  end
  object Cidades: TFDQuery
    Connection = Dados.SQLConexao
    SQL.Strings = (
      'select * from cidades')
    Left = 104
    Top = 136
    object CidadesCODIGO: TFDAutoIncField
      FieldName = 'CODIGO'
      Origin = 'CODIGO'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object CidadesNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 100
    end
    object CidadesESTADO: TStringField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
      FixedChar = True
      Size = 2
    end
    object CidadesCEPINICIAL: TStringField
      FieldName = 'CEPINICIAL'
      Origin = 'CEPINICIAL'
      Size = 10
    end
    object CidadesCEPFINAL: TStringField
      FieldName = 'CEPFINAL'
      Origin = 'CEPFINAL'
      Size = 10
    end
  end
end
