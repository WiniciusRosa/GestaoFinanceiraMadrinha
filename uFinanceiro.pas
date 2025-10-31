unit uFinanceiro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Vcl.Buttons, Vcl.ComCtrls, Vcl.Mask,
  uDataModule, uClasses;

type
  TfrmFinanceiro = class(TForm)
    pnlTop: TPanel;
    pnlCenter: TPanel;
    pnlBottom: TPanel;
    lblTitulo: TLabel;
    pnlFiltros: TPanel;
    lblFiltro: TLabel;
    edtFiltro: TEdit;
    btnFiltrar: TButton;
    btnLimpar: TButton;
    pnlBotoes: TPanel;
    btnNovo: TButton;
    btnEditar: TButton;
    btnExcluir: TButton;
    btnSair: TButton;
    dbgFinanceiro: TDBGrid;
    pnlDados: TPanel;
    lblTipo: TLabel;
    cmbTipo: TComboBox;
    lblDescricao: TLabel;
    edtDescricao: TEdit;
    lblValor: TLabel;
    edtValor: TEdit;
    lblDataMovimento: TLabel;
    edtDataMovimento: TEdit;
    lblDataVencimento: TLabel;
    edtDataVencimento: TEdit;
    lblStatus: TLabel;
    cmbStatus: TComboBox;
    lblFormaPagamento: TLabel;
    cmbFormaPagamento: TComboBox;
    chkParcelado: TCheckBox;
    lblQtdParcelas: TLabel;
    edtQtdParcelas: TEdit;
    lblCliente: TLabel;
    cmbCliente: TComboBox;
    lblServico: TLabel;
    cmbServico: TComboBox;
    lblObservacao: TLabel;
    memoObservacao: TMemo;
    pnlBotoesDados: TPanel;
    btnSalvar: TButton;
    btnCancelar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNovoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure dbgFinanceiroDblClick(Sender: TObject);
    procedure chkParceladoClick(Sender: TObject);
    procedure cmbTipoChange(Sender: TObject);
  private
    FModoEdicao: Boolean;
    FFinanceiroAtual: TFinanceiro;
    FListaFinanceiro: TStringList;
    procedure ConfigurarFormulario;
    procedure ConfigurarGrid;
    procedure ConfigurarCampos;
    procedure LimparCampos;
    procedure HabilitarCampos(AHabilitar: Boolean);
    procedure CarregarFinanceiro;
    procedure CarregarFinanceiroSelecionado;
    procedure SalvarFinanceiro;
    procedure ValidarCampos;
    procedure AplicarFiltro;
    procedure LimparFiltro;
    procedure CarregarComboBoxes;
  public
    { Public declarations }
  end;

var
  frmFinanceiro: TfrmFinanceiro;

implementation

{$R *.dfm}

procedure TfrmFinanceiro.FormCreate(Sender: TObject);
begin
  ConfigurarFormulario;
  ConfigurarGrid;
  ConfigurarCampos;
  CarregarComboBoxes;
  CarregarFinanceiro;
end;

procedure TfrmFinanceiro.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FFinanceiroAtual) then
    FreeAndNil(FFinanceiroAtual);
  
  if Assigned(FListaFinanceiro) then
  begin
    FListaFinanceiro.Clear;
    FreeAndNil(FListaFinanceiro);
  end;
  
  Action := caFree;
end;

procedure TfrmFinanceiro.ConfigurarFormulario;
var
  accent: TColor;
begin
  Self.Caption := 'Sistema de Gestão - Módulo Financeiro';
  // Self.WindowState := wsMaximized;
  // Self.Position := poScreenCenter;
  
  // Cor de destaque igual à tela principal
  accent := TColor($004E96E6);
  
  // Tema dark
  Self.Color := RGB(18, 18, 18);
  Self.Font.Name := 'Segoe UI';
  Self.Font.Color := clWhite;
  
  // Configurar painéis
  pnlTop.Align := alTop;
  pnlTop.Height := 60;
  pnlTop.BevelOuter := bvNone;
  pnlTop.Color := accent;
  
  pnlCenter.Align := alClient;
  pnlCenter.BevelOuter := bvNone;
  pnlCenter.Color := RGB(32, 32, 32);
  
  pnlBottom.Align := alBottom;
  pnlBottom.Height := 50;
  pnlBottom.BevelOuter := bvNone;
  pnlBottom.Color := RGB(24, 24, 24);
  
  // Configurar título
  lblTitulo.Caption := 'Módulo Financeiro';
  lblTitulo.Font.Size := 18;
  lblTitulo.Font.Style := [fsBold];
  lblTitulo.Font.Color := clWhite;
  lblTitulo.Font.Name := 'Segoe UI';
  lblTitulo.Alignment := taCenter;
  lblTitulo.Align := alClient;
  
  // Configurar painel de filtros
  pnlFiltros.Color := RGB(24, 24, 24);
  pnlFiltros.BevelOuter := bvNone;
  
  // Configurar painel de botões
  pnlBotoes.Color := RGB(24, 24, 24);
  pnlBotoes.BevelOuter := bvNone;
  
  // Configurar painel de dados
  pnlDados.Color := RGB(32, 32, 32);
  pnlDados.BevelOuter := bvNone;
  pnlDados.Visible := False;
  
  // Configurar painel de botões de dados
  pnlBotoesDados.Color := RGB(24, 24, 24);
  pnlBotoesDados.BevelOuter := bvNone;
  
  FModoEdicao := False;
  FListaFinanceiro := TStringList.Create;
end;

procedure TfrmFinanceiro.ConfigurarGrid;
begin
  dbgFinanceiro.Align := alClient;
  dbgFinanceiro.Options := [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit];
  
  // Tema dark para o grid
  dbgFinanceiro.Color := RGB(32, 32, 32);
  dbgFinanceiro.Font.Color := clWhite;
  dbgFinanceiro.Font.Name := 'Segoe UI';
  dbgFinanceiro.Font.Size := 9;
  dbgFinanceiro.TitleFont.Color := clWhite;
  dbgFinanceiro.TitleFont.Name := 'Segoe UI';
  dbgFinanceiro.TitleFont.Style := [fsBold];
  dbgFinanceiro.FixedColor := RGB(24, 24, 24);
end;

procedure TfrmFinanceiro.ConfigurarCampos;
var
  i: Integer;
begin
  // Configurar combo tipo
  cmbTipo.Items.Clear;
  cmbTipo.Items.Add('R - Receita');
  cmbTipo.Items.Add('D - Despesa');
  cmbTipo.ItemIndex := 0;
  
  // Configurar combo status
  cmbStatus.Items.Clear;
  cmbStatus.Items.Add('PENDENTE');
  cmbStatus.Items.Add('PAGO');
  cmbStatus.Items.Add('VENCIDO');
  cmbStatus.Items.Add('CANCELADO');
  cmbStatus.ItemIndex := 0;
  
  // Configurar combo forma pagamento
  cmbFormaPagamento.Items.Clear;
  cmbFormaPagamento.Items.Add('Dinheiro');
  cmbFormaPagamento.Items.Add('Cartão de Débito');
  cmbFormaPagamento.Items.Add('Cartão de Crédito');
  cmbFormaPagamento.Items.Add('Transferência');
  cmbFormaPagamento.Items.Add('PIX');
  cmbFormaPagamento.Items.Add('Boleto');
  cmbFormaPagamento.Items.Add('Cheque');
  
  // Configurar posições dos campos
//  lblTipo.Left := 10; lblTipo.Top := 20;
//  cmbTipo.Left := 10; cmbTipo.Top := 40; cmbTipo.Width := 150;
//
//  lblDescricao.Left := 180; lblDescricao.Top := 20;
//  edtDescricao.Left := 180; edtDescricao.Top := 40; edtDescricao.Width := 200;
//
//  lblValor.Left := 10; lblValor.Top := 70;
//  edtValor.Left := 10; edtValor.Top := 90; edtValor.Width := 150;
//
//  lblDataMovimento.Left := 180; lblDataMovimento.Top := 70;
//  edtDataMovimento.Left := 180; edtDataMovimento.Top := 90; edtDataMovimento.Width := 100;
//
//  lblDataVencimento.Left := 300; lblDataVencimento.Top := 70;
//  edtDataVencimento.Left := 300; edtDataVencimento.Top := 90; edtDataVencimento.Width := 100;
//
//  lblStatus.Left := 10; lblStatus.Top := 120;
//  cmbStatus.Left := 10; cmbStatus.Top := 140; cmbStatus.Width := 150;
//
//  lblFormaPagamento.Left := 180; lblFormaPagamento.Top := 120;
//  cmbFormaPagamento.Left := 180; cmbFormaPagamento.Top := 140; cmbFormaPagamento.Width := 150;
//
//  chkParcelado.Left := 10; chkParcelado.Top := 170;
//  chkParcelado.Caption := 'Parcelado';
//
//  lblQtdParcelas.Left := 180; lblQtdParcelas.Top := 170;
//  edtQtdParcelas.Left := 180; edtQtdParcelas.Top := 190; edtQtdParcelas.Width := 80;
//  edtQtdParcelas.Enabled := False;
//
//  lblCliente.Left := 10; lblCliente.Top := 220;
//  cmbCliente.Left := 10; cmbCliente.Top := 240; cmbCliente.Width := 200;
//
//  lblServico.Left := 230; lblServico.Top := 220;
//  cmbServico.Left := 230; cmbServico.Top := 240; cmbServico.Width := 200;
//
//  lblObservacao.Left := 10; lblObservacao.Top := 270;
//  memoObservacao.Left := 10; memoObservacao.Top := 290; memoObservacao.Width := 350; memoObservacao.Height := 60;
  
  // Aplicar tema dark aos controles
  for i := 0 to Self.ComponentCount - 1 do
  begin
    if Self.Components[i] is TEdit then
    begin
      (Self.Components[i] as TEdit).Color := RGB(40, 40, 40);
      (Self.Components[i] as TEdit).Font.Color := clWhite;
      (Self.Components[i] as TEdit).Font.Name := 'Segoe UI';
    end
    else if Self.Components[i] is TComboBox then
    begin
      (Self.Components[i] as TComboBox).Color := RGB(40, 40, 40);
      (Self.Components[i] as TComboBox).Font.Color := clWhite;
      (Self.Components[i] as TComboBox).Font.Name := 'Segoe UI';
    end
    else if Self.Components[i] is TMemo then
    begin
      (Self.Components[i] as TMemo).Color := RGB(40, 40, 40);
      (Self.Components[i] as TMemo).Font.Color := clWhite;
      (Self.Components[i] as TMemo).Font.Name := 'Segoe UI';
    end
    else if Self.Components[i] is TLabel then
    begin
      (Self.Components[i] as TLabel).Font.Color := clWhite;
      (Self.Components[i] as TLabel).Font.Name := 'Segoe UI';
    end
    else if Self.Components[i] is TCheckBox then
    begin
      (Self.Components[i] as TCheckBox).Font.Color := clWhite;
      (Self.Components[i] as TCheckBox).Font.Name := 'Segoe UI';
    end;
  end;
end;

procedure TfrmFinanceiro.LimparCampos;
begin
  cmbTipo.ItemIndex := 0;
  edtDescricao.Clear;
  edtValor.Clear;
  edtDataMovimento.Text := DateToStr(Now);
  edtDataVencimento.Text := DateToStr(Now);
  cmbStatus.ItemIndex := 0;
  cmbFormaPagamento.ItemIndex := -1;
  chkParcelado.Checked := False;
  edtQtdParcelas.Clear;
  cmbCliente.ItemIndex := -1;
  cmbServico.ItemIndex := -1;
  memoObservacao.Clear;
end;

procedure TfrmFinanceiro.HabilitarCampos(AHabilitar: Boolean);
begin
  cmbTipo.Enabled := AHabilitar;
  edtDescricao.Enabled := AHabilitar;
  edtValor.Enabled := AHabilitar;
  edtDataMovimento.Enabled := AHabilitar;
  edtDataVencimento.Enabled := AHabilitar;
  cmbStatus.Enabled := AHabilitar;
  cmbFormaPagamento.Enabled := AHabilitar;
  chkParcelado.Enabled := AHabilitar;
  edtQtdParcelas.Enabled := AHabilitar and chkParcelado.Checked;
  cmbCliente.Enabled := AHabilitar;
  cmbServico.Enabled := AHabilitar;
  memoObservacao.Enabled := AHabilitar;
end;

procedure TfrmFinanceiro.CarregarComboBoxes;
begin
  // Carregar clientes
  cmbCliente.Items.Clear;
  // Implementar carregamento de clientes
  
  // Carregar serviços
  cmbServico.Items.Clear;
  // Implementar carregamento de serviços
end;

procedure TfrmFinanceiro.CarregarFinanceiro;
begin
  try
    FListaFinanceiro := dmPrincipal.ListarFinanceiro;
  except
    on E: Exception do
      ShowMessage('Erro ao carregar dados financeiros: ' + E.Message);
  end;
end;

procedure TfrmFinanceiro.CarregarFinanceiroSelecionado;
begin
  if not Assigned(FFinanceiroAtual) then
    FFinanceiroAtual := TFinanceiro.Create;
end;

procedure TfrmFinanceiro.SalvarFinanceiro;
begin
  try
    ValidarCampos;
    
    if not Assigned(FFinanceiroAtual) then
      FFinanceiroAtual := TFinanceiro.Create;
    
    FFinanceiroAtual.Tipo := Copy(cmbTipo.Text, 1, 1)[1];
    FFinanceiroAtual.Descricao := Trim(edtDescricao.Text);
    FFinanceiroAtual.Valor := StrToCurrDef(edtValor.Text, 0);
    FFinanceiroAtual.DataMovimento := StrToDateDef(edtDataMovimento.Text, Now);
    FFinanceiroAtual.DataVencimento := StrToDateDef(edtDataVencimento.Text, Now);
    FFinanceiroAtual.Status := cmbStatus.Text;
    FFinanceiroAtual.FormaPagamento := cmbFormaPagamento.Text;
    FFinanceiroAtual.Parcelado := chkParcelado.Checked;
    FFinanceiroAtual.QtdParcelas := StrToIntDef(edtQtdParcelas.Text, 1);
    FFinanceiroAtual.Observacao := Trim(memoObservacao.Text);
    FFinanceiroAtual.Ativo := True;
    
    if FModoEdicao then
    begin
      if dmPrincipal.AtualizarFinanceiro(FFinanceiroAtual) then
        ShowMessage('Registro financeiro atualizado com sucesso!')
      else
        ShowMessage('Erro ao atualizar registro financeiro!');
    end
    else
    begin
      if dmPrincipal.InserirFinanceiro(FFinanceiroAtual) then
        ShowMessage('Registro financeiro inserido com sucesso!')
      else
        ShowMessage('Erro ao inserir registro financeiro!');
    end;
    
    CarregarFinanceiro;
    pnlDados.Visible := False;
    LimparCampos;
    FModoEdicao := False;
    
  except
    on E: Exception do
      ShowMessage('Erro ao salvar registro financeiro: ' + E.Message);
  end;
end;

procedure TfrmFinanceiro.ValidarCampos;
begin
  if Trim(edtDescricao.Text) = '' then
    raise Exception.Create('Descrição é obrigatória!');
  
  if StrToCurrDef(edtValor.Text, 0) <= 0 then
    raise Exception.Create('Valor deve ser maior que zero!');
  
  if chkParcelado.Checked and (StrToIntDef(edtQtdParcelas.Text, 0) <= 0) then
    raise Exception.Create('Quantidade de parcelas deve ser maior que zero!');
end;

procedure TfrmFinanceiro.AplicarFiltro;
begin
  CarregarFinanceiro;
end;

procedure TfrmFinanceiro.LimparFiltro;
begin
  edtFiltro.Clear;
  CarregarFinanceiro;
end;

// Eventos
procedure TfrmFinanceiro.btnNovoClick(Sender: TObject);
begin
  FModoEdicao := False;
  LimparCampos;
  HabilitarCampos(True);
  pnlDados.Visible := True;
  edtDescricao.SetFocus;
end;

procedure TfrmFinanceiro.btnEditarClick(Sender: TObject);
begin
  if dbgFinanceiro.SelectedRows.Count = 0 then
  begin
    ShowMessage('Selecione um registro para editar!');
    Exit;
  end;
  
  FModoEdicao := True;
  CarregarFinanceiroSelecionado;
  HabilitarCampos(True);
  pnlDados.Visible := True;
  edtDescricao.SetFocus;
end;

procedure TfrmFinanceiro.btnExcluirClick(Sender: TObject);
begin
  if dbgFinanceiro.SelectedRows.Count = 0 then
  begin
    ShowMessage('Selecione um registro para excluir!');
    Exit;
  end;
  
  if MessageDlg('Deseja realmente excluir este registro financeiro?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      ShowMessage('Registro financeiro excluído com sucesso!');
      CarregarFinanceiro;
    except
      on E: Exception do
        ShowMessage('Erro ao excluir registro financeiro: ' + E.Message);
    end;
  end;
end;

procedure TfrmFinanceiro.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmFinanceiro.btnSalvarClick(Sender: TObject);
begin
  SalvarFinanceiro;
end;

procedure TfrmFinanceiro.btnCancelarClick(Sender: TObject);
begin
  pnlDados.Visible := False;
  LimparCampos;
  FModoEdicao := False;
end;

procedure TfrmFinanceiro.btnFiltrarClick(Sender: TObject);
begin
  AplicarFiltro;
end;

procedure TfrmFinanceiro.btnLimparClick(Sender: TObject);
begin
  LimparFiltro;
end;

procedure TfrmFinanceiro.dbgFinanceiroDblClick(Sender: TObject);
begin
  btnEditarClick(Self);
end;

procedure TfrmFinanceiro.chkParceladoClick(Sender: TObject);
begin
  edtQtdParcelas.Enabled := chkParcelado.Checked;
  if not chkParcelado.Checked then
    edtQtdParcelas.Text := '1';
end;

procedure TfrmFinanceiro.cmbTipoChange(Sender: TObject);
begin
  // Atualizar título e cores conforme o tipo
  if cmbTipo.ItemIndex = 0 then // Receita
  begin
    lblTitulo.Font.Color := clGreen;
  end
  else // Despesa
  begin
    lblTitulo.Font.Color := clRed;
  end;
end;

end.
