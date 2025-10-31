object F_Principal: TF_Principal
  AlignWithMargins = True
  Left = 0
  Top = 0
  Align = alCustom
  AlphaBlend = True
  BiDiMode = bdLeftToRight
  Caption = 'Sistema de Gest'#227'o - Principal'
  ClientHeight = 582
  ClientWidth = 777
  Color = clBlack
  DefaultMonitor = dmPrimary
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  ParentBiDiMode = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 777
    Height = 34
    Align = alTop
    BevelOuter = bvNone
    Color = clBlack
    ParentBackground = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 16
      Top = 2
      Width = 313
      Height = 25
      Caption = 'Sistema de Gestao: Sete Sondagens'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnlLeft: TPanel
    Left = 0
    Top = 34
    Width = 200
    Height = 529
    Align = alLeft
    BevelOuter = bvNone
    Color = clBlack
    ParentBackground = False
    TabOrder = 1
    object pnlClientes: TPanel
      Left = 16
      Top = 16
      Width = 168
      Height = 36
      BevelOuter = bvLowered
      Color = clBlack
      ParentBackground = False
      TabOrder = 0
      OnClick = Clientes1Click
      OnMouseEnter = pnlClientesMouseEnter
      OnMouseLeave = pnlClientesMouseLeave
      object lblClientes: TLabel
        Left = 12
        Top = 9
        Width = 45
        Height = 17
        Caption = 'Clientes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlServicos: TPanel
      Left = 16
      Top = 64
      Width = 168
      Height = 36
      BevelOuter = bvLowered
      Color = clBlack
      ParentBackground = False
      TabOrder = 1
      OnClick = Servios1Click
      OnMouseEnter = pnlServicosMouseEnter
      OnMouseLeave = pnlServicosMouseLeave
      object lblServicos: TLabel
        Left = 12
        Top = 9
        Width = 48
        Height = 17
        Caption = 'Servi'#231'os'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlFuncionarios: TPanel
      Left = 16
      Top = 112
      Width = 168
      Height = 36
      BevelOuter = bvLowered
      Color = clBlack
      ParentBackground = False
      TabOrder = 2
      OnClick = Funcionrios1Click
      OnMouseEnter = pnlFuncionariosMouseEnter
      OnMouseLeave = pnlFuncionariosMouseLeave
      object lblFuncionarios: TLabel
        Left = 12
        Top = 9
        Width = 73
        Height = 17
        Caption = 'Funcion'#225'rios'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlFinanceiro: TPanel
      Left = 16
      Top = 160
      Width = 168
      Height = 36
      BevelOuter = bvLowered
      Color = clBlack
      ParentBackground = False
      TabOrder = 3
      OnClick = Receitas1Click
      OnMouseEnter = pnlFinanceiroMouseEnter
      OnMouseLeave = pnlFinanceiroMouseLeave
      object lblFinanceiro: TLabel
        Left = 12
        Top = 9
        Width = 59
        Height = 17
        Caption = 'Financeiro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
  end
  object pnlContent: TPanel
    Left = 200
    Top = 34
    Width = 577
    Height = 529
    Align = alClient
    BevelOuter = bvNone
    Color = clBlack
    ParentBackground = False
    TabOrder = 3
    object pnlDashboard: TPanel
      Left = 0
      Top = 0
      Width = 577
      Height = 529
      Align = alClient
      BevelOuter = bvNone
      Color = clBlack
      ParentBackground = False
      TabOrder = 0
      object lblDashboardTitulo: TLabel
        Left = 20
        Top = 20
        Width = 195
        Height = 25
        Caption = 'Dashboard Financeiro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -19
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object pnlCardReceitas: TPanel
        Left = 20
        Top = 60
        Width = 250
        Height = 120
        BevelOuter = bvNone
        Color = clGreen
        ParentBackground = False
        TabOrder = 0
        object lblReceitasTitulo: TLabel
          Left = 15
          Top = 15
          Width = 105
          Height = 17
          Caption = 'Contas a Receber'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblReceitasValor: TLabel
          Left = 15
          Top = 40
          Width = 86
          Height = 32
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -24
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblReceitasQtd: TLabel
          Left = 15
          Top = 80
          Width = 101
          Height = 13
          Caption = '0 contas pendentes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
      end
      object pnlCardDespesas: TPanel
        Left = 290
        Top = 60
        Width = 250
        Height = 120
        BevelOuter = bvNone
        Color = clMaroon
        ParentBackground = False
        TabOrder = 1
        object lblDespesasTitulo: TLabel
          Left = 15
          Top = 15
          Width = 92
          Height = 17
          Caption = 'Contas a Pagar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblDespesasValor: TLabel
          Left = 15
          Top = 40
          Width = 86
          Height = 32
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -24
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblDespesasQtd: TLabel
          Left = 15
          Top = 80
          Width = 101
          Height = 13
          Caption = '0 contas pendentes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
      end
      object pnlCardReceitaMes: TPanel
        Left = 20
        Top = 200
        Width = 520
        Height = 120
        BevelOuter = bvNone
        Color = clGray
        ParentBackground = False
        TabOrder = 2
        object lblReceitaMesTitulo: TLabel
          Left = 15
          Top = 15
          Width = 93
          Height = 17
          Caption = 'Receita do M'#234's'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblReceitaMesValor: TLabel
          Left = 15
          Top = 40
          Width = 111
          Height = 45
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -32
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblReceitaMesPeriodo: TLabel
          Left = 15
          Top = 85
          Width = 80
          Height = 13
          Caption = 'Janeiro de 2024'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
      end
      object pnlCardResumo: TPanel
        Left = 20
        Top = 340
        Width = 520
        Height = 80
        BevelOuter = bvNone
        Color = 4210752
        ParentBackground = False
        TabOrder = 3
        object lblResumoTitulo: TLabel
          Left = 15
          Top = 15
          Width = 49
          Height = 17
          Caption = 'Resumo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblResumoSaldo: TLabel
          Left = 15
          Top = 40
          Width = 83
          Height = 17
          Caption = 'Saldo: R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object lblResumoStatus: TLabel
          Left = 200
          Top = 40
          Width = 87
          Height = 17
          Caption = 'Status: Positivo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clLime
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 563
    Width = 777
    Height = 19
    Panels = <
      item
        Text = 'Sistema de Gest'#227'o - Usu'#225'rio: Admin'
        Width = 50
      end>
  end
  object MainMenu1: TMainMenu
    Left = 608
    Top = 24
    object Cadastros1: TMenuItem
      Caption = '&Cadastros'
      object Clientes1: TMenuItem
        Caption = '&Clientes'
        OnClick = Clientes1Click
      end
      object Servios1: TMenuItem
        Caption = '&Servi'#231'os'
        OnClick = Servios1Click
      end
      object Funcionrios1: TMenuItem
        Caption = '&Funcion'#225'rios'
        OnClick = Funcionrios1Click
      end
    end
    object Financeiro1: TMenuItem
      Caption = '&Financeiro'
      object Receitas1: TMenuItem
        Caption = '&Receitas'
        OnClick = Receitas1Click
      end
      object Despesas1: TMenuItem
        Caption = '&Despesas'
        OnClick = Despesas1Click
      end
      object Relatrios1: TMenuItem
        Caption = '&Relat'#243'rios'
        OnClick = Relatrios1Click
      end
    end
    object Sobre1: TMenuItem
      Caption = '&Sobre'
      OnClick = Sobre1Click
    end
    object Sair1: TMenuItem
      Caption = '&Sair'
      OnClick = Sair1Click
    end
  end
end
