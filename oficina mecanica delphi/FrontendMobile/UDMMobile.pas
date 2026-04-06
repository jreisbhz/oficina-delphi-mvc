unit UDMMobile;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.FMXUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Comp.UI, System.IOUtils;

type
  TDMMobile = class(TDataModule)
    FDConnectionMobile: TFDConnection;
    FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    procedure ConfigurarBancoMovel;
  public
    { Public declarations }
  end;

var
  DMMobile: TDMMobile;

implementation

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

procedure TDMMobile.ConfigurarBancoMovel;
var
  LDatabasePath: string;
begin
  // No dispositivo móvel (Android/iOS), o banco de dados fica na pasta de Documentos
  {$IFDEF ANDROID}
    LDatabasePath := TPath.Combine(TPath.GetDocumentsPath, 'oficina_mobile.db');
  {$ELSE IFDEF IOS}
    LDatabasePath := TPath.Combine(TPath.GetDocumentsPath, 'oficina_mobile.db');
  {$ELSE}
    // Fallback para testes en Windows/Desktop (onde a IDE está rodando)
    LDatabasePath := TPath.Combine(ExtractFilePath(ParamStr(0)), '..\..\Database\oficina_mobile.db');
    LDatabasePath := TPath.GetFullPath(LDatabasePath);
  {$ENDIF}

  FDConnectionMobile.Params.Clear;
  FDConnectionMobile.Params.Add('DriverID=SQLite');
  FDConnectionMobile.Params.Add('Database=' + LDatabasePath);
  
  try
    FDConnectionMobile.Connected := True;
    // Opcionalmente rodar o script schema se o DB estiver vazio.
  except
    on E: Exception do
      // Tratar exceção
  end;
end;

procedure TDMMobile.DataModuleCreate(Sender: TObject);
begin
  ConfigurarBancoMovel;
end;

end.
