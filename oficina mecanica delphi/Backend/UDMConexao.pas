unit UDMConexao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.UI, Data.DB,
  FireDAC.Comp.Client, System.IOUtils;

type
  TDMConexao = class(TDataModule)
    FDConnection: TFDConnection;
    FDPhysMySQLDriverLink: TFDPhysMySQLDriverLink;
    FDGUIxWaitCursor: TFDGUIxWaitCursor;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    procedure ConfigurarBancoDados;
    procedure ExecutarSchema;
  public
    { Public declarations }
  end;

var
  DMConexao: TDMConexao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMConexao.ConfigurarBancoDados;
begin
  FDConnection.Params.Clear;
  FDConnection.Params.Add('DriverID=MySQL');
  FDConnection.Params.Add('Database=oficina_mecanica');
  FDConnection.Params.Add('User_Name=root'); // Ajuste conforme seu ambiente
  FDConnection.Params.Add('Password=root');  // Ajuste conforme seu ambiente
  FDConnection.Params.Add('Server=localhost');
  FDConnection.Params.Add('Port=3306');
  
  try
    FDConnection.Connected := True;
    // Em produção com MySQL, o ExecutarSchema inicial poderia ser chamado manualmente
  except
    on E: Exception do
      raise Exception.Create('Erro ao conectar com o banco de dados MySQL: ' + E.Message);
  end;
end;

procedure TDMConexao.ExecutarSchema;
var
  LSchemaPath: string;
  LScriptRows: TStringList;
begin
  LSchemaPath := TPath.Combine(ExtractFilePath(ParamStr(0)), '..\..\Database\schema.sql');
  LSchemaPath := TPath.GetFullPath(LSchemaPath);
  
  if TFile.Exists(LSchemaPath) then
  begin
    LScriptRows := TStringList.Create;
    try
      LScriptRows.LoadFromFile(LSchemaPath);
      FDConnection.ExecSQL(LScriptRows.Text);
    finally
      LScriptRows.Free;
    end;
  end;
end;

procedure TDMConexao.DataModuleCreate(Sender: TObject);
begin
  ConfigurarBancoDados;
end;

end.
