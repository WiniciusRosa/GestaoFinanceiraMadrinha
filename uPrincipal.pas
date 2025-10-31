unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.ExtCtrls, uDataModule, uClientes, uServicos, uFuncionarios, uFinanceiro;

type
  TF_Principal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastros1: TMenuItem;
    Clientes1: TMenuItem;
    Servios1: TMenuItem;
    Funcionrios1: TMenuItem;
    Financeiro1: TMenuItem;
    Receitas1: TMenuItem;
    Despesas1: TMenuItem;
    Relatrios1: TMenuItem;
    Sobre1: TMenuItem;
    Sair1: TMenuItem;
    StatusBar1: TStatusBar;
    pnlTop: TPanel;
    lblTitle: TLabel;
    pnlLeft: TPanel;
    pnlClientes: TPanel;
    lblClientes: TLabel;
    pnlServicos: TPanel;
    lblServicos: TLabel;
    pnlFuncionarios: TPanel;
    lblFuncionarios: TLabel;
    pnlFinanceiro: TPanel;
    lblFinanceiro: TLabel;
    pnlContent: TPanel;
    pnlDashboard: TPanel;
    lblDashboardTitulo: TLabel;
    pnlCardReceitas: TPanel;
    lblReceitasTitulo: TLabel;
    lblReceitasValor: TLabel;
    lblReceitasQtd: TLabel;
    pnlCardDespesas: TPanel;
    lblDespesasTitulo: TLabel;
    lblDespesasValor: TLabel;
    lblDespesasQtd: TLabel;
    pnlCardReceitaMes: TPanel;
    lblReceitaMesTitulo: TLabel;
    lblReceitaMesValor: TLabel;
    lblReceitaMesPeriodo: TLabel;
    pnlCardResumo: TPanel;
    lblResumoTitulo: TLabel;
    lblResumoSaldo: TLabel;
    lblResumoStatus: TLabel;
    TimerClock: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure Clientes1Click(Sender: TObject);
    procedure Servios1Click(Sender: TObject);
    procedure Funcionrios1Click(Sender: TObject);
    procedure Receitas1Click(Sender: TObject);
    procedure Despesas1Click(Sender: TObject);
    procedure Relatrios1Click(Sender: TObject);
    procedure Sobre1Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
    procedure pnlClientesMouseEnter(Sender: TObject);
    procedure pnlClientesMouseLeave(Sender: TObject);
    procedure pnlServicosMouseEnter(Sender: TObject);
    procedure pnlServicosMouseLeave(Sender: TObject);
    procedure pnlFuncionariosMouseEnter(Sender: TObject);
    procedure pnlFuncionariosMouseLeave(Sender: TObject);
    procedure pnlFinanceiroMouseEnter(Sender: TObject);
    procedure pnlFinanceiroMouseLeave(Sender: TObject);
    procedure TimerClockTimer(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    F_Clientes: TfrmClientes;
    F_Servicos: TfrmServicos;
    F_Funcionarios: TfrmFuncionarios;
    F_Financeiro: TfrmFinanceiro;
    procedure CarregarDashboard;
  public
    { Public declarations }
  end;

var
  F_Principal: TF_Principal;

implementation

{$R *.dfm}

procedure TF_Principal.FormCreate(Sender: TObject);
var
  accent: TColor;
begin
  // Cor de destaque igual à tela de login ($004E96E6)
  accent := TColor($004E96E6);
  // Base dark
  Color := RGB(18, 18, 18);
  if Assigned(pnlTop) then begin
    pnlTop.Color := accent;
    lblTitle.Font.Color := clWhite;
  end;
  if Assigned(pnlLeft) then begin
    pnlLeft.Color := RGB(24, 24, 24);
  end;
  if Assigned(pnlContent) then begin
    pnlContent.Color := RGB(32, 32, 32);
  end;
  // Estado inicial dos itens de menu (flat)
  if Assigned(pnlClientes) then pnlClientes.Color := RGB(24, 24, 24);
  if Assigned(pnlServicos) then pnlServicos.Color := RGB(24, 24, 24);
  if Assigned(pnlFuncionarios) then pnlFuncionarios.Color := RGB(24, 24, 24);
  if Assigned(pnlFinanceiro) then pnlFinanceiro.Color := RGB(24, 24, 24);
  // Ajustes de fonte
  Font.Name := 'Segoe UI';
  Font.Color := clWhite;
  // Texto status
  if StatusBar1.Panels.Count = 0 then
    StatusBar1.Panels.Add;
  if StatusBar1.Panels.Count = 1 then
    StatusBar1.Panels.Add; // segundo painel para data/hora
  StatusBar1.Panels[0].Text := 'Sistema de Gestão - Usuário: Admin';
  StatusBar1.Panels[0].Width := 320;
  StatusBar1.Panels[1].Width := 200;

  // Timer para data/hora
  if not Assigned(TimerClock) then
    TimerClock := TTimer.Create(Self);
  TimerClock.Interval := 1000;
  TimerClock.Enabled := True;
  TimerClock.OnTimer := TimerClockTimer;

  // Carregar dashboard
  CarregarDashboard;

  // Ajustar largura inicial dos painéis (data/hora à direita)
  FormResize(Self);

  // Cursor e eventos dos painéis e labels (hover/click)
  if Assigned(pnlClientes) then pnlClientes.Cursor := crHandPoint;
  if Assigned(lblClientes) then begin
    lblClientes.Transparent := True;
    lblClientes.Cursor := crHandPoint;
    lblClientes.OnMouseEnter := pnlClientesMouseEnter;
    lblClientes.OnMouseLeave := pnlClientesMouseLeave;
    lblClientes.OnClick := Clientes1Click;
  end;

  if Assigned(pnlServicos) then pnlServicos.Cursor := crHandPoint;
  if Assigned(lblServicos) then begin
    lblServicos.Transparent := True;
    lblServicos.Cursor := crHandPoint;
    lblServicos.OnMouseEnter := pnlServicosMouseEnter;
    lblServicos.OnMouseLeave := pnlServicosMouseLeave;
    lblServicos.OnClick := Servios1Click;
  end;

  if Assigned(pnlFuncionarios) then pnlFuncionarios.Cursor := crHandPoint;
  if Assigned(lblFuncionarios) then begin
    lblFuncionarios.Transparent := True;
    lblFuncionarios.Cursor := crHandPoint;
    lblFuncionarios.OnMouseEnter := pnlFuncionariosMouseEnter;
    lblFuncionarios.OnMouseLeave := pnlFuncionariosMouseLeave;
    lblFuncionarios.OnClick := Funcionrios1Click;
  end;

  if Assigned(pnlFinanceiro) then pnlFinanceiro.Cursor := crHandPoint;
  if Assigned(lblFinanceiro) then begin
    lblFinanceiro.Transparent := True;
    lblFinanceiro.Cursor := crHandPoint;
    lblFinanceiro.OnMouseEnter := pnlFinanceiroMouseEnter;
    lblFinanceiro.OnMouseLeave := pnlFinanceiroMouseLeave;
    lblFinanceiro.OnClick := Receitas1Click;
  end;
end;

procedure TF_Principal.pnlClientesMouseEnter(Sender: TObject);
begin
  pnlClientes.Color := TColor($203848FF);
end;

procedure TF_Principal.pnlClientesMouseLeave(Sender: TObject);
begin
  pnlClientes.Color := RGB(24, 24, 24);
end;

procedure TF_Principal.pnlServicosMouseEnter(Sender: TObject);
begin
  pnlServicos.Color := TColor($203848FF);
end;

procedure TF_Principal.pnlServicosMouseLeave(Sender: TObject);
begin
  pnlServicos.Color := RGB(24, 24, 24);
end;

procedure TF_Principal.pnlFuncionariosMouseEnter(Sender: TObject);
begin
  pnlFuncionarios.Color := TColor($203848FF);
end;

procedure TF_Principal.pnlFuncionariosMouseLeave(Sender: TObject);
begin
  pnlFuncionarios.Color := RGB(24, 24, 24);
end;

procedure TF_Principal.pnlFinanceiroMouseEnter(Sender: TObject);
begin
  pnlFinanceiro.Color := TColor($203848FF);
end;

procedure TF_Principal.pnlFinanceiroMouseLeave(Sender: TObject);
begin
  pnlFinanceiro.Color := RGB(24, 24, 24);
end;

procedure TF_Principal.TimerClockTimer(Sender: TObject);
begin
  if StatusBar1.Panels.Count >= 2 then
    StatusBar1.Panels[1].Text := FormatDateTime('dddd, dd/mm/yyyy hh:nn:ss', Now);
end;

procedure TF_Principal.FormResize(Sender: TObject);
var
  total: Integer;
begin
  total := StatusBar1.Width;
  if StatusBar1.Panels.Count >= 2 then
  begin
    StatusBar1.Panels[1].Width := 200;
    StatusBar1.Panels[0].Width := total - 200;
  end;
end;

procedure TF_Principal.Clientes1Click(Sender: TObject);
begin
  if not Assigned(F_Clientes) then
    F_Clientes := TfrmClientes.Create(Self);
  F_Clientes.Show;
end;

procedure TF_Principal.Servios1Click(Sender: TObject);
begin
  if not Assigned(F_Servicos) then
    F_Servicos := TfrmServicos.Create(Self);
  F_Servicos.Show;
end;

procedure TF_Principal.Funcionrios1Click(Sender: TObject);
begin
  if not Assigned(F_Funcionarios) then
    F_Funcionarios := TfrmFuncionarios.Create(Self);
  F_Funcionarios.Show;
end;

procedure TF_Principal.Receitas1Click(Sender: TObject);
begin
  if not Assigned(F_Financeiro) then
    F_Financeiro := TfrmFinanceiro.Create(Self);
  F_Financeiro.Show;
end;

procedure TF_Principal.Despesas1Click(Sender: TObject);
begin
  if not Assigned(F_Financeiro) then
    F_Financeiro := TfrmFinanceiro.Create(Self);
  F_Financeiro.Show;
end;

procedure TF_Principal.Relatrios1Click(Sender: TObject);
begin
  ShowMessage('Módulo de Relatórios em desenvolvimento...');
end;

procedure TF_Principal.Sobre1Click(Sender: TObject);
begin
  ShowMessage('Sistema de Gestão v1.0' + #13#10 + 
              'Desenvolvido em Delphi XE' + #13#10 + 
              'Banco de Dados: PostgreSQL' + #13#10 + 
              'Componentes: Nativos (ADO)');
end;

procedure TF_Principal.Sair1Click(Sender: TObject);
begin
  if MessageDlg('Deseja realmente sair do sistema?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    Application.Terminate;
end;

procedure TF_Principal.CarregarDashboard;
var
  ReceitasTotal, DespesasTotal, ReceitaMes: Currency;
  QtdReceitas, QtdDespesas: Integer;
  Saldo: Currency;
  MesAtual: string;
begin
  try
    // Simular dados do dashboard (em produção, viria do banco de dados)
    ReceitasTotal := 15000.00;
    DespesasTotal := 8500.00;
    ReceitaMes := 12000.00;
    QtdReceitas := 25;
    QtdDespesas := 18;
    Saldo := ReceitasTotal - DespesasTotal;
    
    // Obter mês atual
    MesAtual := FormatDateTime('mmmm "de" yyyy', Now);
    
    // Atualizar labels do dashboard
    if Assigned(lblReceitasValor) then
      lblReceitasValor.Caption := Format('R$ %s', [FormatFloat('#,##0.00', ReceitasTotal)]);
    
    if Assigned(lblReceitasQtd) then
      lblReceitasQtd.Caption := Format('%d contas pendentes', [QtdReceitas]);
    
    if Assigned(lblDespesasValor) then
      lblDespesasValor.Caption := Format('R$ %s', [FormatFloat('#,##0.00', DespesasTotal)]);
    
    if Assigned(lblDespesasQtd) then
      lblDespesasQtd.Caption := Format('%d contas pendentes', [QtdDespesas]);
    
    if Assigned(lblReceitaMesValor) then
      lblReceitaMesValor.Caption := Format('R$ %s', [FormatFloat('#,##0.00', ReceitaMes)]);
    
    if Assigned(lblReceitaMesPeriodo) then
      lblReceitaMesPeriodo.Caption := MesAtual;
    
    if Assigned(lblResumoSaldo) then
      lblResumoSaldo.Caption := Format('Saldo: R$ %s', [FormatFloat('#,##0.00', Saldo)]);
    
    if Assigned(lblResumoStatus) then
    begin
      if Saldo >= 0 then
      begin
        lblResumoStatus.Caption := 'Status: Positivo';
        lblResumoStatus.Font.Color := clLime;
      end
      else
      begin
        lblResumoStatus.Caption := 'Status: Negativo';
        lblResumoStatus.Font.Color := clRed;
      end;
    end;
    
  except
    on E: Exception do
    begin
      // Em caso de erro, mostrar valores zerados
      if Assigned(lblReceitasValor) then lblReceitasValor.Caption := 'R$ 0,00';
      if Assigned(lblReceitasQtd) then lblReceitasQtd.Caption := '0 contas pendentes';
      if Assigned(lblDespesasValor) then lblDespesasValor.Caption := 'R$ 0,00';
      if Assigned(lblDespesasQtd) then lblDespesasQtd.Caption := '0 contas pendentes';
      if Assigned(lblReceitaMesValor) then lblReceitaMesValor.Caption := 'R$ 0,00';
      if Assigned(lblReceitaMesPeriodo) then lblReceitaMesPeriodo.Caption := FormatDateTime('mmmm "de" yyyy', Now);
      if Assigned(lblResumoSaldo) then lblResumoSaldo.Caption := 'Saldo: R$ 0,00';
      if Assigned(lblResumoStatus) then
      begin
        lblResumoStatus.Caption := 'Status: Indefinido';
        lblResumoStatus.Font.Color := clYellow;
      end;
    end;
  end;
end;

end.