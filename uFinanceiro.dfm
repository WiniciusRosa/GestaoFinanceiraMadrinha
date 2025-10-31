object frmFinanceiro: TfrmFinanceiro
  AlignWithMargins = True
  Left = 0
  Top = 0
  Align = alCustom
  AlphaBlend = True
  Caption = 'Sistema de Gest'#227'o - M'#243'dulo Financeiro'
  ClientHeight = 599
  ClientWidth = 924
  Color = clBtnFace
  DefaultMonitor = dmDesktop
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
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
    Width = 924
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 0
      Top = 0
      Width = 924
      Height = 33
      Align = alTop
      Alignment = taCenter
      Caption = 'M'#243'dulo Financeiro'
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
    Width = 924
    Height = 506
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 80
    ExplicitWidth = 1000
    ExplicitHeight = 460
    object pnlFiltros: TPanel
      Left = 0
      Top = 0
      Width = 924
      Height = 35
      Align = alTop
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblFiltro: TLabel
        Left = 3
        Top = 7
        Width = 99
        Height = 13
        Caption = 'Filtrar por descri'#231#227'o:'
      end
      object edtFiltro: TEdit
        Left = 104
        Top = 4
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
        Left = 314
        Top = 2
        Width = 80
        Height = 30
        Caption = 'Filtrar'
        TabOrder = 1
        OnClick = btnFiltrarClick
      end
      object btnLimpar: TButton
        Left = 404
        Top = 2
        Width = 80
        Height = 30
        Caption = 'Limpar'
        TabOrder = 2
        OnClick = btnLimparClick
      end
    end
    object dbgFinanceiro: TDBGrid
      Left = 0
      Top = 35
      Width = 524
      Height = 471
      Align = alClient
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      OnDblClick = dbgFinanceiroDblClick
    end
    object pnlDados: TPanel
      Left = 524
      Top = 35
      Width = 400
      Height = 471
      Align = alRight
      BevelOuter = bvLowered
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      Visible = False
      ExplicitLeft = 600
      ExplicitTop = 50
      ExplicitHeight = 410
      object lblTipo: TLabel
        Left = 10
        Top = 20
        Width = 24
        Height = 13
        Caption = 'Tipo:'
      end
      object lblDescricao: TLabel
        Left = 180
        Top = 20
        Width = 50
        Height = 13
        Caption = 'Descri'#231#227'o:'
      end
      object lblValor: TLabel
        Left = 10
        Top = 70
        Width = 28
        Height = 13
        Caption = 'Valor:'
      end
      object lblDataMovimento: TLabel
        Left = 180
        Top = 70
        Width = 54
        Height = 13
        Caption = 'Data Mov.:'
      end
      object lblDataVencimento: TLabel
        Left = 300
        Top = 70
        Width = 57
        Height = 13
        Caption = 'Data Venc.:'
      end
      object lblStatus: TLabel
        Left = 10
        Top = 120
        Width = 35
        Height = 13
        Caption = 'Status:'
      end
      object lblFormaPagamento: TLabel
        Left = 180
        Top = 120
        Width = 59
        Height = 13
        Caption = 'Forma Pag.:'
      end
      object lblQtdParcelas: TLabel
        Left = 180
        Top = 170
        Width = 69
        Height = 13
        Caption = 'Qtd. Parcelas:'
      end
      object lblCliente: TLabel
        Left = 10
        Top = 220
        Width = 37
        Height = 13
        Caption = 'Cliente:'
      end
      object lblServico: TLabel
        Left = 214
        Top = 220
        Width = 67
        Height = 13
        Caption = 'Servi'#231'o:'
      end
      object lblObservacao: TLabel
        Left = 10
        Top = 270
        Width = 62
        Height = 13
        Caption = 'Observa'#231#227'o:'
      end
      object cmbTipo: TComboBox
        Left = 10
        Top = 40
        Width = 150
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ItemIndex = 0
        ParentFont = False
        TabOrder = 0
        Text = 'R - Receita'
        OnChange = cmbTipoChange
        Items.Strings = (
          'R - Receita'
          'D - Despesa')
      end
      object edtDescricao: TEdit
        Left = 180
        Top = 40
        Width = 200
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object edtValor: TEdit
        Left = 10
        Top = 90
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
      object edtDataMovimento: TEdit
        Left = 180
        Top = 90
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
      object edtDataVencimento: TEdit
        Left = 300
        Top = 90
        Width = 97
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object cmbStatus: TComboBox
        Left = 10
        Top = 140
        Width = 150
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ItemIndex = 0
        ParentFont = False
        TabOrder = 5
        Text = 'PENDENTE'
        Items.Strings = (
          'PENDENTE'
          'PAGO'
          'VENCIDO'
          'CANCELADO')
      end
      object cmbFormaPagamento: TComboBox
        Left = 180
        Top = 140
        Width = 150
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Items.Strings = (
          'Dinheiro'
          'Cart'#227'o de D'#233'bito'
          'Cart'#227'o de Cr'#233'dito'
          'Transfer'#234'ncia'
          'PIX'
          'Boleto'
          'Cheque')
      end
      object chkParcelado: TCheckBox
        Left = 10
        Top = 170
        Width = 97
        Height = 17
        Caption = 'Parcelado'
        TabOrder = 7
        OnClick = chkParceladoClick
      end
      object edtQtdParcelas: TEdit
        Left = 180
        Top = 190
        Width = 80
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object cmbCliente: TComboBox
        Left = 10
        Top = 240
        Width = 200
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 9
      end
      object cmbServico: TComboBox
        Left = 216
        Top = 239
        Width = 183
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 10
      end
      object memoObservacao: TMemo
        Left = 10
        Top = 290
        Width = 387
        Height = 80
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ScrollBars = ssVertical
        TabOrder = 11
      end
      object pnlBotoesDados: TPanel
        Left = 1
        Top = 420
        Width = 398
        Height = 50
        Align = alBottom
        BevelOuter = bvNone
        Color = 15790320
        ParentBackground = False
        TabOrder = 12
        ExplicitTop = 359
        object btnSalvar: TButton
          Left = 10
          Top = 10
          Width = 80
          Height = 30
          Caption = 'Salvar'
          TabOrder = 0
          OnClick = btnSalvarClick
        end
        object btnCancelar: TButton
          Left = 100
          Top = 10
          Width = 80
          Height = 30
          Caption = 'Cancelar'
          TabOrder = 1
          OnClick = btnCancelarClick
        end
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 539
    Width = 924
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
      Top = 28
      Width = 924
      Height = 32
      Align = alBottom
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      ExplicitTop = 27
      object btnNovo: TButton
        Left = 10
        Top = 1
        Width = 80
        Height = 30
        Caption = 'Novo'
        TabOrder = 0
        OnClick = btnNovoClick
      end
      object btnEditar: TButton
        Left = 100
        Top = 1
        Width = 80
        Height = 30
        Caption = 'Editar'
        TabOrder = 1
        OnClick = btnEditarClick
      end
      object btnExcluir: TButton
        Left = 186
        Top = 1
        Width = 80
        Height = 30
        Caption = 'Excluir'
        TabOrder = 2
        OnClick = btnExcluirClick
      end
      object btnSair: TButton
        Left = 824
        Top = 1
        Width = 80
        Height = 30
        Caption = 'Sair'
        TabOrder = 3
        OnClick = btnSairClick
      end
    end
  end
end
