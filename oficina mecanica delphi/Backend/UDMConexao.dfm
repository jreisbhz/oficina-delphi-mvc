object DMConexao: TDMConexao
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 250
  Width = 350
  object FDConnection: TFDConnection
    LoginPrompt = False
    Left = 144
    Top = 88
  end
  object FDPhysMySQLDriverLink: TFDPhysMySQLDriverLink
    Left = 144
    Top = 152
  end
  object FDGUIxWaitCursor: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 144
    Top = 24
  end
end
