object frmClientes: TfrmClientes
  AlignWithMargins = True
  Left = 0
  Top = 0
  Align = alCustom
  AlphaBlend = True
  Caption = 'Sistema de Gest'#227'o - Cadastro de Clientes'
  ClientHeight = 527
  ClientWidth = 894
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
    Width = 894
    Height = 37
    Align = alTop
    BevelOuter = bvNone
    Color = 15790320
    ParentBackground = False
    TabOrder = 0
    object lblTitulo: TLabel
      Left = 0
      Top = 0
      Width = 894
      Height = 19
      Align = alTop
      Alignment = taCenter
      Caption = 'Cadastro de Clientes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 169
    end
  end
  object pnlCenter: TPanel
    Left = 0
    Top = 37
    Width = 894
    Height = 430
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object pnlFiltros: TPanel
      Left = 0
      Top = 0
      Width = 894
      Height = 32
      Align = alTop
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblFiltro: TLabel
        Left = 2
        Top = 6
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
        Left = 92
        Top = 3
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
        Left = 302
        Top = 1
        Width = 80
        Height = 30
        Caption = 'Filtrar'
        TabOrder = 1
        OnClick = btnFiltrarClick
      end
      object btnLimpar: TButton
        Left = 392
        Top = 1
        Width = 80
        Height = 30
        Caption = 'Limpar'
        TabOrder = 2
        OnClick = btnLimparClick
      end
    end
    object pnlDados: TPanel
      Left = 528
      Top = 32
      Width = 366
      Height = 398
      Align = alRight
      BevelOuter = bvLowered
      Color = clBtnText
      ParentBackground = False
      TabOrder = 1
      Visible = False
      OnClick = pnlDadosClick
      object lblNome: TLabel
        Left = 9
        Top = 1
        Width = 101
        Height = 13
        Align = alCustom
        Caption = 'Nome/Raz'#227'o Social:'
      end
      object lblTipoPessoa: TLabel
        Left = 9
        Top = 75
        Width = 80
        Height = 13
        Align = alCustom
        Caption = 'Tipo de Pessoa:'
      end
      object lblCpfCnpj: TLabel
        Left = 179
        Top = 77
        Width = 22
        Height = 13
        Align = alCustom
        Caption = 'CPF:'
      end
      object lblEmail: TLabel
        Left = 9
        Top = 115
        Width = 34
        Height = 13
        Caption = 'E-mail:'
      end
      object lblTelefone: TLabel
        Left = 9
        Top = 152
        Width = 47
        Height = 13
        Caption = 'Telefone:'
      end
      object lblCelular: TLabel
        Left = 179
        Top = 152
        Width = 39
        Height = 13
        Caption = 'Celular:'
      end
      object lblEndereco: TLabel
        Left = 107
        Top = 191
        Width = 51
        Height = 13
        Caption = 'Endere'#231'o:'
      end
      object lblNumero: TLabel
        Left = 214
        Top = 230
        Width = 44
        Height = 13
        Caption = 'N'#250'mero:'
      end
      object lblComplemento: TLabel
        Left = 95
        Top = 268
        Width = 75
        Height = 13
        Caption = 'Complemento:'
      end
      object lblBairro: TLabel
        Left = 9
        Top = 230
        Width = 33
        Height = 13
        Caption = 'Bairro:'
      end
      object lblCidade: TLabel
        Left = 8
        Top = 268
        Width = 39
        Height = 13
        Caption = 'Cidade:'
      end
      object lblUF: TLabel
        Left = 301
        Top = 230
        Width = 17
        Height = 13
        Caption = 'UF:'
      end
      object lblCEP: TLabel
        Left = 9
        Top = 191
        Width = 22
        Height = 13
        Caption = 'CEP:'
      end
      object lblFantasia: TLabel
        Left = 10
        Top = 38
        Width = 77
        Height = 13
        Align = alCustom
        Caption = 'Nome/Fantasia'
      end
      object lblAtivo: TLabel
        Left = 9
        Top = 320
        Width = 29
        Height = 13
        Caption = 'Ativo:'
      end
      object edtNome: TEdit
        Left = 9
        Top = 14
        Width = 350
        Height = 24
        Align = alCustom
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object cmbTipoPessoa: TComboBox
        Left = 9
        Top = 91
        Width = 152
        Height = 24
        Align = alCustom
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ItemIndex = 0
        ParentFont = False
        TabOrder = 1
        Text = 'F - Pessoa F'#237'sica'
        OnChange = cmbTipoPessoaChange
        Items.Strings = (
          'F - Pessoa F'#237'sica'
          'J - Pessoa Jur'#237'dica')
      end
      object edtCpfCnpj: TEdit
        Left = 179
        Top = 91
        Width = 180
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        MaxLength = 18
        ParentFont = False
        TabOrder = 2
        OnExit = edtCpfCnpjExit
      end
      object edtEmail: TEdit
        Left = 8
        Top = 128
        Width = 351
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object edtTelefone: TEdit
        Left = 9
        Top = 166
        Width = 150
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        MaxLength = 15
        ParentFont = False
        TabOrder = 4
      end
      object edtCelular: TEdit
        Left = 179
        Top = 166
        Width = 180
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        MaxLength = 15
        ParentFont = False
        TabOrder = 5
      end
      object edtEndereco: TEdit
        Left = 107
        Top = 206
        Width = 252
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object edtNumero: TEdit
        Left = 215
        Top = 244
        Width = 80
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object edtComplemento: TEdit
        Left = 95
        Top = 282
        Width = 264
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object edtBairro: TEdit
        Left = 9
        Top = 244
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
      object edtCidade: TEdit
        Left = 8
        Top = 282
        Width = 81
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 10
      end
      object cmbUF: TComboBox
        Left = 301
        Top = 244
        Width = 50
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 11
        Items.Strings = (
          'AC'
          'AL'
          'AP'
          'AM'
          'BA'
          'CE'
          'DF'
          'ES'
          'GO'
          'MA'
          'MT'
          'MS'
          'MG'
          'PA'
          'PB'
          'PR'
          'PE'
          'PI'
          'RJ'
          'RN'
          'RS'
          'RO'
          'RR'
          'SC'
          'SP'
          'SE'
          'TO')
      end
      object edtCEP: TEdit
        Left = 9
        Top = 206
        Width = 92
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        MaxLength = 10
        ParentFont = False
        TabOrder = 12
        OnExit = edtCEPExit
      end
      object chkAtivo: TDBCheckBox
        Left = 9
        Top = 336
        Width = 97
        Height = 17
        Caption = 'Cliente Ativo'
        DataField = 'ativo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
      object pnlBotoesDados: TPanel
        Left = 1
        Top = 373
        Width = 364
        Height = 24
        Align = alBottom
        BevelOuter = bvNone
        Color = 15790320
        ParentBackground = False
        TabOrder = 15
        object btnSalvar: TButton
          Left = -1
          Top = 0
          Width = 62
          Height = 24
          Caption = 'Salvar'
          TabOrder = 0
          OnClick = btnSalvarClick
        end
        object btnCancelar: TButton
          Left = 89
          Top = 0
          Width = 62
          Height = 24
          Caption = 'Cancelar'
          TabOrder = 1
          OnClick = btnCancelarClick
        end
      end
      object edtFantasia: TEdit
        Left = 9
        Top = 51
        Width = 350
        Height = 24
        Align = alCustom
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 14
      end
    end
    object dbgClientes: TwwDBGrid
      Left = 0
      Top = 32
      Width = 528
      Height = 398
      Selected.Strings = (
        'id_cliente'#9'4'#9'Id.'#9'F'#9
        'nome_razao'#9'30'#9'Nome'#9'F'#9
        'apelido_fantasia'#9'25'#9'Fantasia'#9'F'#9
        'cpf_cnpj'#9'15'#9'CPF/CNPJ'#9'F'#9
        'email'#9'20'#9'E-mail'#9'F'#9
        'telefone'#9'12'#9'Telefone'#9'F'#9
        'celular'#9'12'#9'Celular'#9'F'#9
        'data_atualizacao'#9'17'#9'Dt. Atualiza'#231#227'o'#9'F'#9
        'atualizado_por'#9'10'#9'Atualizado Por.'#9'F'#9
        'ativo'#9'4'#9'Ativo'#9'F'#9
        'TIPO_PESSOA'#9'10'#9'Pessoa'#9'F')
      IniAttributes.Delimiter = ';;'
      TitleColor = clBtnFace
      FixedCols = 0
      ShowHorzScrollBar = True
      Align = alClient
      DataSource = dmPrincipal.dsClientes
      TabOrder = 2
      TitleAlignment = taLeftJustify
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWhite
      TitleFont.Height = -11
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      TitleLines = 1
      TitleButtons = False
      ExplicitLeft = 62
      ExplicitTop = 101
      ExplicitWidth = 320
      ExplicitHeight = 120
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 467
    Width = 894
    Height = 60
    Align = alBottom
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 2
    object pnlBotoes: TPanel
      Left = 0
      Top = 0
      Width = 894
      Height = 60
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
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
      object btnSair: TButton
        Left = 910
        Top = 15
        Width = 80
        Height = 30
        Caption = 'Sair'
        TabOrder = 2
        OnClick = btnSairClick
      end
    end
  end
end
