unit uClasses;

interface

uses
  System.SysUtils, System.Classes, System.Variants, Data.DB;

type
  // Classe base para todas as entidades
  TBaseEntity = class
  private
    FID: Integer;
    FDataCriacao: TDateTime;
    FDataAtualizacao: TDateTime;
    FCriadoPor: Integer;
    FAtualizadoPor: Integer;
    FAtivo: Boolean;
  public
    property ID: Integer read FID write FID;
    property DataCriacao: TDateTime read FDataCriacao write FDataCriacao;
    property DataAtualizacao: TDateTime read FDataAtualizacao write FDataAtualizacao;
    property CriadoPor: Integer read FCriadoPor write FCriadoPor;
    property AtualizadoPor: Integer read FAtualizadoPor write FAtualizadoPor;
    property Ativo: Boolean read FAtivo write FAtivo;
  end;

  // Classe para Perfil
  TPerfil = class(TBaseEntity)
  private
    FFuncao: string;
    FDescricao: string;
  public
    property Funcao: string read FFuncao write FFuncao;
    property Descricao: string read FDescricao write FDescricao;
  end;

  // Classe para Usuário
  TUsuario = class(TBaseEntity)
  private
    FUser: string;
    FSenhaHash: string;
    FPerfil: string;
    FUltimoLogin: TDateTime;
  public
    property User: string read FUser write FUser;
    property SenhaHash: string read FSenhaHash write FSenhaHash;
    property Perfil: string read FPerfil write FPerfil;
    property UltimoLogin: TDateTime read FUltimoLogin write FUltimoLogin;
  end;

  // Classe para Serviço
  TServico = class(TBaseEntity)
  private
    FNome: string;
    FDescricao: string;
    FPrecoBase: Currency;
    FDuracaoEstimada: Integer;
    FCategoria: string;
  public
    property Nome: string read FNome write FNome;
    property Descricao: string read FDescricao write FDescricao;
    property PrecoBase: Currency read FPrecoBase write FPrecoBase;
    property DuracaoEstimada: Integer read FDuracaoEstimada write FDuracaoEstimada;
    property Categoria: string read FCategoria write FCategoria;
  end;

  // Classe para Cliente
  TClientes = class(TBaseEntity)
  private
    FTipoPessoa: Char;
    FNomeRazao: string;
    FApelidoFantasia: string;
    FCpfCnpj: string;
    FEmail: string;
    FTelefone: string;
    FCelular: string;
    FEndereco: string;
    FNumero: string;
    FComplemento: string;
    FBairro: string;
    FCidade: string;
    FUF: string;
    FCEP: string;
  public
    property TipoPessoa: Char read FTipoPessoa write FTipoPessoa;
    property NomeRazao: string read FNomeRazao write FNomeRazao;
    property ApelidoFantasia: string read FApelidoFantasia write FApelidoFantasia;
    property CpfCnpj: string read FCpfCnpj write FCpfCnpj;
    property Email: string read FEmail write FEmail;
    property Telefone: string read FTelefone write FTelefone;
    property Celular: string read FCelular write FCelular;
    property Endereco: string read FEndereco write FEndereco;
    property Numero: string read FNumero write FNumero;
    property Complemento: string read FComplemento write FComplemento;
    property Bairro: string read FBairro write FBairro;
    property Cidade: string read FCidade write FCidade;
    property UF: string read FUF write FUF;
    property CEP: string read FCEP write FCEP;
  end;

  // Classe para Funcionário
  TFuncionario = class(TBaseEntity)
  private
    FNome: string;
    FCpf: string;
    FDataNascimento: TDate;
    FSexo: Char;
    FEstadoCivil: string;
    FRgNumero: string;
    FRgOrgao: string;
    FCtpsNumero: string;
    FCtpsSerie: string;
    FPisNis: string;
    FCnhNumero: string;
    FCnhCategoria: string;
    FCnhValidade: TDate;
    FRegimeContrato: string;
    FDataAdmissao: TDate;
    FDataDemissao: TDate;
    FSalarioBase: Currency;
    FCargaHoraria: Double;
    FSetor: string;
    FCargo: string;
    FRecebeVT: Boolean;
    FRecebeVR: Boolean;
    FRecebePlSaude: Boolean;
    FEmail: string;
    FTelefone: string;
    FEndereco: string;
    FNumero: string;
    FComplemento: string;
    FBairro: string;
    FCidade: string;
    FUF: string;
    FCEP: string;
  public
    property Nome: string read FNome write FNome;
    property Cpf: string read FCpf write FCpf;
    property DataNascimento: TDate read FDataNascimento write FDataNascimento;
    property Sexo: Char read FSexo write FSexo;
    property EstadoCivil: string read FEstadoCivil write FEstadoCivil;
    property RgNumero: string read FRgNumero write FRgNumero;
    property RgOrgao: string read FRgOrgao write FRgOrgao;
    property CtpsNumero: string read FCtpsNumero write FCtpsNumero;
    property CtpsSerie: string read FCtpsSerie write FCtpsSerie;
    property PisNis: string read FPisNis write FPisNis;
    property CnhNumero: string read FCnhNumero write FCnhNumero;
    property CnhCategoria: string read FCnhCategoria write FCnhCategoria;
    property CnhValidade: TDate read FCnhValidade write FCnhValidade;
    property RegimeContrato: string read FRegimeContrato write FRegimeContrato;
    property DataAdmissao: TDate read FDataAdmissao write FDataAdmissao;
    property DataDemissao: TDate read FDataDemissao write FDataDemissao;
    property SalarioBase: Currency read FSalarioBase write FSalarioBase;
    property CargaHoraria: Double read FCargaHoraria write FCargaHoraria;
    property Setor: string read FSetor write FSetor;
    property Cargo: string read FCargo write FCargo;
    property RecebeVT: Boolean read FRecebeVT write FRecebeVT;
    property RecebeVR: Boolean read FRecebeVR write FRecebeVR;
    property RecebePlSaude: Boolean read FRecebePlSaude write FRecebePlSaude;
    property Email: string read FEmail write FEmail;
    property Telefone: string read FTelefone write FTelefone;
    property Endereco: string read FEndereco write FEndereco;
    property Numero: string read FNumero write FNumero;
    property Complemento: string read FComplemento write FComplemento;
    property Bairro: string read FBairro write FBairro;
    property Cidade: string read FCidade write FCidade;
    property UF: string read FUF write FUF;
    property CEP: string read FCEP write FCEP;
  end;

  // Classe para Cliente-Serviço
  TClienteServico = class(TBaseEntity)
  private
    FIdCliente: Integer;
    FIdServico: Integer;
    FDataContratacao: TDateTime;
    FValorCobrado: Currency;
    FStatus: string;
    FObservacao: string;
  public
    property IdCliente: Integer read FIdCliente write FIdCliente;
    property IdServico: Integer read FIdServico write FIdServico;
    property DataContratacao: TDateTime read FDataContratacao write FDataContratacao;
    property ValorCobrado: Currency read FValorCobrado write FValorCobrado;
    property Status: string read FStatus write FStatus;
    property Observacao: string read FObservacao write FObservacao;
  end;

  // Classe para Categoria Financeira
  TCategoriaFinanceira = class(TBaseEntity)
  private
    FNome: string;
    FTipo: Char;
    FDescricao: string;
  public
    property Nome: string read FNome write FNome;
    property Tipo: Char read FTipo write FTipo;
    property Descricao: string read FDescricao write FDescricao;
  end;

  // Classe para Financeiro
  TFinanceiro = class(TBaseEntity)
  private
    FTipo: Char;
    FDescricao: string;
    FValor: Currency;
    FDataMovimento: TDateTime;
    FDataVencimento: TDateTime;
    FDataPagamento: TDateTime;
    FStatus: string;
    FFormaPagamento: string;
    FParcelado: Boolean;
    FQtdParcelas: Integer;
    FIdCliente: Integer;
    FIdServico: Integer;
    FIdClienteServico: Integer;
    FIdFuncionario: Integer;
    FIdCategoria: Integer;
    FObservacao: string;
  public
    property Tipo: Char read FTipo write FTipo;
    property Descricao: string read FDescricao write FDescricao;
    property Valor: Currency read FValor write FValor;
    property DataMovimento: TDateTime read FDataMovimento write FDataMovimento;
    property DataVencimento: TDateTime read FDataVencimento write FDataVencimento;
    property DataPagamento: TDateTime read FDataPagamento write FDataPagamento;
    property Status: string read FStatus write FStatus;
    property FormaPagamento: string read FFormaPagamento write FFormaPagamento;
    property Parcelado: Boolean read FParcelado write FParcelado;
    property QtdParcelas: Integer read FQtdParcelas write FQtdParcelas;
    property IdCliente: Integer read FIdCliente write FIdCliente;
    property IdServico: Integer read FIdServico write FIdServico;
    property IdClienteServico: Integer read FIdClienteServico write FIdClienteServico;
    property IdFuncionario: Integer read FIdFuncionario write FIdFuncionario;
    property IdCategoria: Integer read FIdCategoria write FIdCategoria;
    property Observacao: string read FObservacao write FObservacao;
  end;

  // Classe para Parcela Financeira
  TFinanceiroParcela = class(TBaseEntity)
  private
    FIdFinanceiro: Integer;
    FNumeroParcela: Integer;
    FTotalParcelas: Integer;
    FValorParcela: Currency;
    FDataVencimento: TDateTime;
    FDataPagamento: TDateTime;
    FStatus: string;
    FFormaPagamento: string;
    FObservacao: string;
  public
    property IdFinanceiro: Integer read FIdFinanceiro write FIdFinanceiro;
    property NumeroParcela: Integer read FNumeroParcela write FNumeroParcela;
    property TotalParcelas: Integer read FTotalParcelas write FTotalParcelas;
    property ValorParcela: Currency read FValorParcela write FValorParcela;
    property DataVencimento: TDateTime read FDataVencimento write FDataVencimento;
    property DataPagamento: TDateTime read FDataPagamento write FDataPagamento;
    property Status: string read FStatus write FStatus;
    property FormaPagamento: string read FFormaPagamento write FFormaPagamento;
    property Observacao: string read FObservacao write FObservacao;
  end;

implementation

end.
