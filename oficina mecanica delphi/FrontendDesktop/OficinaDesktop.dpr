program OficinaDesktop;

uses
  Vcl.Forms,
  UPrincipalVCL in 'UPrincipalVCL.pas' {frmPrincipalVCL},
  UDMDesktop in 'UDMDesktop.pas' {DMDesktop: TDataModule},
  UOrdemServicoVCL in 'UOrdemServicoVCL.pas' {frmOrdemServicoVCL};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMDesktop, DMDesktop);
  Application.CreateForm(TfrmPrincipalVCL, frmPrincipalVCL);
  Application.Run;
end.
