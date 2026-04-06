object Rel_Cidades: TRel_Cidades
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Listagem de cidades'
  ClientHeight = 135
  ClientWidth = 304
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  Visible = True
  TextHeight = 15
  object Panel1: TPanel
    Left = -8
    Top = 0
    Width = 313
    Height = 137
    TabOrder = 0
    object rgOrdenacao: TRadioGroup
      Left = 22
      Top = 17
      Width = 273
      Height = 57
      Caption = 'Ordenar por:'
      Columns = 3
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        'C'#243'digo'
        'Nome'
        'Estado')
      ParentFont = False
      TabOrder = 0
    end
    object btnGerar: TBitBtn
      Left = 66
      Top = 93
      Width = 75
      Height = 25
      Caption = 'Gerar'
      TabOrder = 1
      OnClick = btnGerarClick
    end
    object btnSair: TBitBtn
      Left = 170
      Top = 93
      Width = 75
      Height = 25
      Caption = 'Sair'
      TabOrder = 2
      OnClick = btnSairClick
    end
  end
  object Relatorio: TRLReport
    Left = 26
    Top = 168
    Width = 794
    Height = 1123
    DataSource = sCidades
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object RLBand1: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 25
      BandType = btColumnHeader
      Borders.Sides = sdCustom
      Borders.DrawLeft = True
      Borders.DrawTop = True
      Borders.DrawRight = True
      Borders.DrawBottom = True
      object RLLabel1: TRLLabel
        Left = 277
        Top = 1
        Width = 164
        Height = 19
        Align = faCenterTop
        Alignment = taCenter
        Caption = 'Listagem de Cidades'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLSystemInfo1: TRLSystemInfo
        Left = 639
        Top = 1
        Width = 78
        Height = 16
        Alignment = taRightJustify
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Text = 'Data: '
      end
    end
    object RLBand2: TRLBand
      Left = 38
      Top = 63
      Width = 718
      Height = 18
      BandType = btColumnHeader
      object RLLabel2: TRLLabel
        Left = 0
        Top = 1
        Width = 62
        Height = 16
        Caption = 'C'#243'digo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel3: TRLLabel
        Left = 75
        Top = 1
        Width = 310
        Height = 16
        Caption = 'Nome'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel4: TRLLabel
        Left = 394
        Top = 1
        Width = 54
        Height = 16
        Alignment = taCenter
        Caption = 'Estado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel5: TRLLabel
        Left = 474
        Top = 1
        Width = 73
        Height = 16
        Alignment = taCenter
        Caption = 'CEP Inicial'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLLabel6: TRLLabel
        Left = 572
        Top = 1
        Width = 66
        Height = 16
        Alignment = taCenter
        Caption = 'CEP Final'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object RLBand3: TRLBand
      Left = 38
      Top = 81
      Width = 718
      Height = 18
      object RLDBText1: TRLDBText
        Left = 0
        Top = 1
        Width = 62
        Height = 16
        AutoSize = False
        DataField = 'CODIGO'
        DataSource = sCidades
        Text = ''
      end
      object RLDBText2: TRLDBText
        Left = 75
        Top = 1
        Width = 310
        Height = 16
        AutoSize = False
        DataField = 'NOME'
        DataSource = sCidades
        Text = ''
      end
      object RLDBText3: TRLDBText
        Left = 394
        Top = 1
        Width = 54
        Height = 16
        Alignment = taCenter
        AutoSize = False
        DataField = 'ESTADO'
        DataSource = sCidades
        Text = ''
      end
      object RLDBText4: TRLDBText
        Left = 474
        Top = 1
        Width = 74
        Height = 16
        Alignment = taCenter
        AutoSize = False
        DataField = 'CEPINICIAL'
        DataSource = sCidades
        Text = ''
      end
      object RLDBText5: TRLDBText
        Left = 572
        Top = 1
        Width = 66
        Height = 16
        Alignment = taCenter
        AutoSize = False
        DataField = 'CEPFINAL'
        DataSource = sCidades
        Text = ''
      end
    end
    object RLBand4: TRLBand
      Left = 38
      Top = 99
      Width = 718
      Height = 18
      BandType = btSummary
      Borders.Sides = sdCustom
      Borders.DrawLeft = False
      Borders.DrawTop = True
      Borders.DrawRight = False
      Borders.DrawBottom = False
      object RLDBResult1: TRLDBResult
        Left = 0
        Top = 1
        Width = 154
        Height = 16
        Info = riCount
        Text = 'Qtde de registros: '
      end
    end
  end
  object sCidades: TDataSource
    DataSet = Cidades
    Left = 352
    Top = 72
  end
  object Cidades: TFDQuery
    Connection = Dados.SQLConexao
    SQL.Strings = (
      'SELECT CODIGO, NOME, ESTADO, CEPINICIAL, CEPFINAL'
      'FROM CIDADES')
    Left = 432
    Top = 32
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
