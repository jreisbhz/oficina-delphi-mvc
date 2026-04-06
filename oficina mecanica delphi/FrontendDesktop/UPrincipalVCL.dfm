object frmPrincipalVCL: TfrmPrincipalVCL
  Left = 0
  Top = 0
  Caption = 'Gestão de Oficina Mecânica - Recepção VCL'
  ClientHeight = 600
  ClientWidth = 900
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object PanelTop: TPanel
    Align = alTop
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = '  Painel de Controle da Oficina'
    Color = 10040115
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -21
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    Height = 65
    Width = 900
    object btnAtualizar: TButton
      Left = 780
      Top = 15
      Width = 100
      Height = 35
      Anchors = [akTop, akRight]
      Caption = 'Atualizar Dados'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = btnAtualizarClick
    end
  end
  object PageControlMain: TPageControl
    Align = alClient
    ActivePage = TabOS
    TabOrder = 1
    object TabOS: TTabSheet
      Caption = 'Ordens de Serviço Abertas'
      object PanelOSAction: TPanel
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        Height = 50
        Width = 892
        object btnNovaOS: TButton
          Left = 10
          Top = 10
          Width = 150
          Height = 30
          Caption = '+ Nova Ordem de Serviço'
          TabOrder = 0
          OnClick = btnNovaOSClick
        end
      end
      object GridOSAbertas: TDBGrid
        Align = alClient
        DataSource = DMDesktop.dsOSAbertas
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
    object TabClientes: TTabSheet
      Caption = 'Cadastro de Clientes'
      ImageIndex = 1
      object PanelClientesAction: TPanel
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        Height = 50
        Width = 892
        object btnNovoCliente: TButton
          Left = 10
          Top = 10
          Width = 120
          Height = 30
          Caption = '+ Novo Cliente'
          TabOrder = 0
        end
      end
      object GridClientes: TDBGrid
        Align = alClient
        DataSource = DMDesktop.dsClientes
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
    object TabVeiculos: TTabSheet
      Caption = 'Cadastro de Veículos'
      ImageIndex = 2
      object PanelVeiculosAction: TPanel
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        Height = 50
        Width = 892
        object btnNovoVeiculo: TButton
          Left = 10
          Top = 10
          Width = 120
          Height = 30
          Caption = '+ Novo Veículo'
          TabOrder = 0
        end
      end
      object GridVeiculos: TDBGrid
        Align = alClient
        DataSource = DMDesktop.dsVeiculos
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
  end
end
