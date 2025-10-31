object frmServicos: TfrmServicos
  AlignWithMargins = True
  Left = 0
  Top = 0
  Align = alCustom
  AlphaBlend = True
  Caption = 'Sistema de Gest'#227'o - Cadastro de Servi'#231'os'
  ClientHeight = 583
  ClientWidth = 867
  Color = clBlack
  DefaultMonitor = dmDesktop
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWhite
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 867
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 0
      Top = 0
      Width = 867
      Height = 33
      Align = alTop
      Alignment = taCenter
      Caption = 'Cadastro de Servi'#231'os'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnlCenter: TPanel
    Left = 0
    Top = 33
    Width = 867
    Height = 490
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 80
    ExplicitWidth = 1000
    ExplicitHeight = 460
    object pnlFiltros: TPanel
      Left = 0
      Top = 0
      Width = 867
      Height = 30
      Align = alTop
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblFiltro: TLabel
        Left = 10
        Top = 5
        Width = 86
        Height = 13
        Caption = 'Filtrar por nome:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBackground
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object edtFiltro: TEdit
        Left = 100
        Top = 2
        Width = 200
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object btnFiltrar: TButton
        Left = 310
        Top = 0
        Width = 80
        Height = 30
        Caption = 'Filtrar'
        TabOrder = 1
        OnClick = btnFiltrarClick
      end
      object btnLimpar: TButton
        Left = 400
        Top = 0
        Width = 80
        Height = 30
        Caption = 'Limpar'
        TabOrder = 2
        OnClick = btnLimparClick
      end
    end
    object dbgServicos: TDBGrid
      Left = 0
      Top = 30
      Width = 504
      Height = 460
      Align = alClient
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWhite
      TitleFont.Height = -11
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      OnDblClick = dbgServicosDblClick
    end
    object pnlDados: TPanel
      Left = 504
      Top = 30
      Width = 363
      Height = 460
      Align = alRight
      BevelOuter = bvLowered
      Color = clBackground
      ParentBackground = False
      TabOrder = 2
      Visible = False
      object lblNome: TLabel
        Left = 6
        Top = 1
        Width = 89
        Height = 13
        Caption = 'Nome do Servi'#231'o:'
      end
      object lblDescricao: TLabel
        Left = 6
        Top = 51
        Width = 52
        Height = 13
        Caption = 'Descri'#231#227'o:'
      end
      object lblPrecoBase: TLabel
        Left = 6
        Top = 161
        Width = 57
        Height = 13
        Caption = 'Pre'#231'o Base:'
      end
      object lblDuracao: TLabel
        Left = 176
        Top = 161
        Width = 74
        Height = 13
        Caption = 'Dura'#231#227'o (min):'
      end
      object lblCategoria: TLabel
        Left = 6
        Top = 211
        Width = 53
        Height = 13
        Caption = 'Categoria:'
      end
      object edtNome: TEdit
        Left = 6
        Top = 21
        Width = 350
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object memoDescricao: TMemo
        Left = 6
        Top = 71
        Width = 350
        Height = 80
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ScrollBars = ssVertical
        TabOrder = 1
      end
      object edtPrecoBase: TEdit
        Left = 6
        Top = 181
        Width = 150
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object edtDuracao: TEdit
        Left = 176
        Top = 181
        Width = 100
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object edtCategoria: TEdit
        Left = 6
        Top = 231
        Width = 200
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object pnlBotoesDados: TPanel
        Left = 1
        Top = 433
        Width = 361
        Height = 26
        Align = alBottom
        BevelOuter = bvNone
        Color = 15790320
        ParentBackground = False
        TabOrder = 5
        ExplicitTop = 367
        object btnSalvar: TButton
          Left = 0
          Top = 1
          Width = 80
          Height = 25
          Caption = 'Salvar'
          TabOrder = 0
          OnClick = btnSalvarClick
        end
        object btnCancelar: TButton
          Left = 90
          Top = 1
          Width = 80
          Height = 25
          Caption = 'Cancelar'
          TabOrder = 1
          OnClick = btnCancelarClick
        end
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 523
    Width = 867
    Height = 60
    Align = alBottom
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 2
    ExplicitTop = 540
    ExplicitWidth = 1000
    object pnlBotoes: TPanel
      Left = 0
      Top = 0
      Width = 867
      Height = 60
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      ExplicitWidth = 1000
      object btnNovo: TButton
        Left = 10
        Top = 15
        Width = 80
        Height = 30
        Caption = 'Novo'
        TabOrder = 0
        OnClick = btnNovoClick
      end
      object btnEditar: TButton
        Left = 100
        Top = 15
        Width = 80
        Height = 30
        Caption = 'Editar'
        TabOrder = 1
        OnClick = btnEditarClick
      end
      object btnExcluir: TButton
        Left = 190
        Top = 15
        Width = 80
        Height = 30
        Caption = 'Excluir'
        TabOrder = 2
        OnClick = btnExcluirClick
      end
      object btnSair: TButton
        Left = 910
        Top = 15
        Width = 80
        Height = 30
        Caption = 'Sair'
        TabOrder = 3
        OnClick = btnSairClick
      end
    end
  end
end
