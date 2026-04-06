object DMCadastros: TDMCadastros
  OldCreateOrder = False
  Height = 400
  Width = 600
  object qryCliente: TFDQuery
    Connection = DMConexao.FDConnection
    Left = 64
    Top = 40
  end
  object qryVeiculo: TFDQuery
    Connection = DMConexao.FDConnection
    Left = 144
    Top = 40
  end
  object qryProduto: TFDQuery
    Connection = DMConexao.FDConnection
    Left = 224
    Top = 40
  end
  object qryServico: TFDQuery
    Connection = DMConexao.FDConnection
    Left = 304
    Top = 40
  end
  object qryMecanico: TFDQuery
    Connection = DMConexao.FDConnection
    Left = 384
    Top = 40
  end
  object RESTClientPlaca: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    Params = <>
    Left = 88
    Top = 152
  end
  object RESTRequestPlaca: TRESTRequest
    AssignedValues = [rvConnectTimeout, rvReadTimeout]
    Client = RESTClientPlaca
    Params = <>
    Response = RESTResponsePlaca
    SynchronizedEvents = False
    Left = 88
    Top = 208
  end
  object RESTResponsePlaca: TRESTResponse
    Left = 88
    Top = 264
  end
end
