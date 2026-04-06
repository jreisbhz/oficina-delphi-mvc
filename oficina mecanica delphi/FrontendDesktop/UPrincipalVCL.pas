unit UPrincipalVCL;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, UDMDesktop, UOrdemServicoVCL;

type
  TfrmPrincipalVCL = class(TForm)
    PanelTop: TPanel;
    lblTitle: TLabel;
    PageControlMain: TPageControl;
    TabOS: TTabSheet;
    TabClientes: TTabSheet;
    TabVeiculos: TTabSheet;
    GridOSAbertas: TDBGrid;
    GridClientes: TDBGrid;
    GridVeiculos: TDBGrid;
    PanelOSAction: TPanel;
    btnNovaOS: TButton;
    btnAtualizar: TButton;
    PanelClientesAction: TPanel;
    btnNovoCliente: TButton;
    PanelVeiculosAction: TPanel;
    btnNovoVeiculo: TButton;
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnNovaOSClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrincipalVCL: TfrmPrincipalVCL;

implementation

{$R *.dfm}

procedure TfrmPrincipalVCL.btnAtualizarClick(Sender: TObject);
begin
  if DMDesktop.qryOSAbertas.Active then DMDesktop.qryOSAbertas.Refresh else DMDesktop.qryOSAbertas.Open;
  if DMDesktop.qryClientes.Active then DMDesktop.qryClientes.Refresh else DMDesktop.qryClientes.Open;
  if DMDesktop.qryVeiculos.Active then DMDesktop.qryVeiculos.Refresh else DMDesktop.qryVeiculos.Open;
end;

procedure TfrmPrincipalVCL.btnNovaOSClick(Sender: TObject);
var
  frmEdicaoOS: TfrmOrdemServicoVCL;
begin
  frmEdicaoOS := TfrmOrdemServicoVCL.Create(Self);
  try
    frmEdicaoOS.FIdOS := 0; // Indicativo de Inserção
    if frmEdicaoOS.ShowModal = mrOk then
    begin
      btnAtualizarClick(nil); // Atualiza os grids da tela base
    end;
  finally
    frmEdicaoOS.Free;
  end;
end;

end.
