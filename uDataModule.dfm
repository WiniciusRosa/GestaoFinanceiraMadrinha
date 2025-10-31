object dmPrincipal: TdmPrincipal
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object NDConnection: TADConnection
    Params.Strings = (
      'User_Name=postgres'
      'Database=postgres'
      'Password=manager'
      'DriverID=PG')
    Connected = True
    LoginPrompt = False
    Left = 32
    Top = 16
  end
  object qryUsuarios: TADQuery
    Connection = NDConnection
    Left = 32
    Top = 72
  end
  object qryPerfis: TADQuery
    Connection = NDConnection
    Left = 32
    Top = 128
  end
  object qryClientes: TADQuery
    Connection = NDConnection
    SQL.Strings = (
      'SELECT ID_CLIENTE,'
      '      TIPO_PESSOA, '
      '      NOME_RAZAO, '
      '      APELIDO_FANTASIA, '
      '      CPF_CNPJ, '
      '      EMAIL, '
      '      TELEFONE, '
      '      CELULAR, '
      '      ENDERECO,'
      '      NUMERO, '
      '      COMPLEMENTO, '
      '      BAIRRO, '
      '      CIDADE,'
      '      UF, '
      '      CEP, '
      '      ATIVO, '
      '      DATA_CRIACAO, '
      '      DATA_ATUALIZACAO, '
      '      CRIADO_POR, '
      '      ATUALIZADO_POR '
      '  FROM CLIENTES'
      '  ORDER BY NOME_RAZAO')
    Left = 32
    Top = 184
    object qryClientesid_cliente: TIntegerField
      DisplayLabel = 'Id.'
      DisplayWidth = 4
      FieldName = 'id_cliente'
      Origin = 'id_cliente'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object qryClientesnome_razao: TWideStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 30
      FieldName = 'nome_razao'
      Origin = 'nome_razao'
      Size = 200
    end
    object qryClientesapelido_fantasia: TWideStringField
      DisplayLabel = 'Fantasia'
      DisplayWidth = 25
      FieldName = 'apelido_fantasia'
      Origin = 'apelido_fantasia'
      Size = 150
    end
    object qryClientescpf_cnpj: TWideStringField
      DisplayLabel = 'CPF/CNPJ'
      DisplayWidth = 15
      FieldName = 'cpf_cnpj'
      Origin = 'cpf_cnpj'
    end
    object qryClientesemail: TWideStringField
      DisplayLabel = 'E-mail'
      DisplayWidth = 20
      FieldName = 'email'
      Origin = 'email'
      Size = 150
    end
    object qryClientestelefone: TWideStringField
      DisplayLabel = 'Telefone'
      DisplayWidth = 12
      FieldName = 'telefone'
      Origin = 'telefone'
    end
    object qryClientescelular: TWideStringField
      DisplayLabel = 'Celular'
      DisplayWidth = 12
      FieldName = 'celular'
      Origin = 'celular'
    end
    object qryClientesdata_atualizacao: TSQLTimeStampField
      DisplayLabel = 'Dt. Atualiza'#231#227'o'
      DisplayWidth = 17
      FieldName = 'data_atualizacao'
      Origin = 'data_atualizacao'
    end
    object qryClientesatualizado_por: TIntegerField
      DisplayLabel = 'Atualizado Por.'
      DisplayWidth = 10
      FieldName = 'atualizado_por'
      Origin = 'atualizado_por'
    end
    object qryClientesativo: TWideStringField
      DisplayLabel = 'Ativo'
      DisplayWidth = 4
      FieldName = 'ativo'
      Origin = 'ativo'
      OnGetText = qryClientesativoGetText
      FixedChar = True
      Size = 1
    end
    object qryClientesendereco: TWideStringField
      DisplayLabel = 'Endere'#231'o'
      DisplayWidth = 25
      FieldName = 'endereco'
      Origin = 'endereco'
      Visible = False
      Size = 500
    end
    object qryClientesnumero: TWideStringField
      DisplayLabel = 'N'#250'm.'
      DisplayWidth = 10
      FieldName = 'numero'
      Origin = 'numero'
      Visible = False
      Size = 10
    end
    object qryClientescomplemento: TWideStringField
      DisplayLabel = 'Complemento'
      DisplayWidth = 25
      FieldName = 'complemento'
      Origin = 'complemento'
      Visible = False
      Size = 500
    end
    object qryClientesbairro: TWideStringField
      DisplayLabel = 'Bairro'
      DisplayWidth = 50
      FieldName = 'bairro'
      Origin = 'bairro'
      Visible = False
      Size = 500
    end
    object qryClientescidade: TWideStringField
      DisplayLabel = 'Cidade'
      DisplayWidth = 20
      FieldName = 'cidade'
      Origin = 'cidade'
      Visible = False
      Size = 500
    end
    object qryClientesuf: TWideStringField
      DisplayLabel = 'UF.'
      DisplayWidth = 4
      FieldName = 'uf'
      Origin = 'uf'
      Visible = False
      FixedChar = True
      Size = 2
    end
    object qryClientescep: TWideStringField
      DisplayLabel = 'CEP'
      DisplayWidth = 10
      FieldName = 'cep'
      Origin = 'cep'
      Visible = False
      Size = 15
    end
    object qryClientesdata_criacao: TSQLTimeStampField
      DisplayLabel = 'Dt. Cria'#231#227'o'
      DisplayWidth = 34
      FieldName = 'data_criacao'
      Origin = 'data_criacao'
      Visible = False
    end
    object qryClientescriado_por: TIntegerField
      DisplayLabel = 'Criado Por.'
      DisplayWidth = 10
      FieldName = 'criado_por'
      Origin = 'criado_por'
      Visible = False
    end
    object qryClientestipo_pessoa: TWideStringField
      FieldName = 'tipo_pessoa'
      Origin = 'tipo_pessoa'
      OnGetText = qryClientestipo_pessoaGetText
      FixedChar = True
      Size = 1
    end
  end
  object qryClientesPJ: TADQuery
    Connection = NDConnection
    Left = 32
    Top = 240
  end
  object qryServicos: TADQuery
    Connection = NDConnection
    Left = 32
    Top = 296
  end
  object qryFuncionarios: TADQuery
    Connection = NDConnection
    Left = 32
    Top = 352
  end
  object qryReceitas: TADQuery
    Connection = NDConnection
    Left = 32
    Top = 408
  end
  object qryDespesas: TADQuery
    Connection = NDConnection
    Left = 152
    Top = 72
  end
  object qryParcelas: TADQuery
    Connection = NDConnection
    Left = 152
    Top = 128
  end
  object qryCategoriasFinanceiras: TADQuery
    Connection = NDConnection
    Left = 152
    Top = 184
  end
  object qryClienteServico: TADQuery
    Connection = NDConnection
    Left = 152
    Top = 240
  end
  object dsUsuarios: TDataSource
    DataSet = qryUsuarios
    Left = 272
    Top = 72
  end
  object dsPerfis: TDataSource
    DataSet = qryPerfis
    Left = 272
    Top = 128
  end
  object dsClientes: TDataSource
    DataSet = qryClientes
    Left = 272
    Top = 184
  end
  object dsClientesPJ: TDataSource
    DataSet = qryClientesPJ
    Left = 272
    Top = 240
  end
  object dsServicos: TDataSource
    DataSet = qryServicos
    Left = 272
    Top = 296
  end
  object dsFuncionarios: TDataSource
    DataSet = qryFuncionarios
    Left = 272
    Top = 352
  end
  object dsReceitas: TDataSource
    DataSet = qryReceitas
    Left = 272
    Top = 408
  end
  object dsDespesas: TDataSource
    DataSet = qryDespesas
    Left = 384
    Top = 72
  end
  object dsParcelas: TDataSource
    DataSet = qryParcelas
    Left = 384
    Top = 128
  end
  object dsCategoriasFinanceiras: TDataSource
    DataSet = qryCategoriasFinanceiras
    Left = 384
    Top = 184
  end
  object dsClienteServico: TDataSource
    DataSet = qryClienteServico
    Left = 384
    Top = 240
  end
  object ADGUIxWaitCursor1: TADGUIxWaitCursor
    Left = 128
    Top = 16
  end
  object ADPhysPgDriverLink1: TADPhysPgDriverLink
    Left = 248
    Top = 16
  end
end
