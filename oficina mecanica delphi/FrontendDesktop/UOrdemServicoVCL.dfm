object frmOrdemServicoVCL: TfrmOrdemServicoVCL
  Left = 0
  Top = 0
  Caption = 'Gestão de Ordem de Serviço'
  ClientHeight = 500
  ClientWidth = 700
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object PanelTop: TPanel
    Align = alTop
    BevelOuter = bvNone
    Color = 61166
    ParentBackground = False
    TabOrder = 0
    Height = 55
    Width = 700
    object lblOS: TLabel
      Left = 15
      Top = 15
      Width = 150
      Height = 25
      Caption = 'Nova Ordem de Serviço'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object PanelBottom: TPanel
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    Height = 60
    Width = 700
    object btnSalvarOS: TButton
      Left = 580
      Top = 15
      Width = 100
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Salvar OS'
      Default = True
      TabOrder = 0
      OnClick = btnSalvarOSClick
    end
    object btnCancelar: TButton
      Left = 460
      Top = 15
      Width = 100
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Cancelar'
      TabOrder = 1
      OnClick = btnCancelarClick
    end
  end
  object PageControlOS: TPageControl
    Align = alClient
    ActivePage = TabDados
    TabOrder = 1
    object TabDados: TTabSheet
      Caption = 'Dados Iniciais da O.S.'
      object Label1: TLabel
        Left = 20
        Top = 20
        Width = 40
        Height = 15
        Caption = 'Cliente:'
      end
      object Label2: TLabel
        Left = 20
        Top = 70
        Width = 40
        Height = 15
        Caption = 'Veículo:'
      end
      object Label3: TLabel
        Left = 20
        Top = 120
        Width = 103
        Height = 15
        Caption = 'Problema Relatado:'
      end
      object Label4: TLabel
        Left = 350
        Top = 20
        Width = 35
        Height = 15
        Caption = 'Status:'
      end
      object cbCliente: TDBLookupComboBox
        Left = 20
        Top = 38
        Width = 300
        Height = 23
        KeyField = 'Id'
        ListField = 'Nome'
        ListSource = dsLookupClientes
        TabOrder = 0
      end
      object cbVeiculo: TDBLookupComboBox
        Left = 20
        Top = 88
        Width = 300
        Height = 23
        KeyField = 'Id'
        ListField = 'Placa'
        ListSource = dsLookupVeiculos
        TabOrder = 1
      end
      object cbStatus: TComboBox
        Left = 350
        Top = 38
        Width = 180
        Height = 23
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 2
        Text = 'ABERTA'
        Items.Strings = (
          'ABERTA'
          'ORCAMENTO'
          'APROVADA'
          'EM_EXECUCAO'
          'FINALIZADA')
      end
      object memoProblema: TMemo
        Left = 20
        Top = 140
        Width = 600
        Height = 150
        TabOrder = 3
      end
    end
    object TabItens: TTabSheet
      Caption = 'Peças e Serviços'
      ImageIndex = 1
      object PanelItensActions: TPanel
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        Height = 50
        Width = 692
        object lblTotal: TLabel
          Left = 500
          Top = 15
          Width = 150
          Height = 21
          Anchors = [akTop, akRight]
          Caption = 'Total Previsto: R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Alignment = taRightJustify
        end
        object btnAdicionarPeca: TButton
          Left = 10
          Top = 10
          Width = 140
          Height = 30
          Caption = '+ Adicionar Produto'
          TabOrder = 0
          OnClick = btnAdicionarPecaClick
        end
        object btnAdicionarServico: TButton
          Left = 160
          Top = 10
          Width = 140
          Height = 30
          Caption = '+ Adicionar Serviço'
          TabOrder = 1
        end
      end
      object GridItens: TDBGrid
        Align = alClient
        DataSource = dsItensTemp
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 1
      end
    end
  end
  object dsLookupClientes: TDataSource
    Left = 400
    Top = 150
  end
  object dsLookupVeiculos: TDataSource
    Left = 400
    Top = 200
  end
  object dsItensTemp: TDataSource
    DataSet = qryItensTemp
    Left = 200
    Top = 250
  end
  object qryItensTemp: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    Left = 270
    Top = 250
  end
end
