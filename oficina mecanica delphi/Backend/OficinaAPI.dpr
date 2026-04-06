program OficinaAPI;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  Horse,
  Horse.Jhonson,
  System.JSON,
  UDMConexao in 'UDMConexao.pas' {DMConexao: TDataModule},
  UDMCadastros in 'UDMCadastros.pas' {DMCadastros: TDataModule};

var
  App: THorse;

begin
  // Instancia DataModules da aplicação para a thread principal (Simples Exemplo)
  // Em produção de alta demanda, ideal instanciar por requisição
  DMConexao := TDMConexao.Create(nil);
  DMCadastros := TDMCadastros.Create(nil);

  // Ativa o middleware para trabalhar com JSON corretamente
  THorse.Use(Jhonson());

  // ROTA MOCK PARA RECEBER FOTO DA PLACA E CADASTRAR O CARRO
  THorse.Post('/veiculos/ocr',
    procedure(Req: THorseRequest; Res: THorseResponse)
    var
      LBody: TJSONObject;
      LFotoBase64: string;
      LIdCliente: Integer;
      LResultadoOCR: TJSONObject;
      LPlaca, LMarca, LModelo, LChassi: string;
      LAno: Integer;
      LIdNovoVeiculo: Integer;
    begin
      try
        // Espera no body: {"id_cliente": 1, "foto_base64": "JVBERi0xLj..."}
        LBody := Req.Body<TJSONObject>;
        LIdCliente := LBody.GetValue<Integer>('id_cliente');
        LFotoBase64 := LBody.GetValue<string>('foto_base64');

        // Chama a API Mockada de extração de placa do DataModule
        LResultadoOCR := DMCadastros.ProcessarPlacaViaOCR(LFotoBase64);

        if LResultadoOCR.GetValue<string>('status') = 'success' then
        begin
          LPlaca := LResultadoOCR.GetValue<string>('placa');
          LMarca := LResultadoOCR.GetValue<string>('marca');
          LModelo := LResultadoOCR.GetValue<string>('modelo');
          LAno := LResultadoOCR.GetValue<Integer>('anoFabricacao');
          LChassi := LResultadoOCR.GetValue<string>('chassi');

          // Insere no banco
          LIdNovoVeiculo := DMCadastros.InserirVeiculo(LIdCliente, LPlaca, LMarca, LModelo, LAno, LChassi);

          // Prepara resposta
          LResultadoOCR.AddPair('mensagem', 'Veículo cadastrado automaticamente via placa!');
          LResultadoOCR.AddPair('id_veiculo', TJSONNumber.Create(LIdNovoVeiculo));
          
          Res.Send<TJSONObject>(LResultadoOCR).Status(201); // Created
        end
        else
        begin
          Res.Send('Falha ao tentar reconhecer a placa na imagem.').Status(400); // Bad Request
        end;
      except
        on E: Exception do
          Res.Send('Erro Interno da API: ' + E.Message).Status(500);
      end;
    end);

  // ROTA PARA LISTAR TODOS OS CLIENTES
  THorse.Get('/clientes',
    procedure(Req: THorseRequest; Res: THorseResponse)
    var
      LClientes: TJSONArray;
    begin
      LClientes := DMCadastros.ListarClientes;
      Res.Send<TJSONArray>(LClientes).Status(200);
    end);

  // ROTA PARA CADASTRAR CLIENTE
  THorse.Post('/clientes',
    procedure(Req: THorseRequest; Res: THorseResponse)
    var
      LBody: TJSONObject;
      LNome, LCPF, LTel: string;
      LNovoID: Integer;
      LResp: TJSONObject;
    begin
      LBody := Req.Body<TJSONObject>;
      LNome := LBody.GetValue<string>('nome');
      LCPF := LBody.GetValue<string>('cpf_cnpj');
      LTel := LBody.GetValue<string>('telefone');
      
      LNovoID := DMCadastros.InserirCliente(LNome, LCPF, LTel);
      
      LResp := TJSONObject.Create;
      LResp.AddPair('mensagem', 'Cliente cadastrado com sucesso');
      LResp.AddPair('id_cliente', TJSONNumber.Create(LNovoID));
      
      Res.Send<TJSONObject>(LResp).Status(201);
    end);

  Writeln('Servidor Oficina API rodando na porta 9000');
  Writeln('Rotas disponíveis:');
  Writeln(' -> GET  /clientes');
  Writeln(' -> POST /clientes');
  Writeln(' -> POST /veiculos/ocr (Envio da foto para cadastro automático)');
  
  THorse.Listen(9000);
end.
