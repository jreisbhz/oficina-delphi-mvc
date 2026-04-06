object DMDesktop: TDMDesktop
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 400
  Width = 600
  object FDConnection: TFDConnection
    LoginPrompt = False
    Left = 72
    Top = 56
  end
  object FDPhysMySQLDriverLink: TFDPhysMySQLDriverLink
    Left = 72
    Top = 120
  end
  object FDGUIxWaitCursor: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 72
    Top = 184
  end
  object qryClientes: TFDQuery
    Connection = FDConnection
    Left = 208
    Top = 56
  end
  object qryVeiculos: TFDQuery
    Connection = FDConnection
    Left = 208
    Top = 120
  end
  object qryOSAbertas: TFDQuery
    Connection = FDConnection
    Left = 208
    Top = 184
  end
  object dsClientes: TDataSource
    DataSet = qryClientes
    Left = 304
    Top = 56
  end
  object dsVeiculos: TDataSource
    DataSet = qryVeiculos
    Left = 304
    Top = 120
  end
  object dsOSAbertas: TDataSource
    DataSet = qryOSAbertas
    Left = 304
    Top = 184
  end
end
