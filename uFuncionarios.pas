unit uFuncionarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Vcl.Buttons, Vcl.ComCtrls, Vcl.Mask,
  uDataModule, uClasses;

type
  TfrmFuncionarios = class(TForm)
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
    dbgFuncionarios: TDBGrid;
    pnlDados: TPanel;
    ScrollBox1: TScrollBox;
    pnlIdentificacao: TPanel;
    pnlDocumentos: TPanel;
    pnlContrato: TPanel;
    pnlCargo: TPanel;
    pnlBeneficios: TPanel;
    pnlContatos: TPanel;
    pnlEndereco: TPanel;
    lblNome: TLabel;
    edtNome: TEdit;
    lblCpf: TLabel;
    edtCpf: TEdit;
    lblDataNascimento: TLabel;
    edtDataNascimento: TEdit;
    lblSexo: TLabel;
    cmbSexo: TComboBox;
    lblCargo: TLabel;
    edtCargo: TEdit;
    lblSetor: TLabel;
    edtSetor: TEdit;
    lblSalarioBase: TLabel;
    edtSalarioBase: TEdit;
    lblDataAdmissao: TLabel;
    edtDataAdmissao: TEdit;
    lblEstadoCivil: TLabel;
    cmbEstadoCivil: TComboBox;
    lblRgNumero: TLabel;
    edtRgNumero: TEdit;
    lblRgOrgao: TLabel;
    edtRgOrgao: TEdit;
    lblCtpsNumero: TLabel;
    edtCtpsNumero: TEdit;
    lblCtpsSerie: TLabel;
    edtCtpsSerie: TEdit;
    lblPisNis: TLabel;
    edtPisNis: TEdit;
    lblCnhNumero: TLabel;
    edtCnhNumero: TEdit;
    lblCnhCategoria: TLabel;
    edtCnhCategoria: TEdit;
    lblCnhValidade: TLabel;
    edtCnhValidade: TEdit;
    lblRegimeContrato: TLabel;
    cmbRegimeContrato: TComboBox;
    lblDataDemissao: TLabel;
    edtDataDemissao: TEdit;
    lblCargaHoraria: TLabel;
    edtCargaHoraria: TEdit;
    lblRecebeVt: TLabel;
    cmbRecebeVt: TComboBox;
    lblRecebeVr: TLabel;
    cmbRecebeVr: TComboBox;
    lblRecebePlSaude: TLabel;
    cmbRecebePlSaude: TComboBox;
    lblEmail: TLabel;
    edtEmail: TEdit;
    lblTelefone: TLabel;
    edtTelefone: TEdit;
    lblEndereco: TLabel;
    edtEndereco: TEdit;
    lblNumero: TLabel;
    edtNumero: TEdit;
    lblComplemento: TLabel;
    edtComplemento: TEdit;
    lblBairro: TLabel;
    edtBairro: TEdit;
    lblCidade: TLabel;
    edtCidade: TEdit;
    lblUF: TLabel;
    cmbUF: TComboBox;
    lblCEP: TLabel;
    edtCEP: TEdit;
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
    procedure dbgFuncionariosDblClick(Sender: TObject);
  private
    FModoEdicao: Boolean;
    FFuncionarioAtual: TFuncionario;
    FListaFuncionarios: TStringList;
    procedure ConfigurarFormulario;
    procedure ConfigurarGrid;
    procedure ConfigurarCampos;
    procedure LimparCampos;
    procedure HabilitarCampos(AHabilitar: Boolean);
    procedure CarregarFuncionarios;
    procedure CarregarFuncionarioSelecionado;
    procedure SalvarFuncionario;
    procedure ValidarCampos;
    procedure AplicarFiltro;
    procedure LimparFiltro;
  public
    { Public declarations }
  end;

var
  frmFuncionarios: TfrmFuncionarios;

implementation

{$R *.dfm}

procedure TfrmFuncionarios.FormCreate(Sender: TObject);
begin
  ConfigurarFormulario;
  ConfigurarGrid;
  ConfigurarCampos;
  CarregarFuncionarios;
end;

procedure TfrmFuncionarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FFuncionarioAtual) then
    FreeAndNil(FFuncionarioAtual);
  
  if Assigned(FListaFuncionarios) then
  begin
    FListaFuncionarios.Clear;
    FreeAndNil(FListaFuncionarios);
  end;
  
  Action := caFree;
end;

procedure TfrmFuncionarios.ConfigurarFormulario;
var
  accent: TColor;
begin
  Self.Caption := 'Sistema de Gestão - Cadastro de Funcionários';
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
  lblTitulo.Caption := 'Cadastro de Funcionários';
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
  FListaFuncionarios := TStringList.Create;
end;

procedure TfrmFuncionarios.ConfigurarGrid;
begin
  dbgFuncionarios.Align := alClient;
  dbgFuncionarios.Options := [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit];
  
  // Tema dark para o grid
  dbgFuncionarios.Color := RGB(32, 32, 32);
  dbgFuncionarios.Font.Color := clWhite;
  dbgFuncionarios.Font.Name := 'Segoe UI';
  dbgFuncionarios.Font.Size := 9;
  dbgFuncionarios.TitleFont.Color := clWhite;
  dbgFuncionarios.TitleFont.Name := 'Segoe UI';
  dbgFuncionarios.TitleFont.Style := [fsBold];
  dbgFuncionarios.FixedColor := RGB(24, 24, 24);
end;

procedure TfrmFuncionarios.ConfigurarCampos;
var
  i: Integer;
begin
  // Configurar combo sexo
  cmbSexo.Items.Clear;
  cmbSexo.Items.Add('M - Masculino');
  cmbSexo.Items.Add('F - Feminino');
  cmbSexo.Items.Add('N - Não informado');
  cmbSexo.ItemIndex := 0;
  
  // Configurar combo estado civil
  cmbEstadoCivil.Items.Clear;
  cmbEstadoCivil.Items.Add('Solteiro(a)');
  cmbEstadoCivil.Items.Add('Casado(a)');
  cmbEstadoCivil.Items.Add('Divorciado(a)');
  cmbEstadoCivil.Items.Add('Viúvo(a)');
  cmbEstadoCivil.Items.Add('União Estável');
  cmbEstadoCivil.ItemIndex := 0;
  
  // Configurar combo regime contrato
  cmbRegimeContrato.Items.Clear;
  cmbRegimeContrato.Items.Add('CLT - Consolidação das Leis do Trabalho');
  cmbRegimeContrato.Items.Add('PJ - Pessoa Jurídica');
  cmbRegimeContrato.Items.Add('AUT - Autônomo');
  cmbRegimeContrato.ItemIndex := 0;
  
  // Configurar combo benefícios
  cmbRecebeVt.Items.Clear;
  cmbRecebeVt.Items.Add('S - Sim');
  cmbRecebeVt.Items.Add('N - Não');
  cmbRecebeVt.ItemIndex := 0;
  
  cmbRecebeVr.Items.Clear;
  cmbRecebeVr.Items.Add('S - Sim');
  cmbRecebeVr.Items.Add('N - Não');
  cmbRecebeVr.ItemIndex := 1;
  
  cmbRecebePlSaude.Items.Clear;
  cmbRecebePlSaude.Items.Add('S - Sim');
  cmbRecebePlSaude.Items.Add('N - Não');
  cmbRecebePlSaude.ItemIndex := 1;
  
  // Configurar combo UF
  cmbUF.Items.Clear;
  cmbUF.Items.Add('AC'); cmbUF.Items.Add('AL'); cmbUF.Items.Add('AP');
  cmbUF.Items.Add('AM'); cmbUF.Items.Add('BA'); cmbUF.Items.Add('CE');
  cmbUF.Items.Add('DF'); cmbUF.Items.Add('ES'); cmbUF.Items.Add('GO');
  cmbUF.Items.Add('MA'); cmbUF.Items.Add('MT'); cmbUF.Items.Add('MS');
  cmbUF.Items.Add('MG'); cmbUF.Items.Add('PA'); cmbUF.Items.Add('PB');
  cmbUF.Items.Add('PR'); cmbUF.Items.Add('PE'); cmbUF.Items.Add('PI');
  cmbUF.Items.Add('RJ'); cmbUF.Items.Add('RN'); cmbUF.Items.Add('RS');
  cmbUF.Items.Add('RO'); cmbUF.Items.Add('RR'); cmbUF.Items.Add('SC');
  cmbUF.Items.Add('SP'); cmbUF.Items.Add('SE'); cmbUF.Items.Add('TO');
  
  // Configurar posições dos campos
//  lblNome.Left := 10; lblNome.Top := 20;
//  edtNome.Left := 10; edtNome.Top := 40; edtNome.Width := 300;
//
//  lblCpf.Left := 10; lblCpf.Top := 70;
//  edtCpf.Left := 10; edtCpf.Top := 90; edtCpf.Width := 150;
//
//  lblDataNascimento.Left := 180; lblDataNascimento.Top := 70;
//  edtDataNascimento.Left := 180; edtDataNascimento.Top := 90; edtDataNascimento.Width := 100;
//
//  lblSexo.Left := 10; lblSexo.Top := 120;
//  cmbSexo.Left := 10; cmbSexo.Top := 140; cmbSexo.Width := 150;
//
//  lblCargo.Left := 180; lblCargo.Top := 120;
//  edtCargo.Left := 180; edtCargo.Top := 140; edtCargo.Width := 150;
//
//  lblSetor.Left := 10; lblSetor.Top := 170;
//  edtSetor.Left := 10; edtSetor.Top := 190; edtSetor.Width := 150;
//
//  lblSalarioBase.Left := 180; lblSalarioBase.Top := 170;
//  edtSalarioBase.Left := 180; edtSalarioBase.Top := 190; edtSalarioBase.Width := 150;
//
//  lblDataAdmissao.Left := 10; lblDataAdmissao.Top := 220;
//  edtDataAdmissao.Left := 10; edtDataAdmissao.Top := 240; edtDataAdmissao.Width := 150;
  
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
    else if Self.Components[i] is TLabel then
    begin
      (Self.Components[i] as TLabel).Font.Color := clWhite;
      (Self.Components[i] as TLabel).Font.Name := 'Segoe UI';
    end;
  end;
end;

procedure TfrmFuncionarios.LimparCampos;
begin
  edtNome.Clear;
  edtCpf.Clear;
  edtDataNascimento.Clear;
  cmbSexo.ItemIndex := 0;
  cmbEstadoCivil.ItemIndex := 0;
  edtRgNumero.Clear;
  edtRgOrgao.Clear;
  edtCtpsNumero.Clear;
  edtCtpsSerie.Clear;
  edtPisNis.Clear;
  edtCnhNumero.Clear;
  edtCnhCategoria.Clear;
  edtCnhValidade.Clear;
  cmbRegimeContrato.ItemIndex := 0;
  edtDataAdmissao.Clear;
  edtDataDemissao.Clear;
  edtSalarioBase.Clear;
  edtCargaHoraria.Clear;
  edtSetor.Clear;
  edtCargo.Clear;
  cmbRecebeVt.ItemIndex := 0;
  cmbRecebeVr.ItemIndex := 1;
  cmbRecebePlSaude.ItemIndex := 1;
  edtEmail.Clear;
  edtTelefone.Clear;
  edtEndereco.Clear;
  edtNumero.Clear;
  edtComplemento.Clear;
  edtBairro.Clear;
  edtCidade.Clear;
  cmbUF.ItemIndex := -1;
  edtCEP.Clear;
end;

procedure TfrmFuncionarios.HabilitarCampos(AHabilitar: Boolean);
begin
  edtNome.Enabled := AHabilitar;
  edtCpf.Enabled := AHabilitar;
  edtDataNascimento.Enabled := AHabilitar;
  cmbSexo.Enabled := AHabilitar;
  cmbEstadoCivil.Enabled := AHabilitar;
  edtRgNumero.Enabled := AHabilitar;
  edtRgOrgao.Enabled := AHabilitar;
  edtCtpsNumero.Enabled := AHabilitar;
  edtCtpsSerie.Enabled := AHabilitar;
  edtPisNis.Enabled := AHabilitar;
  edtCnhNumero.Enabled := AHabilitar;
  edtCnhCategoria.Enabled := AHabilitar;
  edtCnhValidade.Enabled := AHabilitar;
  cmbRegimeContrato.Enabled := AHabilitar;
  edtDataAdmissao.Enabled := AHabilitar;
  edtDataDemissao.Enabled := AHabilitar;
  edtSalarioBase.Enabled := AHabilitar;
  edtCargaHoraria.Enabled := AHabilitar;
  edtSetor.Enabled := AHabilitar;
  edtCargo.Enabled := AHabilitar;
  cmbRecebeVt.Enabled := AHabilitar;
  cmbRecebeVr.Enabled := AHabilitar;
  cmbRecebePlSaude.Enabled := AHabilitar;
  edtEmail.Enabled := AHabilitar;
  edtTelefone.Enabled := AHabilitar;
  edtEndereco.Enabled := AHabilitar;
  edtNumero.Enabled := AHabilitar;
  edtComplemento.Enabled := AHabilitar;
  edtBairro.Enabled := AHabilitar;
  edtCidade.Enabled := AHabilitar;
  cmbUF.Enabled := AHabilitar;
  edtCEP.Enabled := AHabilitar;
end;

procedure TfrmFuncionarios.CarregarFuncionarios;
begin
  try
    FListaFuncionarios := dmPrincipal.ListarFuncionarios;
  except
    on E: Exception do
      ShowMessage('Erro ao carregar funcionários: ' + E.Message);
  end;
end;

procedure TfrmFuncionarios.CarregarFuncionarioSelecionado;
begin
  if not Assigned(FFuncionarioAtual) then
    FFuncionarioAtual := TFuncionario.Create;
end;

procedure TfrmFuncionarios.SalvarFuncionario;
begin
  try
    ValidarCampos;
    
    if not Assigned(FFuncionarioAtual) then
      FFuncionarioAtual := TFuncionario.Create;
    
    FFuncionarioAtual.Nome := Trim(edtNome.Text);
    FFuncionarioAtual.Cpf := Trim(edtCpf.Text);
    FFuncionarioAtual.DataNascimento := StrToDateDef(edtDataNascimento.Text, 0);
    FFuncionarioAtual.Sexo := Copy(cmbSexo.Text, 1, 1)[1];
    FFuncionarioAtual.Cargo := Trim(edtCargo.Text);
    FFuncionarioAtual.Setor := Trim(edtSetor.Text);
    FFuncionarioAtual.SalarioBase := StrToCurrDef(edtSalarioBase.Text, 0);
    FFuncionarioAtual.DataAdmissao := StrToDateDef(edtDataAdmissao.Text, Now);
    FFuncionarioAtual.Ativo := True;
    
    if FModoEdicao then
    begin
      if dmPrincipal.AtualizarFuncionario(FFuncionarioAtual) then
        ShowMessage('Funcionário atualizado com sucesso!')
      else
        ShowMessage('Erro ao atualizar funcionário!');
    end
    else
    begin
      if dmPrincipal.InserirFuncionario(FFuncionarioAtual) then
        ShowMessage('Funcionário inserido com sucesso!')
      else
        ShowMessage('Erro ao inserir funcionário!');
    end;
    
    CarregarFuncionarios;
    pnlDados.Visible := False;
    LimparCampos;
    FModoEdicao := False;
    
  except
    on E: Exception do
      ShowMessage('Erro ao salvar funcionário: ' + E.Message);
  end;
end;

procedure TfrmFuncionarios.ValidarCampos;
begin
  if Trim(edtNome.Text) = '' then
    raise Exception.Create('Nome do funcionário é obrigatório!');
  
  if Trim(edtCpf.Text) = '' then
    raise Exception.Create('CPF é obrigatório!');
  
  if Trim(edtCargo.Text) = '' then
    raise Exception.Create('Cargo é obrigatório!');
  
  if StrToCurrDef(edtSalarioBase.Text, 0) <= 0 then
    raise Exception.Create('Salário base deve ser maior que zero!');
end;

procedure TfrmFuncionarios.AplicarFiltro;
begin
  CarregarFuncionarios;
end;

procedure TfrmFuncionarios.LimparFiltro;
begin
  edtFiltro.Clear;
  CarregarFuncionarios;
end;

// Eventos
procedure TfrmFuncionarios.btnNovoClick(Sender: TObject);
begin
  FModoEdicao := False;
  LimparCampos;
  HabilitarCampos(True);
  pnlDados.Visible := True;
  edtNome.SetFocus;
end;

procedure TfrmFuncionarios.btnEditarClick(Sender: TObject);
begin
  if dbgFuncionarios.SelectedRows.Count = 0 then
  begin
    ShowMessage('Selecione um funcionário para editar!');
    Exit;
  end;
  
  FModoEdicao := True;
  CarregarFuncionarioSelecionado;
  HabilitarCampos(True);
  pnlDados.Visible := True;
  edtNome.SetFocus;
end;

procedure TfrmFuncionarios.btnExcluirClick(Sender: TObject);
begin
  if dbgFuncionarios.SelectedRows.Count = 0 then
  begin
    ShowMessage('Selecione um funcionário para excluir!');
    Exit;
  end;
  
  if MessageDlg('Deseja realmente excluir este funcionário?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    try
      ShowMessage('Funcionário excluído com sucesso!');
      CarregarFuncionarios;
    except
      on E: Exception do
        ShowMessage('Erro ao excluir funcionário: ' + E.Message);
    end;
  end;
end;

procedure TfrmFuncionarios.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmFuncionarios.btnSalvarClick(Sender: TObject);
begin
  SalvarFuncionario;
end;

procedure TfrmFuncionarios.btnCancelarClick(Sender: TObject);
begin
  pnlDados.Visible := False;
  LimparCampos;
  FModoEdicao := False;
end;

procedure TfrmFuncionarios.btnFiltrarClick(Sender: TObject);
begin
  AplicarFiltro;
end;

procedure TfrmFuncionarios.btnLimparClick(Sender: TObject);
begin
  LimparFiltro;
end;

procedure TfrmFuncionarios.dbgFuncionariosDblClick(Sender: TObject);
begin
  btnEditarClick(Self);
end;

end.
