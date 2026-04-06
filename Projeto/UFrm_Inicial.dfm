object Frm_Inicial: TFrm_Inicial
  Left = 0
  Top = 0
  Caption = 'Sistema'
  ClientHeight = 259
  ClientWidth = 463
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  WindowState = wsMaximized
  TextHeight = 15
  object ActionMainMenuBar1: TActionMainMenuBar
    Left = 0
    Top = 0
    Width = 463
    Height = 25
    UseSystemFont = False
    ActionManager = ActionManager1
    Caption = 'ActionMainMenuBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 10461087
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Spacing = 0
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Items = <
              item
                Action = acCidade
                Caption = '&Cidades'
                ShowShortCut = False
              end
              item
                Action = acCliente
                Caption = 'C&lientes'
                ShowShortCut = False
              end>
            Caption = '&Cadastro'
            ShowShortCut = False
          end
          item
            ContextItems = <
              item
                Action = acRelatorioCidades
              end>
            Items = <
              item
                Action = acRelatorioCidades
                ShowShortCut = False
              end
              item
                Action = acRelatorioClienteCidade
              end>
            Caption = '&Relat'#243'rios'
            ShowShortCut = False
          end>
        ActionBar = ActionMainMenuBar1
      end>
    Left = 104
    Top = 72
    StyleName = 'XP Style'
    object acCliente: TAction
      Caption = 'Clientes'
      OnExecute = acClienteExecute
    end
    object acCidade: TAction
      Caption = 'Cidades'
      OnExecute = acCidadeExecute
    end
    object acRelatorioCidades: TAction
      Caption = 'Listagem de Cidades'
      OnExecute = acRelatorioCidadesExecute
    end
    object acRelatorioClienteCidade: TAction
      Caption = 'Cliente por Cidade'
      OnExecute = acRelatorioClienteCidadeExecute
    end
  end
end
