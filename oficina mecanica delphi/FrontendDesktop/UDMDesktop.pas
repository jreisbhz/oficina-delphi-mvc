unit UDMDesktop;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.UI, Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMDesktop = class(TDataModule)
    FDConnection: TFDConnection;
    FDPhysMySQLDriverLink: TFDPhysMySQLDriverLink;
    FDGUIxWaitCursor: TFDGUIxWaitCursor;
    
    // Queries principais para as telas VCL
    qryClientes: TFDQuery;
    qryVeiculos: TFDQuery;
    qryOSAbertas: TFDQuery;
    
    // DataSources para os DBGrids
    dsClientes: TDataSource;
    dsVeiculos: TDataSource;
    dsOSAbertas: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure AbrirTabelasBase;
  end;

var
  DMDesktop: TDMDesktop;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMDesktop.DataModuleCreate(Sender: TObject);
begin
  FDConnection.Params.Clear;
  FDConnection.Params.Add('DriverID=MySQL');
  FDConnection.Params.Add('Database=oficina_mecanica');
  FDConnection.Params.Add('User_Name=root');
  FDConnection.Params.Add('Password=root');
  FDConnection.Params.Add('Server=localhost');
  FDConnection.Params.Add('Port=3306');
  
  try
    FDConnection.Connected := True;
    AbrirTabelasBase;
  except
    on E: Exception do
      // Em caso de falha silenciosa para nao quebrar a UI
  end;
end;

procedure TDMDesktop.AbrirTabelasBase;
begin
  // Query de Clientes
  qryClientes.SQL.Text := 'SELECT * FROM Cliente ORDER BY Nome';
  qryClientes.Open;

  // Query de Veículos
  qryVeiculos.SQL.Text := 'SELECT v.Id, v.Placa, v.Marca, v.Modelo, v.AnoFabricacao, c.Nome as ClienteNome ' +
                          'FROM Veiculo v ' +
                          'LEFT JOIN Cliente c ON v.IdCliente = c.Id ' +
                          'ORDER BY v.Placa';
  qryVeiculos.Open;

  // Query de O.S. Abertas
  qryOSAbertas.SQL.Text := 'SELECT os.Id, os.DataEntrada, c.Nome AS Cliente, v.Placa, os.Status, os.ProblemaRelatado ' +
                           'FROM OrdemServico os ' +
                           'JOIN Cliente c ON os.IdCliente = c.Id ' +
                           'JOIN Veiculo v ON os.IdVeiculo = v.Id ' +
                           'WHERE os.Status IN (''ABERTA'', ''ORCAMENTO'', ''EM_EXECUCAO'') ' +
                           'ORDER BY os.DataEntrada ASC';
  qryOSAbertas.Open;
end;

end.
