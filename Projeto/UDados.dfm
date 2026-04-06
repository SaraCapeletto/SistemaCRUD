object Dados: TDados
  OnCreate = DataModuleCreate
  Height = 197
  Width = 280
  object dsProvider: TDataSetProvider
    DataSet = Query
    Left = 40
    Top = 104
  end
  object FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink
    Left = 160
    Top = 96
  end
  object SQLConexao: TFDConnection
    Params.Strings = (
      'DriverID=MSSQL'
      'Server=localhost\SQLTESTE'
      'Database=TESTE_TEC'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=No'
      'Password=masterkey'
      'User_Name=sa')
    LoginPrompt = False
    Left = 32
    Top = 24
  end
  object Query: TFDQuery
    Connection = SQLConexao
    Left = 112
    Top = 24
  end
end
