unit UPrincipalForm;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.StdCtrls, FMX.Controls.Presentation, FMX.Objects, REST.Types,
  REST.Client, Data.Bind.Components, Data.Bind.ObjectScope, System.JSON,
  FMX.MediaLibrary, FMX.Platform, System.NetEncoding, FMX.ScrollBox, FMX.Memo;

type
  TfrmTablet = class(TForm)
    Header: TToolBar;
    lblTitulo: TLabel;
    btnTirarFotoPlaca: TButton;
    imgPlaca: TImage;
    RESTClientAPI: TRESTClient;
    RESTRequestAPI: TRESTRequest;
    RESTResponseAPI: TRESTResponse;
    MemoLogOcr: TMemo;
    lblInstrucoes: TLabel;
    procedure btnTirarFotoPlacaClick(Sender: TObject);
  private
    { Private declarations }
    procedure TirarFotoCallback(Image: TBitmap);
    procedure EnviarFotoParaAPI(ABitmap: TBitmap);
  public
    { Public declarations }
  end;

var
  frmTablet: TfrmTablet;

implementation

{$R *.fmx}

procedure TfrmTablet.btnTirarFotoPlacaClick(Sender: TObject);
var
  ServiceTask: IFMXCameraService;
begin
  if TPlatformServices.Current.SupportsPlatformService(IFMXCameraService, ServiceTask) then
  begin
    ServiceTask.TakePhoto(btnTirarFotoPlaca,
      procedure(Image: TBitmap)
      begin
        TirarFotoCallback(Image);
      end
    );
  end
  else
  begin
    // Fallback: carregar imagem de exemplo para testar em Windows/Desktop
    MemoLogOcr.Lines.Add('Câmera não suportada no SO atual. Simulando envio...');
    EnviarFotoParaAPI(nil); // Envia base64 vazio apenas para testar API
  end;
end;

procedure TfrmTablet.TirarFotoCallback(Image: TBitmap);
begin
  imgPlaca.Bitmap.Assign(Image);
  EnviarFotoParaAPI(Image);
end;

procedure TfrmTablet.EnviarFotoParaAPI(ABitmap: TBitmap);
var
  LMemoryStream: TMemoryStream;
  LBase64String: string;
  LBodyJSON: TJSONObject;
begin
  LBase64String := '';
  
  if Assigned(ABitmap) then
  begin
    LMemoryStream := TMemoryStream.Create;
    try
      ABitmap.SaveToStream(LMemoryStream);
      LMemoryStream.Position := 0;
      LBase64String := TNetEncoding.Base64.EncodeBytesToString(LMemoryStream.Memory, LMemoryStream.Size);
    finally
      LMemoryStream.Free;
    end;
  end
  else
  begin
    LBase64String := 'JVBERi0xLjMgTW9jayBkZSBpbWFnZW0gZW0gYmFzZTY0...';
  end;

  MemoLogOcr.Lines.Add('Enviando foto da placa para servidor OCR...');

  try
    LBodyJSON := TJSONObject.Create;
    LBodyJSON.AddPair('id_cliente', TJSONNumber.Create(1)); // Exemplo estático
    LBodyJSON.AddPair('foto_base64', LBase64String);

    RESTClientAPI.BaseURL := 'http://localhost:9000'; // Ajuste o IP da sua rede
    RESTRequestAPI.Resource := 'veiculos/ocr';
    RESTRequestAPI.Method := rmPOST;
    RESTRequestAPI.ClearBody;
    RESTRequestAPI.AddBody(LBodyJSON);
    
    RESTRequestAPI.Execute;

    MemoLogOcr.Lines.Add('Resposta API: ' + RESTResponseAPI.StatusCode.ToString);
    MemoLogOcr.Lines.Add(RESTResponseAPI.Content);
  except
    on E: Exception do
    begin
      MemoLogOcr.Lines.Add('Erro de comunicação: ' + E.Message);
    end;
  end;
end;

end.
