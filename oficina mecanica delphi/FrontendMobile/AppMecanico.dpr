program AppMecanico;

uses
  System.StartUpCopy,
  FMX.Forms,
  UPrincipalForm in 'UPrincipalForm.pas' {frmTablet},
  UDMMobile in 'UDMMobile.pas' {DMMobile: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDMMobile, DMMobile);
  Application.CreateForm(TfrmTablet, frmTablet);
  Application.Run;
end.
