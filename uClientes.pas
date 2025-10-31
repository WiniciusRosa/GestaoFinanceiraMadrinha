unit uClientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Vcl.Buttons, Vcl.ComCtrls, Vcl.Mask, Vcl.DBCtrls,
  uDataModule, uClasses, Winapi.WinInet, DBXJSON, Wwdbigrd, Wwdbgrid;

type
  TfrmClientes = class(TForm)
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
    btnSair: TButton;
    pnlDados: TPanel;
    lblNome: TLabel;
    edtNome: TEdit;
    lblTipoPessoa: TLabel;
    cmbTipoPessoa: TComboBox;
    lblCpfCnpj: TLabel;
    edtCpfCnpj: TEdit;
    lblEmail: TLabel;
    edtEmail: TEdit;
    lblTelefone: TLabel;
    edtTelefone: TEdit;
    lblCelular: TLabel;
    edtCelular: TEdit;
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
    lblAtivo: TLabel;
    chkAtivo: TDBCheckBox;
    pnlBotoesDados: TPanel;
    btnSalvar: TButton;
    btnCancelar: TButton;
    edtFantasia: TEdit;
    lblFantasia: TLabel;
    dbgClientes: TwwDBGrid;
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
    procedure dbgClientesDblClick(Sender: TObject);
    procedure cmbTipoPessoaChange(Sender: TObject);
    procedure edtCpfCnpjExit(Sender: TObject);
    procedure edtCEPExit(Sender: TObject);
    procedure pnlDadosClick(Sender: TObject);
  private
    FModoEdicao: Boolean;
    FClienteAtual: TClientes;
    FListaClientes: TStringList;
    procedure ConfigurarFormulario;
    procedure ConfigurarGrid;
    procedure ConfigurarColunasGrid;
    procedure ConfigurarCampos;
    procedure LimparCampos;
    procedure HabilitarCampos(AHabilitar: Boolean);
    procedure CarregarClientes;
    procedure CarregarClienteSelecionado;
    procedure SalvarCliente;
    procedure ValidarCampos;
    procedure AplicarFiltro;
    procedure LimparFiltro;
    function ValidarCPFCNPJ(const ACPFCNPJ: string): Boolean;
    procedure BuscarCEP(const ACEP: string);
  public
    { Public declarations }
  end;

var
  frmClientes: TfrmClientes;

implementation

{$R *.dfm}

procedure TfrmClientes.FormCreate(Sender: TObject);
begin
  ConfigurarFormulario;
  ConfigurarGrid;
  ConfigurarCampos;
  CarregarClientes;
end;

procedure TfrmClientes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FClienteAtual) then
    FreeAndNil(FClienteAtual);
  
  if Assigned(FListaClientes) then
  begin
    FListaClientes.Clear;
    FreeAndNil(FListaClientes);
  end;
  
  Action := caFree;
end;

procedure TfrmClientes.ConfigurarFormulario;
var
  accent: TColor;
begin
  Self.Caption := 'Sistema de Gestão - Cadastro de Clientes';
  // Self.WindowState := wsMaximized;
  // Self.Position := poScreenCenter;
  
  // Cor de destaque igual à tela principal
  accent := TColor($004E96E6);
  
  // Tema futurístico
  Self.Color := RGB(10, 10, 20);        // Fundo escuro azulado
  Self.Font.Name := 'Consolas';
  Self.Font.Color := RGB(0, 255, 255);  // Texto ciano
  Self.Font.Style := [fsBold];
  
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
  lblTitulo.Caption := 'Cadastro de Clientes';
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
  FListaClientes := TStringList.Create;
end;

procedure TfrmClientes.ConfigurarGrid;
begin
  // Configurar wwDBGrid
  dbgClientes.Align := alClient;
  dbgClientes.Options := [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit];
  
  // Configurar fonte padrão
  dbgClientes.Font.Name := 'Segoe UI';
  dbgClientes.Font.Size := 9;
  dbgClientes.Font.Color := clBlack;
  dbgClientes.TitleFont.Name := 'Segoe UI';
  dbgClientes.TitleFont.Size := 9;
  dbgClientes.TitleFont.Color := clBlack;
  
  // Configurar colunas após carregar dados
  ConfigurarColunasGrid;
end;

procedure TfrmClientes.ConfigurarColunasGrid;
begin
  // Configuração de colunas removida - wwDBGrid não suporta OnGetText da mesma forma
  // A formatação será feita via SQL ou outros métodos
end;

procedure TfrmClientes.ConfigurarCampos;
var
  i: Integer;
begin
  // Configurar combo tipo pessoa
  cmbTipoPessoa.Items.Clear;
  cmbTipoPessoa.Items.Add('F - Pessoa Física');
  cmbTipoPessoa.Items.Add('J - Pessoa Jurídica');
  cmbTipoPessoa.ItemIndex := 0;
  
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

  // Configurar máscaras
  edtCpfCnpj.MaxLength := 18;
  edtTelefone.MaxLength := 15;
  edtCelular.MaxLength := 15;
  edtCEP.MaxLength := 10;
  
  // Configurar checkbox ativo
  chkAtivo.Checked := True; // Por padrão, cliente ativo
  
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
    end
    else if Self.Components[i] is TDBCheckBox then
    begin
      (Self.Components[i] as TDBCheckBox).Font.Color := clWhite;
      (Self.Components[i] as TDBCheckBox).Font.Name := 'Segoe UI';
    end;
  end;
end;


procedure TfrmClientes.LimparCampos;
begin
  edtNome.Clear;
  cmbTipoPessoa.ItemIndex := 0;
  edtCpfCnpj.Clear;
  edtEmail.Clear;
  edtTelefone.Clear;
  edtCelular.Clear;
  edtEndereco.Clear;
  edtNumero.Clear;
  edtComplemento.Clear;
  edtBairro.Clear;
  edtCidade.Clear;
  cmbUF.ItemIndex := -1;
  edtCEP.Clear;
  chkAtivo.Checked := True; // Por padrão, cliente ativo
end;

procedure TfrmClientes.HabilitarCampos(AHabilitar: Boolean);
begin
  edtNome.Enabled := AHabilitar;
  cmbTipoPessoa.Enabled := AHabilitar;
  edtCpfCnpj.Enabled := AHabilitar;
  edtEmail.Enabled := AHabilitar;
  edtTelefone.Enabled := AHabilitar;
  edtCelular.Enabled := AHabilitar;
  edtEndereco.Enabled := AHabilitar;
  edtNumero.Enabled := AHabilitar;
  edtComplemento.Enabled := AHabilitar;
  edtBairro.Enabled := AHabilitar;
  edtCidade.Enabled := AHabilitar;
  cmbUF.Enabled := AHabilitar;
  edtCEP.Enabled := AHabilitar;
  chkAtivo.Enabled := AHabilitar;
end;

procedure TfrmClientes.CarregarClientes;
begin
  try
    // Verificar se o DataModule está disponível
    if not Assigned(dmPrincipal) then
    begin
      ShowMessage('DataModule não está inicializado!');
      Exit;
    end;
    
    // Conectar DataSource ao Query do DataModule
    dbgClientes.DataSource := dmPrincipal.dsClientes;
    
    // Configurar Query para carregar clientes
    dmPrincipal.qryClientes.Close;
    dmPrincipal.qryClientes.Open;
    
    // Configurar formatação das colunas após carregar dados
    ConfigurarColunasGrid;

    // Liberar lista anterior se existir
    if Assigned(FListaClientes) then
    begin
      FListaClientes.Clear;
      FreeAndNil(FListaClientes);
    end;
    
  except
    on E: Exception do
    begin
      ShowMessage('Erro ao carregar clientes: ' + E.Message);
      if Assigned(FListaClientes) then
      begin
        FListaClientes.Clear;
        FreeAndNil(FListaClientes);
      end;
    end;
  end;
end;

procedure TfrmClientes.CarregarClienteSelecionado;
begin
  if not Assigned(FClienteAtual) then
    FClienteAtual := TClientes.Create;
  
  // Carregar dados do cliente selecionado
  edtNome.Text := FClienteAtual.NomeRazao;
  edtFantasia.Text := FClienteAtual.ApelidoFantasia;
  if FClienteAtual.TipoPessoa = 'F' then
    cmbTipoPessoa.ItemIndex := 0
  else
    cmbTipoPessoa.ItemIndex := 1;
  edtCpfCnpj.Text := FClienteAtual.CpfCnpj;
  edtEmail.Text := FClienteAtual.Email;
  edtTelefone.Text := FClienteAtual.Telefone;
  edtCelular.Text := FClienteAtual.Celular;
  edtEndereco.Text := FClienteAtual.Endereco;
  edtNumero.Text := FClienteAtual.Numero;
  edtComplemento.Text := FClienteAtual.Complemento;
  edtBairro.Text := FClienteAtual.Bairro;
  edtCidade.Text := FClienteAtual.Cidade;
  cmbUF.Text := FClienteAtual.UF;
  edtCEP.Text := FClienteAtual.CEP;
  chkAtivo.Checked := FClienteAtual.Ativo;
end;

procedure TfrmClientes.SalvarCliente;
begin
  try
    ValidarCampos;
    
    if not Assigned(FClienteAtual) then
      FClienteAtual := TClientes.Create;
    
    // Preencher dados do cliente
    FClienteAtual.NomeRazao := Trim(edtNome.Text);
    FClienteAtual.ApelidoFantasia := Trim(edtFantasia.Text);
    FClienteAtual.TipoPessoa := Copy(cmbTipoPessoa.Text, 1, 1)[1];
    FClienteAtual.CpfCnpj := Trim(edtCpfCnpj.Text);
    FClienteAtual.Email := Trim(edtEmail.Text);
    FClienteAtual.Telefone := Trim(edtTelefone.Text);
    FClienteAtual.Celular := Trim(edtCelular.Text);
    FClienteAtual.Endereco := Trim(edtEndereco.Text);
    FClienteAtual.Numero := Trim(edtNumero.Text);
    FClienteAtual.Complemento := Trim(edtComplemento.Text);
    FClienteAtual.Bairro := Trim(edtBairro.Text);
    FClienteAtual.Cidade := Trim(edtCidade.Text);
    FClienteAtual.UF := cmbUF.Text;
    FClienteAtual.CEP := Trim(edtCEP.Text);
    FClienteAtual.Ativo := chkAtivo.Checked;

    if FModoEdicao then
    begin
      if dmPrincipal.AtualizarCliente(FClienteAtual) then
        ShowMessage('Cliente atualizado com sucesso!')
      else
        ShowMessage('Erro ao atualizar cliente!');
    end
    else
    begin
      if dmPrincipal.InserirCliente(FClienteAtual) then
        ShowMessage('Cliente inserido com sucesso!')
      else
        ShowMessage('Erro ao inserir cliente!');
    end;
    
    CarregarClientes;
    pnlDados.Visible := False;
    LimparCampos;
    FModoEdicao := False;
    
  except
    on E: Exception do
      ShowMessage('Erro ao salvar cliente: ' + E.Message);
  end;
end;

procedure TfrmClientes.ValidarCampos;
begin
  if Trim(edtNome.Text) = '' then
    raise Exception.Create('Nome/Razão Social é obrigatório!');
  
  if Trim(edtCpfCnpj.Text) = '' then
    raise Exception.Create('CPF/CNPJ é obrigatório!');
  
  if not ValidarCPFCNPJ(Trim(edtCpfCnpj.Text)) then
    raise Exception.Create('CPF/CNPJ inválido!');
  
  if (Trim(edtEmail.Text) <> '') and (Pos('@', edtEmail.Text) = 0) then
    raise Exception.Create('E-mail inválido!');
end;

function TfrmClientes.ValidarCPFCNPJ(const ACPFCNPJ: string): Boolean;
var
  CPFCNPJ: string;
begin
  Result := False;
  CPFCNPJ := StringReplace(ACPFCNPJ, '.', '', [rfReplaceAll]);
  CPFCNPJ := StringReplace(CPFCNPJ, '-', '', [rfReplaceAll]);
  CPFCNPJ := StringReplace(CPFCNPJ, '/', '', [rfReplaceAll]);
  
  if Length(CPFCNPJ) = 11 then // CPF
  begin
    // Validação básica de CPF
    Result := True;
  end
  else if Length(CPFCNPJ) = 14 then // CNPJ
  begin
    // Validação básica de CNPJ
    Result := True;
  end;
end;

procedure TfrmClientes.AplicarFiltro;
begin
  // Implementar filtro
  CarregarClientes;
end;

procedure TfrmClientes.LimparFiltro;
begin
  edtFiltro.Clear;
  CarregarClientes;
end;

procedure TfrmClientes.pnlDadosClick(Sender: TObject);
begin

end;

// Eventos
procedure TfrmClientes.btnNovoClick(Sender: TObject);
begin
  FModoEdicao := False;
  LimparCampos;
  HabilitarCampos(True);
  pnlDados.Visible := True;
  edtNome.SetFocus;
end;

procedure TfrmClientes.btnEditarClick(Sender: TObject);
begin
//  if dbgClientes.SelectedRows.Count = 0 then
//  begin
//    ShowMessage('Selecione um cliente para editar!');
//    Exit;
//  end;
  
  //FModoEdicao := True;
  //CarregarClienteSelecionado;
//  HabilitarCampos(True);
//  pnlDados.Visible := True;
//  edtNome.SetFocus;
end;

procedure TfrmClientes.btnExcluirClick(Sender: TObject);
begin
//  if dbgClientes.SelectedRows.Count = 0 then
//  begin
//    ShowMessage('Selecione um cliente para excluir!');
//    Exit;
//  end;
//
//  if MessageDlg('Deseja realmente excluir este cliente?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//  begin
//    try
//      // Implementar exclusão
//      ShowMessage('Cliente excluído com sucesso!');
//      CarregarClientes;
//    except
//      on E: Exception do
//        ShowMessage('Erro ao excluir cliente: ' + E.Message);
//    end;
//  end;
end;

procedure TfrmClientes.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmClientes.btnSalvarClick(Sender: TObject);
begin
  SalvarCliente;
end;

procedure TfrmClientes.btnCancelarClick(Sender: TObject);
begin
  pnlDados.Visible := False;
  LimparCampos;
  FModoEdicao := False;
end;

procedure TfrmClientes.btnFiltrarClick(Sender: TObject);
begin
  AplicarFiltro;
end;

procedure TfrmClientes.btnLimparClick(Sender: TObject);
begin
  LimparFiltro;
end;

procedure TfrmClientes.dbgClientesDblClick(Sender: TObject);
begin
  btnEditarClick(Self);
end;

procedure TfrmClientes.cmbTipoPessoaChange(Sender: TObject);
begin
  if cmbTipoPessoa.ItemIndex = 0 then // Pessoa Física
  begin
    lblCpfCnpj.Caption := 'CPF:';
    edtCpfCnpj.MaxLength := 14;
  end
  else // Pessoa Jurídica
  begin
    lblCpfCnpj.Caption := 'CNPJ:';
    edtCpfCnpj.MaxLength := 18;
  end;
end;

procedure TfrmClientes.edtCpfCnpjExit(Sender: TObject);
begin
  // Aplicar máscara conforme o tipo
  if cmbTipoPessoa.ItemIndex = 0 then // CPF
  begin
    // Aplicar máscara de CPF: 000.000.000-00
  end
  else // CNPJ
  begin
    // Aplicar máscara de CNPJ: 00.000.000/0000-00
  end;
end;

procedure TfrmClientes.edtCEPExit(Sender: TObject);
var
  CEP: string;
begin
  CEP := Trim(edtCEP.Text);
  CEP := StringReplace(CEP, '.', '', [rfReplaceAll]);
  CEP := StringReplace(CEP, '-', '', [rfReplaceAll]);
  CEP := StringReplace(CEP, ' ', '', [rfReplaceAll]);
  
  if Length(CEP) = 8 then
  begin
    BuscarCEP(CEP);
  end;
end;

function JsonGetStr(const Obj: TJSONObject; const Name: string): string;
var
  P: TJSONPair;
begin
  P := Obj.Get(Name);
  if (P <> nil) and (P.JsonValue <> nil) then
    Result := P.JsonValue.Value
  else
    Result := '';
end;

procedure TfrmClientes.BuscarCEP(const ACEP: string);
var
  hSession, hConnect: HINTERNET;
  Buf: array[0..8191] of Byte; // ler como bytes, não Char
  BytesRead: DWORD;
  MS: TMemoryStream;
  Reader: TStreamReader;
  Response: string;
  JSON: TJSONObject;
  UF: string;
  I: Integer;
  OkCEP: Boolean;
  Mss: DWORD;
begin
  // --- Validação simples do CEP (8 dígitos)
  OkCEP := (Length(ACEP) = 8);
  if OkCEP then
    for I := 1 to 8 do
      if not CharInSet(ACEP[I], ['0'..'9']) then
      begin
        OkCEP := False;
        Break;
      end;

  if not OkCEP then
  begin
    ShowMessage('CEP inválido. Use 8 dígitos, ex.: 01001000');
    Exit;
  end;

  hSession := InternetOpen('SistemaGestao/1.0',
                           INTERNET_OPEN_TYPE_PRECONFIG, nil, nil, 0);
  if hSession = nil then
  begin
    ShowMessage('Erro ao inicializar a conexão (WinInet).');
    Exit;
  end;

  try
    // timeouts (5s) — opcional
    // Obs.: sem nested procedure pra evitar erro de compilação

    MsS := 5000;
    InternetSetOption(hSession, INTERNET_OPTION_CONNECT_TIMEOUT, @Ms, SizeOf(Ms));
    InternetSetOption(hSession, INTERNET_OPTION_SEND_TIMEOUT,    @Ms, SizeOf(Ms));
    InternetSetOption(hSession, INTERNET_OPTION_RECEIVE_TIMEOUT, @Ms, SizeOf(Ms));

    hConnect := InternetOpenUrl(
      hSession,
      PChar('https://viacep.com.br/ws/' + ACEP + '/json/'),
      nil, 0,
      INTERNET_FLAG_RELOAD or INTERNET_FLAG_NO_CACHE_WRITE or INTERNET_FLAG_SECURE,
      0
    );

    if hConnect = nil then
    begin
      ShowMessage('Erro ao conectar com o serviço ViaCEP.');
      Exit;
    end;

    try
      InternetSetOption(hConnect, INTERNET_OPTION_CONNECT_TIMEOUT, @Ms, SizeOf(Ms));
      InternetSetOption(hConnect, INTERNET_OPTION_SEND_TIMEOUT,    @Ms, SizeOf(Ms));
      InternetSetOption(hConnect, INTERNET_OPTION_RECEIVE_TIMEOUT, @Ms, SizeOf(Ms));

      MS := TMemoryStream.Create;
      try
        repeat
          if not InternetReadFile(hConnect, @Buf[0], SizeOf(Buf), BytesRead) then
            raise Exception.CreateFmt('Falha na leitura da resposta. Código: %d', [GetLastError]);
          if BytesRead > 0 then
            MS.WriteBuffer(Buf[0], BytesRead);
        until BytesRead = 0;

        // Decodificar como UTF-8 com segurança no XE2
        MS.Position := 0;
        Reader := TStreamReader.Create(MS, TEncoding.UTF8, True);
        try
          Response := Reader.ReadToEnd;
        finally
          Reader.Free;
        end;

        // Parse JSON
        JSON := TJSONObject.ParseJSONValue(Response) as TJSONObject;
        if JSON = nil then
          raise Exception.Create('Resposta JSON inválida: ' + Copy(Response, 1, 200));
        try
          // {"erro": true} => CEP inexistente
          if (JSON.Get('erro') <> nil) and SameText(JSON.Get('erro').JsonValue.Value, 'true') then
          begin
            ShowMessage('CEP não encontrado.');
            Exit;
          end;

          // Preencher campos
          edtEndereco.Text    := JsonGetStr(JSON, 'logradouro');
          edtComplemento.Text := JsonGetStr(JSON, 'complemento');
          edtBairro.Text      := JsonGetStr(JSON, 'bairro');
          edtCidade.Text      := JsonGetStr(JSON, 'localidade');

          UF := JsonGetStr(JSON, 'uf');
          if UF <> '' then
          begin
            // tenta achar na lista; se não tiver, só atribui texto mesmo
            I := cmbUF.Items.IndexOf(UF);
            if I >= 0 then
              cmbUF.ItemIndex := I
            else
              cmbUF.Text := UF;
          end;

          if edtEndereco.Text <> '' then
            edtNumero.SetFocus;
        finally
          JSON.Free;
        end;
      finally
        MS.Free;
      end;
    finally
      InternetCloseHandle(hConnect);
    end;
  finally
    InternetCloseHandle(hSession);
  end;
end;


end.
