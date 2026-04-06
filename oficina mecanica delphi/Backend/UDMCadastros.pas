unit UDMCadastros;

interface

uses
  System.SysUtils, System.Classes, UDMConexao, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.JSON, REST.Types, REST.Client;

type
  TDMCadastros = class(TDataModule)
    qryCliente: TFDQuery;
    qryVeiculo: TFDQuery;
    qryProduto: TFDQuery;
    qryServico: TFDQuery;
    qryMecanico: TFDQuery;
    RESTClientPlaca: TRESTClient;
    RESTRequestPlaca: TRESTRequest;
    RESTResponsePlaca: TRESTResponse;
  private
    { Private declarations }
  public
    // Clientes
    function InserirCliente(ANome, A_CPF_CNPJ, ATelefone: string): Integer;
    function ListarClientes: TJSONArray;
    
    // Veiculos
    function InserirVeiculo(AIdCliente: Integer; APlaca, AMarca, AModelo: string; AAno: Integer; AChassi: string = ''): Integer;
    function ListarVeiculosPorCliente(AIdCliente: Integer): TJSONArray;
    
    // API Leitura de Placa (ALPR / OCR mockado para exemplo)
    function ProcessarPlacaViaOCR(AFotoBase64: string): TJSONObject;
  end;

var
  DMCadastros: TDMCadastros;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDMCadastros }

function TDMCadastros.InserirCliente(ANome, A_CPF_CNPJ, ATelefone: string): Integer;
begin
  qryCliente.SQL.Text := 'INSERT INTO Cliente (Nome, CPF_CNPJ, Telefone1) VALUES (:Nome, :CPF_CNPJ, :Tel)';
  qryCliente.ParamByName('Nome').AsString := ANome;
  qryCliente.ParamByName('CPF_CNPJ').AsString := A_CPF_CNPJ;
  qryCliente.ParamByName('Tel').AsString := ATelefone;
  qryCliente.ExecSQL;
  
  // Retorna ID inserido (no MySQL)
  DMConexao.FDConnection.ExecSQL('SELECT LAST_INSERT_ID()', [], [ftInteger]);
  // Simples retorno para ilustrar (precisaria ser obtido via scalar)
  Result := DMConexao.FDConnection.ExecSQLScalar('SELECT LAST_INSERT_ID()');
end;

function TDMCadastros.ListarClientes: TJSONArray;
var
  LArray: TJSONArray;
  LObj: TJSONObject;
begin
  LArray := TJSONArray.Create;
  qryCliente.SQL.Text := 'SELECT * FROM Cliente ORDER BY Nome';
  qryCliente.Open;
  try
    while not qryCliente.Eof do
    begin
      LObj := TJSONObject.Create;
      LObj.AddPair('Id', TJSONNumber.Create(qryCliente.FieldByName('Id').AsInteger));
      LObj.AddPair('Nome', qryCliente.FieldByName('Nome').AsString);
      LObj.AddPair('CPF_CNPJ', qryCliente.FieldByName('CPF_CNPJ').AsString);
      LArray.AddElement(LObj);
      qryCliente.Next;
    end;
  finally
    qryCliente.Close;
  end;
  Result := LArray;
end;

function TDMCadastros.InserirVeiculo(AIdCliente: Integer; APlaca, AMarca, AModelo: string; AAno: Integer; AChassi: string = ''): Integer;
begin
  qryVeiculo.SQL.Text := 'INSERT INTO Veiculo (IdCliente, Placa, Marca, Modelo, AnoFabricacao, Chassi) ' +
                         'VALUES (:IdCli, :Placa, :Marca, :Modelo, :Ano, :Chassi)';
  qryVeiculo.ParamByName('IdCli').AsInteger := AIdCliente;
  qryVeiculo.ParamByName('Placa').AsString := APlaca;
  qryVeiculo.ParamByName('Marca').AsString := AMarca;
  qryVeiculo.ParamByName('Modelo').AsString := AModelo;
  qryVeiculo.ParamByName('Ano').AsInteger := AAno;
  qryVeiculo.ParamByName('Chassi').AsString := AChassi;
  qryVeiculo.ExecSQL;
  
  Result := DMConexao.FDConnection.ExecSQLScalar('SELECT LAST_INSERT_ID()');
end;

function TDMCadastros.ListarVeiculosPorCliente(AIdCliente: Integer): TJSONArray;
var
  LArray: TJSONArray;
  LObj: TJSONObject;
begin
  LArray := TJSONArray.Create;
  qryVeiculo.SQL.Text := 'SELECT * FROM Veiculo WHERE IdCliente = :IdCli ORDER BY Placa';
  qryVeiculo.ParamByName('IdCli').AsInteger := AIdCliente;
  qryVeiculo.Open;
  try
    while not qryVeiculo.Eof do
    begin
      LObj := TJSONObject.Create;
      LObj.AddPair('Id', TJSONNumber.Create(qryVeiculo.FieldByName('Id').AsInteger));
      LObj.AddPair('Placa', qryVeiculo.FieldByName('Placa').AsString);
      LObj.AddPair('Marca', qryVeiculo.FieldByName('Marca').AsString);
      LObj.AddPair('Modelo', qryVeiculo.FieldByName('Modelo').AsString);
      LArray.AddElement(LObj);
      qryVeiculo.Next;
    end;
  finally
    qryVeiculo.Close;
  end;
  Result := LArray;
end;

function TDMCadastros.ProcessarPlacaViaOCR(AFotoBase64: string): TJSONObject;
var
  LRetornoJSON: TJSONObject;
begin
  {
    AQUI COMECA A INTEGRACAO COM API DE PLACA (ALPR/OCR)
    Exemplo prático de chamada a uma API (ex: Sinesp, PlacaFipe, ou Vision API)
    
    RESTClientPlaca.BaseURL := 'https://api.ocr-placas-exemplo.com/v1/recognize';
    RESTRequestPlaca.Method := rmPOST;
    RESTRequestPlaca.AddBody('{"image_base64":"' + AFotoBase64 + '"}', ctAPPLICATION_JSON);
    RESTRequestPlaca.Execute;
    
    Se fosse sucesso, você obteria os campos: Placa, Marca, Modelo, Ano.
  }
  
  // Vamos simular (mock) uma resposta de sucesso de uma API de Placa OCR
  LRetornoJSON := TJSONObject.Create;
  LRetornoJSON.AddPair('status', 'success');
  LRetornoJSON.AddPair('placa', 'XYZ-1234');
  LRetornoJSON.AddPair('marca', 'Toyota');
  LRetornoJSON.AddPair('modelo', 'Corolla XEI 2.0');
  LRetornoJSON.AddPair('anoFabricacao', TJSONNumber.Create(2021));
  LRetornoJSON.AddPair('chassi', '9BR332211AABBCC');
  LRetornoJSON.AddPair('confiancaOCR', TJSONNumber.Create(98.5));
  
  Result := LRetornoJSON;
end;

end.
