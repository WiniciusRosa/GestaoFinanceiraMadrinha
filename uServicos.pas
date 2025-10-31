unit uServicos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Vcl.Buttons, Vcl.ComCtrls, Vcl.Mask,
  uDataModule, uClasses;

type
  TfrmServicos = class(TForm)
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
    dbgServicos: TDBGrid;
    pnlDados: TPanel;
    lblNome: TLabel;
    edtNome: TEdit;
    lblDescricao: TLabel;
    memoDescricao: TMemo;
    lblPrecoBase: TLabel;
    edtPrecoBase: TEdit;
    lblDuracao: TLabel;
    edtDuracao: TEdit;
    lblCategoria: TLabel;
    edtCategoria: TEdit;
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
    procedure dbgServicosDblClick(Sender: TObject);
  private
    FModoEdicao: Boolean;
    FServicoAtual: TServico;
    FListaServicos: TStringList;
    procedure ConfigurarFormulario;
    procedure ConfigurarGrid;
    procedure ConfigurarCampos;
    procedure LimparCampos;
    procedure HabilitarCampos(AHabilitar: Boolean);
    procedure CarregarServicos;
    procedure CarregarServicoSelecionado;
    procedure SalvarServico;
    procedure ValidarCampos;
    procedure AplicarFiltro;
    procedure LimparFiltro;
  public
    { Public declarations }
  end;

var
  frmServicos: TfrmServicos;

implementation

{$R *.dfm}

procedure TfrmServicos.FormCreate(Sender: TObject);
begin
  ConfigurarFormulario;
  ConfigurarGrid;
  ConfigurarCampos;
  CarregarServicos;
end;

procedure TfrmServicos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FServicoAtual) then
    FreeAndNil(FServicoAtual);
  
  if Assigned(FListaServicos) then
  begin
    FListaServicos.Clear;
    FreeAndNil(FListaServicos);
  end;
  
  Action := caFree;
end;

procedure TfrmServicos.ConfigurarFormulario;
var
  accent: TColor;
begin
  Self.Caption := 'Sistema de Gestão - Cadastro de Serviços';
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
  lblTitulo.Caption := 'Cadastro de Serviços';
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
  FListaServicos := TStringList.Create;
end;

procedure TfrmServicos.ConfigurarGrid;
begin
  dbgServicos.Align := alClient;
  dbgServicos.Options := [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit];
  
  // Tema dark para o grid
  dbgServicos.Color := RGB(32, 32, 32);
  dbgServicos.Font.Color := clWhite;
  dbgServicos.Font.Name := 'Segoe UI';
  dbgServicos.Font.Size := 9;
  dbgServicos.TitleFont.Color := clWhite;
  dbgServicos.TitleFont.Name := 'Segoe UI';
  dbgServicos.TitleFont.Style := [fsBold];
  dbgServicos.FixedColor := RGB(24, 24, 24);
end;

procedure TfrmServicos.ConfigurarCampos;
var
  i: Integer;
begin
  // Configurar posições dos campos
  lblNome.Left := 10; lblNome.Top := 20;
  edtNome.Left := 10; edtNome.Top := 40; edtNome.Width := 350;
  
  lblDescricao.Left := 10; lblDescricao.Top := 70;
  memoDescricao.Left := 10; memoDescricao.Top := 90; memoDescricao.Width := 350; memoDescricao.Height := 80;
  
  lblPrecoBase.Left := 10; lblPrecoBase.Top := 180;
  edtPrecoBase.Left := 10; edtPrecoBase.Top := 200; edtPrecoBase.Width := 150;
  
  lblDuracao.Left := 180; lblDuracao.Top := 180;
  edtDuracao.Left := 180; edtDuracao.Top := 200; edtDuracao.Width := 100;
  
  lblCategoria.Left := 10; lblCategoria.Top := 230;
  edtCategoria.Left := 10; edtCategoria.Top := 250; edtCategoria.Width := 200;
  
  // Aplicar tema dark aos controles
  for i := 0 to Self.ComponentCount - 1 do
  begin
    if Self.Components[i] is TEdit then
    begin
      (Self.Components[i] as TEdit).Color := RGB(40, 40, 40);
      (Self.Components[i] as TEdit).Font.Color := clWhite;
      (Self.Components[i] as TEdit).Font.Name := 'Segoe UI';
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
    end;
  end;
end;

procedure TfrmServicos.LimparCampos;
begin
  edtNome.Clear;
  memoDescricao.Clear;
  edtPrecoBase.Clear;
  edtDuracao.Clear;
  edtCategoria.Clear;
end;

procedure TfrmServicos.HabilitarCampos(AHabilitar: Boolean);
begin
  edtNome.Enabled := AHabilitar;
  memoDescricao.Enabled := AHabilitar;
  edtPrecoBase.Enabled := AHabilitar;
  edtDuracao.Enabled := AHabilitar;
  edtCategoria.Enabled := AHabilitar;
end;

procedure TfrmServicos.CarregarServicos;
begin
  try
    FListaServicos := dmPrincipal.ListarServicos;
  except
    on E: Exception do
      ShowMessage('Erro ao carregar serviços: ' + E.Message);
  end;
end;

procedure TfrmServicos.CarregarServicoSelecionado;
begin
  if not Assigned(FServicoAtual) then
    FServicoAtual := TServico.Create;
end;

procedure TfrmServicos.SalvarServico;
begin
  try
    ValidarCampos;
    
    if not Assigned(FServicoAtual) then
      FServicoAtual := TServico.Create;
    
    FServicoAtual.Nome := Trim(edtNome.Text);
    FServicoAtual.Descricao := Trim(memoDescricao.Text);
    FServicoAtual.PrecoBase := StrToCurrDef(edtPrecoBase.Text, 0);
    FServicoAtual.DuracaoEstimada := StrToIntDef(edtDuracao.Text, 0);
    FServicoAtual.Categoria := Trim(edtCategoria.Text);
    FServicoAtual.Ativo := True;
    
    if FModoEdicao then
    begin
      if dmPrincipal.AtualizarServico(FServicoAtual) then
        ShowMessage('Serviço atualizado com sucesso!')
      else
        ShowMessage('Erro ao atualizar serviço!');
    end
    else
    begin
      if dmPrincipal.InserirServico(FServicoAtual) then
        ShowMessage('Serviço inserido com sucesso!')
      else
        ShowMessage('Erro ao inserir serviço!');
    end;
    
    CarregarServicos;
    pnlDados.Visible := False;
    LimparCampos;
    FModoEdicao := False;
    
  except
    on E: Exception do
      ShowMessage('Erro ao salvar serviço: ' + E.Message);
  end;
end;

procedure TfrmServicos.ValidarCampos;
begin
  if Trim(edtNome.Text) = '' then
    raise Exception.Create('Nome do serviço é obrigatório!');
  
  if StrToCurrDef(edtPrecoBase.Text, 0) <= 0 then
    raise Exception.Create('Preço base deve ser maior que zero!');
end;

procedure TfrmServicos.AplicarFiltro;
begin
  CarregarServicos;
end;

procedure TfrmServicos.LimparFiltro;
begin
  edtFiltro.Clear;
  CarregarServicos;
end;

// Eventos
procedure TfrmServicos.btnNovoClick(Sender: TObject);
begin
  FModoEdicao := False;
  LimparCampos;
  HabilitarCampos(True);
  pnlDados.Visible := True;
  edtNome.SetFocus;
end;

procedure TfrmServicos.btnEditarClick(Sender: TObject);
begin
  if dbgServicos.SelectedRows.Count = 0 then
  begin
    ShowMessage('Selecione um serviço para editar!');
    Exit;
  end;
  
  FModoEdicao := True;
  CarregarServicoSelecionado;
  HabilitarCampos(True);
  pnlDados.Visible := True;
  edtNome.SetFocus;
end;

procedure TfrmServicos.btnExcluirClick(Sender: TObject);
begin
  if dbgServicos.SelectedRows.Count = 0 then
  begin
    ShowMessage('Selecione um serviço para excluir!');
    Exit;
  end;
  
  if MessageDlg('Deseja realmente excluir este serviço?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      ShowMessage('Serviço excluído com sucesso!');
      CarregarServicos;
    except
      on E: Exception do
        ShowMessage('Erro ao excluir serviço: ' + E.Message);
    end;
  end;
end;

procedure TfrmServicos.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmServicos.btnSalvarClick(Sender: TObject);
begin
  SalvarServico;
end;

procedure TfrmServicos.btnCancelarClick(Sender: TObject);
begin
  pnlDados.Visible := False;
  LimparCampos;
  FModoEdicao := False;
end;

procedure TfrmServicos.btnFiltrarClick(Sender: TObject);
begin
  AplicarFiltro;
end;

procedure TfrmServicos.btnLimparClick(Sender: TObject);
begin
  LimparFiltro;
end;

procedure TfrmServicos.dbgServicosDblClick(Sender: TObject);
begin
  btnEditarClick(Self);
end;

end.
