object frmFuncionarios: TfrmFuncionarios
  AlignWithMargins = True
  Left = 0
  Top = 0
  Align = alCustom
  AlphaBlend = True
  Caption = 'Sistema de Gest'#227'o - Cadastro de Funcion'#225'rios'
  ClientHeight = 615
  ClientWidth = 857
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
    Width = 857
    Height = 35
    Align = alTop
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 0
      Top = 0
      Width = 857
      Height = 42
      Align = alTop
      Alignment = taCenter
      Caption = 'Cadastro de Funcion'#225'rios'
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
    Top = 35
    Width = 857
    Height = 548
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitTop = 80
    ExplicitHeight = 503
    object pnlFiltros: TPanel
      Left = 0
      Top = 0
      Width = 857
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
        Font.Color = clBlack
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
    object dbgFuncionarios: TDBGrid
      Left = 0
      Top = 30
      Width = 416
      Height = 518
      Align = alClient
      Color = clGray
      FixedColor = 15790320
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWhite
      TitleFont.Height = -11
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      OnDblClick = dbgFuncionariosDblClick
    end
    object pnlDados: TPanel
      Left = 416
      Top = 30
      Width = 441
      Height = 518
      Align = alRight
      BevelOuter = bvLowered
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      Visible = False
      ExplicitTop = 50
      ExplicitHeight = 453
      object ScrollBox1: TScrollBox
        Left = -1
        Top = 1
        Width = 441
        Height = 492
        Align = alRight
        TabOrder = 0
        ExplicitHeight = 423
        object pnlIdentificacao: TPanel
          Left = 2
          Top = 2
          Width = 417
          Height = 120
          BevelOuter = bvNone
          Color = clBlack
          ParentBackground = False
          TabOrder = 0
          object lblNome: TLabel
            Left = 10
            Top = 0
            Width = 33
            Height = 13
            Caption = 'Nome:'
          end
          object lblCpf: TLabel
            Left = 10
            Top = 35
            Width = 22
            Height = 13
            Caption = 'CPF:'
          end
          object lblDataNascimento: TLabel
            Left = 200
            Top = 35
            Width = 106
            Height = 13
            Caption = 'Data de Nascimento:'
          end
          object lblSexo: TLabel
            Left = 10
            Top = 73
            Width = 27
            Height = 13
            Caption = 'Sexo:'
          end
          object lblEstadoCivil: TLabel
            Left = 200
            Top = 73
            Width = 62
            Height = 13
            Caption = 'Estado Civil:'
          end
          object edtNome: TEdit
            Left = 10
            Top = 15
            Width = 300
            Height = 21
            TabOrder = 0
          end
          object edtCpf: TEdit
            Left = 10
            Top = 50
            Width = 120
            Height = 21
            TabOrder = 1
          end
          object edtDataNascimento: TEdit
            Left = 200
            Top = 50
            Width = 100
            Height = 21
            TabOrder = 2
          end
          object cmbSexo: TComboBox
            Left = 10
            Top = 88
            Width = 120
            Height = 21
            TabOrder = 3
          end
          object cmbEstadoCivil: TComboBox
            Left = 200
            Top = 88
            Width = 150
            Height = 21
            TabOrder = 4
          end
        end
        object pnlDocumentos: TPanel
          Left = 2
          Top = 125
          Width = 417
          Height = 125
          BevelOuter = bvNone
          Color = clBlack
          ParentBackground = False
          TabOrder = 1
          object lblRgNumero: TLabel
            Left = 10
            Top = 1
            Width = 67
            Height = 13
            Caption = 'RG N'#195#186'mero:'
          end
          object lblRgOrgao: TLabel
            Left = 200
            Top = 1
            Width = 63
            Height = 13
            Caption = 'RG '#195#8220'rg'#195#163'o:'
          end
          object lblCtpsNumero: TLabel
            Left = 10
            Top = 38
            Width = 77
            Height = 13
            Caption = 'CTPS N'#195#186'mero:'
          end
          object lblCtpsSerie: TLabel
            Left = 200
            Top = 38
            Width = 67
            Height = 13
            Caption = 'CTPS S'#195#169'rie:'
          end
          object lblPisNis: TLabel
            Left = 10
            Top = 74
            Width = 39
            Height = 13
            Caption = 'PIS/NIS:'
          end
          object lblCnhNumero: TLabel
            Left = 200
            Top = 74
            Width = 75
            Height = 13
            Caption = 'CNH N'#195#186'mero:'
          end
          object lblCnhCategoria: TLabel
            Left = 306
            Top = 38
            Width = 79
            Height = 13
            Caption = 'CNH Categoria:'
          end
          object lblCnhValidade: TLabel
            Left = 306
            Top = 1
            Width = 73
            Height = 13
            Caption = 'CNH Validade:'
          end
          object edtRgNumero: TEdit
            Left = 10
            Top = 16
            Width = 120
            Height = 21
            TabOrder = 0
          end
          object edtRgOrgao: TEdit
            Left = 200
            Top = 16
            Width = 100
            Height = 21
            TabOrder = 1
          end
          object edtCtpsNumero: TEdit
            Left = 10
            Top = 53
            Width = 120
            Height = 21
            TabOrder = 2
          end
          object edtCtpsSerie: TEdit
            Left = 200
            Top = 53
            Width = 100
            Height = 21
            TabOrder = 3
          end
          object edtPisNis: TEdit
            Left = 10
            Top = 93
            Width = 120
            Height = 21
            TabOrder = 4
          end
          object edtCnhNumero: TEdit
            Left = 200
            Top = 89
            Width = 120
            Height = 21
            TabOrder = 5
          end
          object edtCnhCategoria: TEdit
            Left = 306
            Top = 53
            Width = 80
            Height = 21
            TabOrder = 6
          end
          object edtCnhValidade: TEdit
            Left = 306
            Top = 16
            Width = 100
            Height = 21
            TabOrder = 7
          end
        end
        object pnlContrato: TPanel
          Left = 2
          Top = 254
          Width = 417
          Height = 120
          BevelOuter = bvNone
          Color = clBlack
          ParentBackground = False
          TabOrder = 2
          object lblRegimeContrato: TLabel
            Left = 10
            Top = -1
            Width = 90
            Height = 13
            Caption = 'Regime Contrato:'
          end
          object lblDataAdmissao: TLabel
            Left = 10
            Top = 37
            Width = 86
            Height = 13
            Caption = 'Data Admiss'#195#163'o:'
          end
          object lblDataDemissao: TLabel
            Left = 200
            Top = 37
            Width = 86
            Height = 13
            Caption = 'Data Demiss'#195#163'o:'
          end
          object lblSalarioBase: TLabel
            Left = 10
            Top = 75
            Width = 68
            Height = 13
            Caption = 'Sal'#195#161'rio Base:'
          end
          object lblCargaHoraria: TLabel
            Left = 200
            Top = 75
            Width = 78
            Height = 13
            Caption = 'Carga Hor'#195#161'ria:'
          end
          object cmbRegimeContrato: TComboBox
            Left = 10
            Top = 14
            Width = 250
            Height = 21
            TabOrder = 0
          end
          object edtDataAdmissao: TEdit
            Left = 10
            Top = 52
            Width = 100
            Height = 21
            TabOrder = 1
          end
          object edtDataDemissao: TEdit
            Left = 200
            Top = 52
            Width = 100
            Height = 21
            TabOrder = 2
          end
          object edtSalarioBase: TEdit
            Left = 10
            Top = 90
            Width = 120
            Height = 21
            TabOrder = 3
          end
          object edtCargaHoraria: TEdit
            Left = 200
            Top = 90
            Width = 80
            Height = 21
            TabOrder = 4
          end
        end
        object pnlCargo: TPanel
          Left = 2
          Top = 378
          Width = 417
          Height = 49
          BevelOuter = bvNone
          Color = clBlack
          ParentBackground = False
          TabOrder = 3
          object lblSetor: TLabel
            Left = 10
            Top = 2
            Width = 30
            Height = 13
            Caption = 'Setor:'
          end
          object lblCargo: TLabel
            Left = 200
            Top = 2
            Width = 34
            Height = 13
            Caption = 'Cargo:'
          end
          object edtSetor: TEdit
            Left = 10
            Top = 17
            Width = 150
            Height = 21
            TabOrder = 0
          end
          object edtCargo: TEdit
            Left = 200
            Top = 17
            Width = 200
            Height = 21
            TabOrder = 1
          end
        end
        object pnlBeneficios: TPanel
          Left = 2
          Top = 431
          Width = 417
          Height = 48
          BevelOuter = bvNone
          Color = clBlack
          ParentBackground = False
          TabOrder = 4
          object lblRecebeVt: TLabel
            Left = 10
            Top = 1
            Width = 62
            Height = 13
            Caption = 'Recebe V.T.:'
          end
          object lblRecebeVr: TLabel
            Left = 104
            Top = 1
            Width = 63
            Height = 13
            Caption = 'Recebe V.R.:'
          end
          object lblRecebePlSaude: TLabel
            Left = 198
            Top = 1
            Width = 95
            Height = 13
            Caption = 'Recebe Pl. Sa'#195#186'de:'
          end
          object cmbRecebeVt: TComboBox
            Left = 10
            Top = 16
            Width = 80
            Height = 21
            TabOrder = 0
          end
          object cmbRecebeVr: TComboBox
            Left = 104
            Top = 16
            Width = 80
            Height = 21
            TabOrder = 1
          end
          object cmbRecebePlSaude: TComboBox
            Left = 198
            Top = 16
            Width = 80
            Height = 21
            TabOrder = 2
          end
        end
        object pnlContatos: TPanel
          Left = 2
          Top = 483
          Width = 417
          Height = 46
          BevelOuter = bvNone
          Color = clBlack
          ParentBackground = False
          TabOrder = 5
          object lblEmail: TLabel
            Left = 10
            Top = 0
            Width = 30
            Height = 13
            Caption = 'Email:'
          end
          object lblTelefone: TLabel
            Left = 200
            Top = 0
            Width = 47
            Height = 13
            Caption = 'Telefone:'
          end
          object edtEmail: TEdit
            Left = 10
            Top = 15
            Width = 150
            Height = 21
            TabOrder = 0
          end
          object edtTelefone: TEdit
            Left = 200
            Top = 15
            Width = 120
            Height = 21
            TabOrder = 1
          end
        end
        object pnlEndereco: TPanel
          Left = 3
          Top = 534
          Width = 417
          Height = 115
          BevelOuter = bvNone
          Color = clBlack
          ParentBackground = False
          TabOrder = 6
          object lblEndereco: TLabel
            Left = 10
            Top = 2
            Width = 58
            Height = 13
            Caption = 'Endere'#195#167'o:'
          end
          object lblNumero: TLabel
            Left = 312
            Top = 37
            Width = 49
            Height = 13
            Caption = 'N'#195#186'mero:'
          end
          object lblComplemento: TLabel
            Left = 10
            Top = 37
            Width = 75
            Height = 13
            Caption = 'Complemento:'
          end
          object lblBairro: TLabel
            Left = 219
            Top = 74
            Width = 33
            Height = 13
            Caption = 'Bairro:'
          end
          object lblCidade: TLabel
            Left = 10
            Top = 74
            Width = 39
            Height = 13
            Caption = 'Cidade:'
          end
          object lblUF: TLabel
            Left = 166
            Top = 73
            Width = 17
            Height = 13
            Caption = 'UF:'
          end
          object lblCEP: TLabel
            Left = 312
            Top = 1
            Width = 22
            Height = 13
            Caption = 'CEP:'
          end
          object edtEndereco: TEdit
            Left = 10
            Top = 17
            Width = 299
            Height = 21
            TabOrder = 0
          end
          object edtNumero: TEdit
            Left = 312
            Top = 52
            Width = 69
            Height = 21
            TabOrder = 1
          end
          object edtComplemento: TEdit
            Left = 10
            Top = 52
            Width = 299
            Height = 21
            TabOrder = 2
          end
          object edtBairro: TEdit
            Left = 219
            Top = 89
            Width = 150
            Height = 21
            TabOrder = 3
          end
          object edtCidade: TEdit
            Left = 10
            Top = 89
            Width = 150
            Height = 21
            TabOrder = 4
          end
          object cmbUF: TComboBox
            Left = 166
            Top = 89
            Width = 50
            Height = 21
            TabOrder = 5
          end
          object edtCEP: TEdit
            Left = 312
            Top = 17
            Width = 100
            Height = 21
            TabOrder = 6
          end
        end
      end
      object pnlBotoesDados: TPanel
        Left = 1
        Top = 493
        Width = 439
        Height = 24
        Align = alBottom
        BevelOuter = bvNone
        Color = 15790320
        ParentBackground = False
        TabOrder = 1
        ExplicitTop = 427
        object btnSalvar: TButton
          Left = 0
          Top = -2
          Width = 80
          Height = 26
          Caption = 'Salvar'
          TabOrder = 0
          OnClick = btnSalvarClick
        end
        object btnCancelar: TButton
          Left = 90
          Top = -2
          Width = 80
          Height = 26
          Caption = 'Cancelar'
          TabOrder = 1
          OnClick = btnCancelarClick
        end
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 583
    Width = 857
    Height = 32
    Align = alBottom
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object pnlBotoes: TPanel
      Left = 0
      Top = 0
      Width = 857
      Height = 32
      Align = alBottom
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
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
        Left = 190
        Top = 1
        Width = 80
        Height = 30
        Caption = 'Excluir'
        TabOrder = 2
        OnClick = btnExcluirClick
      end
      object btnSair: TButton
        Left = 1110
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
