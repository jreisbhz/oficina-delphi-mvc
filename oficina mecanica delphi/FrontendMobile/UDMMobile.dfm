object DMMobile: TDMMobile
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 300
  Width = 400
  object FDConnectionMobile: TFDConnection
    LoginPrompt = False
    Left = 160
    Top = 112
  end
  object FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink
    Left = 160
    Top = 168
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'FMX'
    Left = 160
    Top = 56
  end
end
