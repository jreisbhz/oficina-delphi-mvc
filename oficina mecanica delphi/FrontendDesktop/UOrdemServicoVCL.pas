unit UOrdemServicoVCL;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, UDMDesktop, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmOrdemServicoVCL = class(TForm)
    PanelTop: TPanel;
    lblOS: TLabel;
    PageControlOS: TPageControl;
    TabDados: TTabSheet;
    TabItens: TTabSheet;
    PanelBottom: TPanel;
    btnSalvarOS: TButton;
    btnCancelar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    memoProblema: TMemo;
    cbCliente: TDBLookupComboBox;
    cbVeiculo: TDBLookupComboBox;
    dsLookupClientes: TDataSource;
    dsLookupVeiculos: TDataSource;
    Label3: TLabel;
    Label4: TLabel;
    cbStatus: TComboBox;
    PanelItensActions: TPanel;
    btnAdicionarPeca: TButton;
    btnAdicionarServico: TButton;
    GridItens: TDBGrid;
    qryItensTemp: TFDMemTable;
    dsItensTemp: TDataSource;
    lblTotal: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnSalvarOSClick(Sender: TObject);
    procedure btnAdicionarPecaClick(Sender: TObject);
  private
    { Private declarations }
    procedure CalcularTotal;
  public
    { Public declarations }
    FIdOS: Integer; // Se 0, Nova OS
  end;

var
  frmOrdemServicoVCL: TfrmOrdemServicoVCL;

implementation

{$R *.dfm}

procedure TfrmOrdemServicoVCL.btnAdicionarPecaClick(Sender: TObject);
begin
  // Adiciona item dummy para visualizaçao no DBGrid simulando peca
  qryItensTemp.Append;
  qryItensTemp.FieldByName('Tipo').AsString := 'Produto';
  qryItensTemp.FieldByName('Descricao').AsString := 'Óleo de Motor 5W40';
  qryItensTemp.FieldByName('Quantidade').AsFloat := 4.0;
  qryItensTemp.FieldByName('ValorUnitario').AsFloat := 45.00;
  qryItensTemp.FieldByName('ValorTotal').AsFloat := 180.00;
  qryItensTemp.Post;
  CalcularTotal;
end;

procedure TfrmOrdemServicoVCL.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmOrdemServicoVCL.btnSalvarOSClick(Sender: TObject);
var
  LIdCliente, LIdVeiculo: Integer;
begin
  if cbCliente.KeyValue = null then Exit;
  if cbVeiculo.KeyValue = null then Exit;

  LIdCliente := cbCliente.KeyValue;
  LIdVeiculo := cbVeiculo.KeyValue;

  DMDesktop.FDConnection.ExecSQL(
    'INSERT INTO OrdemServico (IdCliente, IdVeiculo, Status, ProblemaRelatado, ValorTotal) ' +
    'VALUES (:IdCli, :IdVei, :Status, :Problema, :Total)',
    [LIdCliente, LIdVeiculo, cbStatus.Text, memoProblema.Text, 0.0]
  );
  
  ShowMessage('Ordem de Serviço salva com sucesso na Base MySQL!');
  ModalResult := mrOk;
end;

procedure TfrmOrdemServicoVCL.CalcularTotal;
var
  LTotal: Double;
  LBookMark: TBookmark;
begin
  LTotal := 0;
  if not qryItensTemp.Active then Exit;

  qryItensTemp.DisableControls;
  LBookMark := qryItensTemp.GetBookmark;
  try
    qryItensTemp.First;
    while not qryItensTemp.Eof do
    begin
      LTotal := LTotal + qryItensTemp.FieldByName('ValorTotal').AsFloat;
      qryItensTemp.Next;
    end;
    lblTotal.Caption := 'Total Previsto: R$ ' + FormatFloat(',0.00', LTotal);
  finally
    qryItensTemp.GotoBookmark(LBookMark);
    qryItensTemp.FreeBookmark(LBookMark);
    qryItensTemp.EnableControls;
  end;
end;

procedure TfrmOrdemServicoVCL.FormShow(Sender: TObject);
begin
  dsLookupClientes.DataSet := DMDesktop.qryClientes;
  dsLookupVeiculos.DataSet := DMDesktop.qryVeiculos;
  
  // Confgura a memória de tabela de itens
  if not qryItensTemp.Active then
  begin
    qryItensTemp.FieldDefs.Add('Tipo', ftString, 20);
    qryItensTemp.FieldDefs.Add('Descricao', ftString, 100);
    qryItensTemp.FieldDefs.Add('Quantidade', ftFloat);
    qryItensTemp.FieldDefs.Add('ValorUnitario', ftFloat);
    qryItensTemp.FieldDefs.Add('ValorTotal', ftFloat);
    qryItensTemp.CreateDataSet;
  end;
  
  cbStatus.ItemIndex := 0; // ABERTA
  CalcularTotal;
end;

end.
