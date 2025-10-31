unit uDataModule;

interface

uses
  System.SysUtils, System.Classes, Data.DB, uClasses, Vcl.Dialogs, StrUtils,
  uADStanIntf, uADStanOption, uADStanError, uADGUIxIntf,
  uADPhysIntf, uADStanDef, uADStanPool, uADStanAsync, uADPhysManager,
  uADStanParam, uADDatSManager, uADDAptIntf, uADDAptManager, uADGUIxFormsWait,
  uADPhysPG, uADCompGUIx, uADCompDataSet, uADCompClient;

type
  TdmPrincipal = class(TDataModule)
    NDConnection: TADConnection;
    qryUsuarios: TADQuery;
    qryPerfis: TADQuery;
    qryClientes: TADQuery;
    qryClientesPJ: TADQuery;
    qryServicos: TADQuery;
    qryFuncionarios: TADQuery;
    qryReceitas: TADQuery;
    qryDespesas: TADQuery;
    qryParcelas: TADQuery;
    qryCategoriasFinanceiras: TADQuery;
    qryClienteServico: TADQuery;
    dsUsuarios: TDataSource;
    dsPerfis: TDataSource;
    dsClientes: TDataSource;
    dsClientesPJ: TDataSource;
    dsServicos: TDataSource;
    dsFuncionarios: TDataSource;
    dsReceitas: TDataSource;
    dsDespesas: TDataSource;
    dsParcelas: TDataSource;
    dsCategoriasFinanceiras: TDataSource;
    dsClienteServico: TDataSource;
    ADGUIxWaitCursor1: TADGUIxWaitCursor;
    ADPhysPgDriverLink1: TADPhysPgDriverLink;
    qryClientesid_cliente: TIntegerField;
    qryClientesnome_razao: TWideStringField;
    qryClientesapelido_fantasia: TWideStringField;
    qryClientescpf_cnpj: TWideStringField;
    qryClientesemail: TWideStringField;
    qryClientestelefone: TWideStringField;
    qryClientescelular: TWideStringField;
    qryClientesendereco: TWideStringField;
    qryClientesnumero: TWideStringField;
    qryClientescomplemento: TWideStringField;
    qryClientesbairro: TWideStringField;
    qryClientescidade: TWideStringField;
    qryClientesuf: TWideStringField;
    qryClientescep: TWideStringField;
    qryClientesativo: TWideStringField;
    qryClientesdata_criacao: TSQLTimeStampField;
    qryClientesdata_atualizacao: TSQLTimeStampField;
    qryClientescriado_por: TIntegerField;
    qryClientesatualizado_por: TIntegerField;
    qryClientestipo_pessoa: TWideStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryClientestipo_pessoaGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure qryClientesativoGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    // Métodos de Clientes
    function InserirCliente(Clientes: TClientes): Boolean;
    function AtualizarCliente(Clientes: TClientes): Boolean;
    function BuscarCliente(ID: Integer): TClientes;
    function ListarClientes: TStringList;
    
    // Métodos de Serviços
    function InserirServico(Servico: TServico): Boolean;
    function AtualizarServico(Servico: TServico): Boolean;
    function ExcluirServico(ID: Integer): Boolean;
    function BuscarServico(ID: Integer): TServico;
    function ListarServicos: TStringList;
    
    // Métodos de Funcionários
    function InserirFuncionario(Funcionario: TFuncionario): Boolean;
    function AtualizarFuncionario(Funcionario: TFuncionario): Boolean;
    function ExcluirFuncionario(ID: Integer): Boolean;
    function BuscarFuncionario(ID: Integer): TFuncionario;
    function ListarFuncionarios: TStringList;
    
    // Métodos Financeiros
    function InserirFinanceiro(Financeiro: TFinanceiro): Boolean;
    function AtualizarFinanceiro(Financeiro: TFinanceiro): Boolean;
    function ExcluirFinanceiro(ID: Integer): Boolean;
    function BuscarFinanceiro(ID: Integer): TFinanceiro;
    function ListarFinanceiro: TStringList;
    
    // Métodos de Categorias Financeiras
    function InserirCategoriaFinanceira(Categoria: TCategoriaFinanceira): Boolean;
    function AtualizarCategoriaFinanceira(Categoria: TCategoriaFinanceira): Boolean;
    function ExcluirCategoriaFinanceira(ID: Integer): Boolean;
    function BuscarCategoriaFinanceira(ID: Integer): TCategoriaFinanceira;
    function ListarCategoriasFinanceiras: TStringList;
  end;

var
  dmPrincipal: TdmPrincipal;

implementation

{$R *.dfm}

procedure TdmPrincipal.DataModuleCreate(Sender: TObject);
begin
  // Configuração AnyDAC (AD) para PostgreSQL
  NDConnection.Connected := False;
  NDConnection.LoginPrompt := False;
  NDConnection.Params.Clear;
  NDConnection.DriverName := 'PG';
  NDConnection.Params.Add('Server=localhost');
  NDConnection.Params.Add('Port=5432');
  NDConnection.Params.Add('Database=postgres');
  NDConnection.Params.Add('User_Name=postgres');
  NDConnection.Params.Add('Password=manager');
  NDConnection.Params.Add('SSLMode=disable');

  try
    NDConnection.Connected := True;
    //Teste Somente
    //ShowMessage('Conexão AnyDAC (PG) estabelecida com sucesso.');
  except
    on E: Exception do
      ShowMessage('Erro ao conectar (AnyDAC/PG): ' + E.Message);
  end;
end;

// Implementação dos métodos de Clientes
function TdmPrincipal.InserirCliente(Clientes: TClientes): Boolean;
begin
  Result := False;
  try
    qryClientes.Close;
    qryClientes.SQL.Text := 'INSERT INTO CLIENTES ('+
                            '  ID_CLIENTE, TIPO_PESSOA, NOME_RAZAO, APELIDO_FANTASIA, CPF_CNPJ, EMAIL, TELEFONE, CELULAR, '+
                            '  ENDERECO, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, UF, CEP, ATIVO, '+
                            '  DATA_CRIACAO, DATA_ATUALIZACAO, CRIADO_POR, ATUALIZADO_POR) '+
                            'VALUES ('+
                            '  nextval(''CLIENTES_id_seq''), :TIPO_PESSOA, :NOME_RAZAO, :APELIDO_FANTASIA, :CPF_CNPJ, :EMAIL, :TELEFONE, :CELULAR, '+
                            '  :ENDERECO, :NUMERO, :COMPLEMENTO, :BAIRRO, :CIDADE, :UF, :CEP, :ATIVO, '+
                            '  :DATA_CRIACAO, :DATA_ATUALIZACAO, :CRIADO_POR, :ATUALIZADO_POR)';

    qryClientes.Params.ParamByName('TIPO_PESSOA').AsString      := Clientes.TipoPessoa;       // 'F' ou 'J'
    qryClientes.Params.ParamByName('NOME_RAZAO').AsString       := Clientes.NomeRazao;
    qryClientes.Params.ParamByName('APELIDO_FANTASIA').AsString := Clientes.ApelidoFantasia;
    qryClientes.Params.ParamByName('CPF_CNPJ').AsString         := Clientes.CpfCnpj;
    qryClientes.Params.ParamByName('EMAIL').AsString            := Clientes.Email;
    qryClientes.Params.ParamByName('TELEFONE').AsString         := Clientes.Telefone;
    qryClientes.Params.ParamByName('CELULAR').AsString          := Clientes.Celular;
    qryClientes.Params.ParamByName('ENDERECO').AsString         := Clientes.Endereco;
    qryClientes.Params.ParamByName('NUMERO').AsString           := Clientes.Numero;
    qryClientes.Params.ParamByName('COMPLEMENTO').AsString      := Clientes.Complemento;
    qryClientes.Params.ParamByName('BAIRRO').AsString           := Clientes.Bairro;
    qryClientes.Params.ParamByName('CIDADE').AsString           := Clientes.Cidade;
    qryClientes.Params.ParamByName('UF').AsString               := Clientes.UF;
    qryClientes.Params.ParamByName('CEP').AsString              := Clientes.CEP;
    qryClientes.Params.ParamByName('ATIVO').AsString            := IfThen(Clientes.Ativo, 'S', 'N');  // 'S'/'N'
    qryClientes.Params.ParamByName('DATA_CRIACAO').AsDateTime   := Now;                      // ou Clientes.DataCriacao
    qryClientes.Params.ParamByName('DATA_ATUALIZACAO').AsDateTime := Now;                    // ou Clientes.DataAtualizacao
    qryClientes.Params.ParamByName('CRIADO_POR').AsInteger      := Clientes.CriadoPor;
    qryClientes.Params.ParamByName('ATUALIZADO_POR').AsInteger   := Clientes.AtualizadoPor;
    qryClientes.ExecSQL;
    Result := True;
  except
    on E: Exception do
    begin
      ShowMessage('Erro ao inserir clienteS: ' + E.Message);
      Result := False;
    end;
  end;
end;

function TdmPrincipal.AtualizarCliente(Clientes: TClientes): Boolean;
begin
  Result := False;
  try
     qryClientes.Close;
     qryClientes.SQL.Clear;
     qryClientes.SQL.Text :=
                            'UPDATE CLIENTES SET '+
                            '  TIPO_PESSOA      = :TIPO_PESSOA, '+
                            '  NOME_RAZAO       = :NOME_RAZAO, '+
                            '  APELIDO_FANTASIA = :APELIDO_FANTASIA, '+
                            '  CPF_CNPJ         = :CPF_CNPJ, '+
                            '  EMAIL            = :EMAIL, '+
                            '  TELEFONE         = :TELEFONE, '+
                            '  CELULAR          = :CELULAR, '+
                            '  ENDERECO         = :ENDERECO, '+
                            '  NUMERO           = :NUMERO, '+
                            '  COMPLEMENTO      = :COMPLEMENTO, '+
                            '  BAIRRO           = :BAIRRO, '+
                            '  CIDADE           = :CIDADE, '+
                            '  UF               = :UF, '+
                            '  CEP              = :CEP, '+
                            '  ATIVO            = :ATIVO, '+
                            '  DATA_CRIACAO     = NVL(:DATA_CRIACAO, DATA_CRIACAO), '+
                            '  DATA_ATUALIZACAO = NVL(:DATA_ATUALIZACAO, SYSDATE), '+
                            '  CRIADO_POR       = :CRIADO_POR, '+
                            '  ATUALIZADO_POR   = :ATUALIZADO_POR '+
                            'WHERE ID_CLIENTE   = :ID_CLIENTE';

    qryClientes.Params.ParamByName('TIPO_PESSOA').AsString        := Clientes.TipoPessoa;       // 'F'/'J'
    qryClientes.Params.ParamByName('NOME_RAZAO').AsString         := Clientes.NomeRazao;
    qryClientes.Params.ParamByName('APELIDO_FANTASIA').AsString   := Clientes.ApelidoFantasia;
    qryClientes.Params.ParamByName('CPF_CNPJ').AsString           := Clientes.CpfCnpj;
    qryClientes.Params.ParamByName('EMAIL').AsString              := Clientes.Email;
    qryClientes.Params.ParamByName('TELEFONE').AsString           := Clientes.Telefone;
    qryClientes.Params.ParamByName('CELULAR').AsString            := Clientes.Celular;
    qryClientes.Params.ParamByName('ENDERECO').AsString           := Clientes.Endereco;
    qryClientes.Params.ParamByName('NUMERO').AsString             := Clientes.Numero;
    qryClientes.Params.ParamByName('COMPLEMENTO').AsString        := Clientes.Complemento;
    qryClientes.Params.ParamByName('BAIRRO').AsString             := Clientes.Bairro;
    qryClientes.Params.ParamByName('CIDADE').AsString             := Clientes.Cidade;
    qryClientes.Params.ParamByName('UF').AsString                 := Clientes.UF;
    qryClientes.Params.ParamByName('CEP').AsString                := Clientes.CEP;
    qryClientes.Params.ParamByName('ATIVO').AsString              := IfThen(Clientes.Ativo, 'S', 'N');  // 'S'/'N'
    qryClientes.Params.ParamByName('DATA_ATUALIZACAO').AsDateTime := Now;                      // timestamp da atualização
    qryClientes.Params.ParamByName('ATUALIZADO_POR').AsInteger     := Clientes.AtualizadoPor;

    qryClientes.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.BuscarCliente(ID: Integer): TClienteS;
begin
  Result := TClienteS.Create;
  try
    qryClientes.Close;
    qryClientes.SQL.Text := 'SELECT * FROM CLIENTES WHERE ID_CLIENTE = :id';
    qryClientes.Params.ParamByName('id').Value := ID;
    qryClientes.Open;

    if not qryClientes.IsEmpty then
    begin
      Result.ID := qryClientes.FieldByName('ID_CLIENTE').AsInteger;
      Result.NomeRazao := qryClientes.FieldByName('NOME_RAZAO').AsString;
      Result.ApelidoFantasia := qryClientes.FieldByName('APELIDO_FANTASIA').AsString;
      Result.TipoPessoa := qryClientes.FieldByName('TIPO_PESSOA').AsString[1];
      Result.CpfCnpj := qryClientes.FieldByName('CPF_CNPJ').AsString;
      Result.Email := qryClientes.FieldByName('EMAIL').AsString;
      Result.Telefone := qryClientes.FieldByName('TELEFONE').AsString;
      Result.Celular := qryClientes.FieldByName('CELULAR').AsString;
      Result.Endereco := qryClientes.FieldByName('ENDERECO').AsString;
      Result.Numero := qryClientes.FieldByName('NUMERO').AsString;
      Result.Complemento := qryClientes.FieldByName('COMPLEMENTO').AsString;
      Result.Bairro := qryClientes.FieldByName('BAIRRO').AsString;
      Result.Cidade := qryClientes.FieldByName('CIDADE').AsString;
      Result.UF := qryClientes.FieldByName('UF').AsString;
      Result.CEP := qryClientes.FieldByName('CEP').AsString;
      Result.Ativo := qryClientes.FieldByName('ATIVO').AsString = 'S';
    end;
  except
    on E: Exception do
    begin
      Result.Free;
      Result := nil;
      ShowMessage('Erro ao buscar cliente: ' + E.Message);
    end;
  end;
end;

function TdmPrincipal.ListarClientes: TStringList;
begin
  Result := TStringList.Create;
  try
    qryClientes.Close;
    qryClientes.SQL.Text := 'SELECT ID_CLIENTE, NOME_RAZAO FROM CLIENTES ORDER BY NOME_RAZAO';
    qryClientes.Open;
    
    while not qryClientes.Eof do
    begin
      Result.Add(Format('%d - %s', [qryClientes.FieldByName('ID_CLIENTE').AsInteger, qryClientes.FieldByName('NOME_RAZAO').AsString]));
      qryClientes.Next;
    end;
  except
    on E: Exception do
    begin
      Result.Clear;
      ShowMessage('Erro ao listar clientes: ' + E.Message);
    end;
  end;
end;

// Implementação dos métodos de Serviços
function TdmPrincipal.InserirServico(Servico: TServico): Boolean;
begin
  Result := False;
  try
    qryServicos.Close;
    qryServicos.SQL.Text := 'INSERT INTO servicos (nome, descricao, preco, duracao_minutos) VALUES (:nome, :descricao, :preco, :duracao_minutos)';
    qryServicos.Params.ParamByName('nome').Value := Servico.Nome;
    qryServicos.Params.ParamByName('descricao').Value := Servico.Descricao;
    qryServicos.Params.ParamByName('preco').Value := Servico.PrecoBase;
    qryServicos.Params.ParamByName('duracao_minutos').Value := Servico.DuracaoEstimada;
    qryServicos.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.AtualizarServico(Servico: TServico): Boolean;
begin
  Result := False;
  try
    qryServicos.Close;
    qryServicos.SQL.Text := 'UPDATE servicos SET nome = :nome, descricao = :descricao, preco = :preco, duracao_minutos = :duracao_minutos WHERE id = :id';
    qryServicos.Params.ParamByName('id').Value := Servico.ID;
    qryServicos.Params.ParamByName('nome').Value := Servico.Nome;
    qryServicos.Params.ParamByName('descricao').Value := Servico.Descricao;
    qryServicos.Params.ParamByName('preco').Value := Servico.PrecoBase;
    qryServicos.Params.ParamByName('duracao_minutos').Value := Servico.DuracaoEstimada;
    qryServicos.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.ExcluirServico(ID: Integer): Boolean;
begin
  Result := False;
  try
    qryServicos.Close;
    qryServicos.SQL.Text := 'DELETE FROM servicos WHERE id = :id';
    qryServicos.Params.ParamByName('id').Value := ID;
    qryServicos.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.BuscarServico(ID: Integer): TServico;
begin
  Result := TServico.Create;
  try
    qryServicos.Close;
    qryServicos.SQL.Text := 'SELECT * FROM servicos WHERE id = :id';
    qryServicos.Params.ParamByName('id').Value := ID;
    qryServicos.Open;
    
    if not qryServicos.IsEmpty then
    begin
      Result.ID := qryServicos.FieldByName('id').AsInteger;
      Result.Nome := qryServicos.FieldByName('nome').AsString;
      Result.Descricao := qryServicos.FieldByName('descricao').AsString;
      Result.PrecoBase := qryServicos.FieldByName('preco').AsCurrency;
      Result.DuracaoEstimada := qryServicos.FieldByName('duracao_minutos').AsInteger;
    end;
  except
    Result.Free;
    Result := nil;
  end;
end;

function TdmPrincipal.ListarServicos: TStringList;
begin
  Result := TStringList.Create;
  try
    qryServicos.Close;
    qryServicos.SQL.Text := 'SELECT id, nome FROM servicos ORDER BY nome';
    qryServicos.Open;
    
    while not qryServicos.Eof do
    begin
      Result.Add(Format('%d - %s', [qryServicos.FieldByName('id').AsInteger, qryServicos.FieldByName('nome').AsString]));
      qryServicos.Next;
    end;
  except
    Result.Clear;
  end;
end;

procedure TdmPrincipal.qryClientesativoGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
var V: string;
begin
  if not DisplayText then
  begin
    Text := Sender.AsString; // mantém S/N para edição/gravação
    Exit;
  end;
  V := UpperCase(Trim(Sender.AsString));
  if V = 'S' then Text := 'Ativo'
  else if V = 'N' then Text := 'Inativo'
  else Text := '';
end;

procedure TdmPrincipal.qryClientestipo_pessoaGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
var
  V: string;
begin
  if not DisplayText then
  begin
    Text := Sender.AsString; // mantém o valor real para edição/gravação
    Exit;
  end;

  V := UpperCase(Trim(Sender.AsString)); // sem SameText p/ evitar StrUtils
  if V = 'F' then
    Text := 'Física'
  else if V = 'J' then
    Text := 'Jurídica'
  else
    Text := '';
end;

// Implementação dos métodos de Funcionários
function TdmPrincipal.InserirFuncionario(Funcionario: TFuncionario): Boolean;
begin
  Result := False;
  try
    qryFuncionarios.Close;
    qryFuncionarios.SQL.Text := 'INSERT INTO funcionarios (nome, cpf, email, telefone, endereco, cargo, salario, data_admissao) VALUES (:nome, :cpf, :email, :telefone, :endereco, :cargo, :salario, :data_admissao)';
    qryFuncionarios.Params.ParamByName('nome').Value := Funcionario.Nome;
    qryFuncionarios.Params.ParamByName('cpf').Value := Funcionario.Cpf;
    qryFuncionarios.Params.ParamByName('email').Value := Funcionario.Email;
    qryFuncionarios.Params.ParamByName('telefone').Value := Funcionario.Telefone;
    qryFuncionarios.Params.ParamByName('endereco').Value := Funcionario.Endereco;
    qryFuncionarios.Params.ParamByName('cargo').Value := Funcionario.Cargo;
    qryFuncionarios.Params.ParamByName('salario').Value := Funcionario.SalarioBase;
    qryFuncionarios.Params.ParamByName('data_admissao').Value := Funcionario.DataAdmissao;
    qryFuncionarios.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.AtualizarFuncionario(Funcionario: TFuncionario): Boolean;
begin
  Result := False;
  try
    qryFuncionarios.Close;
    qryFuncionarios.SQL.Text := 'UPDATE funcionarios SET nome = :nome, cpf = :cpf, email = :email, telefone = :telefone, endereco = :endereco, cargo = :cargo, salario = :salario, data_admissao = :data_admissao WHERE id = :id';
    qryFuncionarios.Params.ParamByName('id').Value := Funcionario.ID;
    qryFuncionarios.Params.ParamByName('nome').Value := Funcionario.Nome;
    qryFuncionarios.Params.ParamByName('cpf').Value := Funcionario.Cpf;
    qryFuncionarios.Params.ParamByName('email').Value := Funcionario.Email;
    qryFuncionarios.Params.ParamByName('telefone').Value := Funcionario.Telefone;
    qryFuncionarios.Params.ParamByName('endereco').Value := Funcionario.Endereco;
    qryFuncionarios.Params.ParamByName('cargo').Value := Funcionario.Cargo;
    qryFuncionarios.Params.ParamByName('salario').Value := Funcionario.SalarioBase;
    qryFuncionarios.Params.ParamByName('data_admissao').Value := Funcionario.DataAdmissao;
    qryFuncionarios.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.ExcluirFuncionario(ID: Integer): Boolean;
begin
  Result := False;
  try
    qryFuncionarios.Close;
    qryFuncionarios.SQL.Text := 'DELETE FROM funcionarios WHERE id = :id';
    qryFuncionarios.Params.ParamByName('id').Value := ID;
    qryFuncionarios.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.BuscarFuncionario(ID: Integer): TFuncionario;
begin
  Result := TFuncionario.Create;
  try
    qryFuncionarios.Close;
    qryFuncionarios.SQL.Text := 'SELECT * FROM funcionarios WHERE id = :id';
    qryFuncionarios.Params.ParamByName('id').Value := ID;
    qryFuncionarios.Open;
    
    if not qryFuncionarios.IsEmpty then
    begin
      Result.ID := qryFuncionarios.FieldByName('id').AsInteger;
      Result.Nome := qryFuncionarios.FieldByName('nome').AsString;
      Result.Cpf := qryFuncionarios.FieldByName('cpf').AsString;
      Result.Email := qryFuncionarios.FieldByName('email').AsString;
      Result.Telefone := qryFuncionarios.FieldByName('telefone').AsString;
      Result.Endereco := qryFuncionarios.FieldByName('endereco').AsString;
      Result.Cargo := qryFuncionarios.FieldByName('cargo').AsString;
      Result.SalarioBase := qryFuncionarios.FieldByName('salario').AsCurrency;
      Result.DataAdmissao := qryFuncionarios.FieldByName('data_admissao').AsDateTime;
    end;
  except
    Result.Free;
    Result := nil;
  end;
end;

function TdmPrincipal.ListarFuncionarios: TStringList;
begin
  Result := TStringList.Create;
  try
    qryFuncionarios.Close;
    qryFuncionarios.SQL.Text := 'SELECT id, nome FROM funcionarios ORDER BY nome';
    qryFuncionarios.Open;
    
    while not qryFuncionarios.Eof do
    begin
      Result.Add(Format('%d - %s', [qryFuncionarios.FieldByName('id').AsInteger, qryFuncionarios.FieldByName('nome').AsString]));
      qryFuncionarios.Next;
    end;
  except
    Result.Clear;
  end;
end;

// Implementação dos métodos Financeiros
function TdmPrincipal.InserirFinanceiro(Financeiro: TFinanceiro): Boolean;
begin
  Result := False;
  try
    qryReceitas.Close;
    qryReceitas.SQL.Text := 'INSERT INTO receitas (cliente_id, servico_id, valor, data_recebimento, descricao) VALUES (:cliente_id, :servico_id, :valor, :data_recebimento, :descricao)';
    qryReceitas.Params.ParamByName('cliente_id').Value := Financeiro.IdCliente;
    qryReceitas.Params.ParamByName('servico_id').Value := Financeiro.IdServico;
    qryReceitas.Params.ParamByName('valor').Value := Financeiro.Valor;
    qryReceitas.Params.ParamByName('data_recebimento').Value := Financeiro.DataMovimento;
    qryReceitas.Params.ParamByName('descricao').Value := Financeiro.Descricao;
    qryReceitas.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.AtualizarFinanceiro(Financeiro: TFinanceiro): Boolean;
begin
  Result := False;
  try
    qryReceitas.Close;
    qryReceitas.SQL.Text := 'UPDATE receitas SET cliente_id = :cliente_id, servico_id = :servico_id, valor = :valor, data_recebimento = :data_recebimento, descricao = :descricao WHERE id = :id';
    qryReceitas.Params.ParamByName('id').Value := Financeiro.ID;
    qryReceitas.Params.ParamByName('cliente_id').Value := Financeiro.IdCliente;
    qryReceitas.Params.ParamByName('servico_id').Value := Financeiro.IdServico;
    qryReceitas.Params.ParamByName('valor').Value := Financeiro.Valor;
    qryReceitas.Params.ParamByName('data_recebimento').Value := Financeiro.DataMovimento;
    qryReceitas.Params.ParamByName('descricao').Value := Financeiro.Descricao;
    qryReceitas.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.ExcluirFinanceiro(ID: Integer): Boolean;
begin
  Result := False;
  try
    qryReceitas.Close;
    qryReceitas.SQL.Text := 'DELETE FROM receitas WHERE id = :id';
    qryReceitas.Params.ParamByName('id').Value := ID;
    qryReceitas.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.BuscarFinanceiro(ID: Integer): TFinanceiro;
begin
  Result := TFinanceiro.Create;
  try
    qryReceitas.Close;
    qryReceitas.SQL.Text := 'SELECT * FROM receitas WHERE id = :id';
    qryReceitas.Params.ParamByName('id').Value := ID;
    qryReceitas.Open;
    
    if not qryReceitas.IsEmpty then
    begin
      Result.ID := qryReceitas.FieldByName('id').AsInteger;
      Result.IdCliente := qryReceitas.FieldByName('cliente_id').AsInteger;
      Result.IdServico := qryReceitas.FieldByName('servico_id').AsInteger;
      Result.Valor := qryReceitas.FieldByName('valor').AsCurrency;
      Result.DataMovimento := qryReceitas.FieldByName('data_recebimento').AsDateTime;
      Result.Descricao := qryReceitas.FieldByName('descricao').AsString;
    end;
  except
    Result.Free;
    Result := nil;
  end;
end;

function TdmPrincipal.ListarFinanceiro: TStringList;
begin
  Result := TStringList.Create;
  try
    qryReceitas.Close;
    qryReceitas.SQL.Text := 'SELECT id, descricao, valor FROM receitas ORDER BY data_recebimento DESC';
    qryReceitas.Open;
    
    while not qryReceitas.Eof do
    begin
      Result.Add(Format('%d - %s (R$ %.2f)', [qryReceitas.FieldByName('id').AsInteger, qryReceitas.FieldByName('descricao').AsString, qryReceitas.FieldByName('valor').AsFloat]));
      qryReceitas.Next;
    end;
  except
    Result.Clear;
  end;
end;

// Implementação dos métodos de Categorias Financeiras
function TdmPrincipal.InserirCategoriaFinanceira(Categoria: TCategoriaFinanceira): Boolean;
begin
  Result := False;
  try
    qryCategoriasFinanceiras.Close;
    qryCategoriasFinanceiras.SQL.Text := 'INSERT INTO categorias_financeiras (nome, descricao, tipo) VALUES (:nome, :descricao, :tipo)';
    qryCategoriasFinanceiras.Params.ParamByName('nome').Value := Categoria.Nome;
    qryCategoriasFinanceiras.Params.ParamByName('descricao').Value := Categoria.Descricao;
    qryCategoriasFinanceiras.Params.ParamByName('tipo').Value := Categoria.Tipo;
    qryCategoriasFinanceiras.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.AtualizarCategoriaFinanceira(Categoria: TCategoriaFinanceira): Boolean;
begin
  Result := False;
  try
    qryCategoriasFinanceiras.Close;
    qryCategoriasFinanceiras.SQL.Text := 'UPDATE categorias_financeiras SET nome = :nome, descricao = :descricao, tipo = :tipo WHERE id = :id';
    qryCategoriasFinanceiras.Params.ParamByName('id').Value := Categoria.ID;
    qryCategoriasFinanceiras.Params.ParamByName('nome').Value := Categoria.Nome;
    qryCategoriasFinanceiras.Params.ParamByName('descricao').Value := Categoria.Descricao;
    qryCategoriasFinanceiras.Params.ParamByName('tipo').Value := Categoria.Tipo;
    qryCategoriasFinanceiras.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.ExcluirCategoriaFinanceira(ID: Integer): Boolean;
begin
  Result := False;
  try
    qryCategoriasFinanceiras.Close;
    qryCategoriasFinanceiras.SQL.Text := 'DELETE FROM categorias_financeiras WHERE id = :id';
    qryCategoriasFinanceiras.Params.ParamByName('id').Value := ID;
    qryCategoriasFinanceiras.ExecSQL;
    Result := True;
  except
    Result := False;
  end;
end;

function TdmPrincipal.BuscarCategoriaFinanceira(ID: Integer): TCategoriaFinanceira;
begin
  Result := TCategoriaFinanceira.Create;
  try
    qryCategoriasFinanceiras.Close;
    qryCategoriasFinanceiras.SQL.Text := 'SELECT * FROM categorias_financeiras WHERE id = :id';
    qryCategoriasFinanceiras.Params.ParamByName('id').Value := ID;
    qryCategoriasFinanceiras.Open;
    
    if not qryCategoriasFinanceiras.IsEmpty then
    begin
      Result.ID := qryCategoriasFinanceiras.FieldByName('id').AsInteger;
      Result.Nome := qryCategoriasFinanceiras.FieldByName('nome').AsString;
      Result.Descricao := qryCategoriasFinanceiras.FieldByName('descricao').AsString;
      Result.Tipo := qryCategoriasFinanceiras.FieldByName('tipo').AsString[1];
    end;
  except
    Result.Free;
    Result := nil;
  end;
end;

function TdmPrincipal.ListarCategoriasFinanceiras: TStringList;
begin
  Result := TStringList.Create;
  try
    qryCategoriasFinanceiras.Close;
    qryCategoriasFinanceiras.SQL.Text := 'SELECT id, nome, tipo FROM categorias_financeiras ORDER BY nome';
    qryCategoriasFinanceiras.Open;
    
    while not qryCategoriasFinanceiras.Eof do
    begin
      Result.Add(Format('%d - %s (%s)', [qryCategoriasFinanceiras.FieldByName('id').AsInteger, qryCategoriasFinanceiras.FieldByName('nome').AsString, qryCategoriasFinanceiras.FieldByName('tipo').AsString]));
      qryCategoriasFinanceiras.Next;
    end;
  except
    Result.Clear;
  end;
end;

end.