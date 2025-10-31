-- Script para criar as tabelas do Sistema de Gestão no PostgreSQL
-- Execute este script no seu banco postgres

-- Tabela de Perfis
CREATE TABLE IF NOT EXISTS perfis (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela de Usuários
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    login VARCHAR(50) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    perfil_id INTEGER REFERENCES perfis(id),
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela de Clientes (Física e Jurídica)
CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    tipo_pessoa CHAR(1) NOT NULL CHECK (tipo_pessoa IN ('F', 'J')),
    nome VARCHAR(100) NOT NULL,
    cpf_cnpj VARCHAR(20) UNIQUE,
    rg_ie VARCHAR(20),
    data_nascimento DATE,
    sexo CHAR(1) CHECK (sexo IN ('M', 'F')),
    estado_civil VARCHAR(20),
    telefone VARCHAR(20),
    celular VARCHAR(20),
    email VARCHAR(100),
    endereco TEXT,
    cidade VARCHAR(100),
    estado VARCHAR(2),
    cep VARCHAR(10),
    observacoes TEXT,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela de Serviços
CREATE TABLE IF NOT EXISTS servicos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    valor DECIMAL(10,2) NOT NULL,
    duracao_minutos INTEGER,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela de Funcionários
CREATE TABLE IF NOT EXISTS funcionarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    rg VARCHAR(20),
    data_nascimento DATE,
    sexo CHAR(1) CHECK (sexo IN ('M', 'F')),
    telefone VARCHAR(20),
    celular VARCHAR(20),
    email VARCHAR(100),
    endereco TEXT,
    cidade VARCHAR(100),
    estado VARCHAR(2),
    cep VARCHAR(10),
    cargo VARCHAR(100),
    salario DECIMAL(10,2),
    data_admissao DATE,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela de Categorias Financeiras
CREATE TABLE IF NOT EXISTS categorias_financeiras (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    tipo CHAR(1) NOT NULL CHECK (tipo IN ('R', 'D')), -- R=Receita, D=Despesa
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela Financeira (Receitas e Despesas)
CREATE TABLE IF NOT EXISTS financeiro (
    id SERIAL PRIMARY KEY,
    tipo CHAR(1) NOT NULL CHECK (tipo IN ('R', 'D')), -- R=Receita, D=Despesa
    categoria_id INTEGER REFERENCES categorias_financeiras(id),
    cliente_id INTEGER REFERENCES clientes(id),
    funcionario_id INTEGER REFERENCES funcionarios(id),
    descricao VARCHAR(200) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_vencimento DATE,
    data_pagamento DATE,
    status CHAR(1) DEFAULT 'P' CHECK (status IN ('P', 'Q', 'C')), -- P=Pendente, Q=Quitado, C=Cancelado
    observacoes TEXT,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela de Parcelas Financeiras
CREATE TABLE IF NOT EXISTS financeiro_parcelas (
    id SERIAL PRIMARY KEY,
    financeiro_id INTEGER REFERENCES financeiro(id) ON DELETE CASCADE,
    numero_parcela INTEGER NOT NULL,
    valor_parcela DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento DATE,
    status CHAR(1) DEFAULT 'P' CHECK (status IN ('P', 'Q', 'C')), -- P=Pendente, Q=Quitado, C=Cancelado
    observacoes TEXT,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Tabela de Cliente-Serviço (Relacionamento)
CREATE TABLE IF NOT EXISTS cliente_servico (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER REFERENCES clientes(id),
    servico_id INTEGER REFERENCES servicos(id),
    data_servico DATE NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    observacoes TEXT,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    criado_por INTEGER,
    atualizado_por INTEGER
);

-- Inserir dados iniciais
INSERT INTO perfis (nome, descricao) VALUES 
('Administrador', 'Acesso total ao sistema'),
('Operador', 'Acesso limitado ao sistema')
ON CONFLICT DO NOTHING;

INSERT INTO usuarios (login, senha, nome, email, perfil_id) VALUES 
('admin', 'admin', 'Administrador', 'admin@sistema.com', 1),
('operador', '123', 'Operador', 'operador@sistema.com', 2)
ON CONFLICT (login) DO NOTHING;

INSERT INTO categorias_financeiras (nome, descricao, tipo) VALUES 
('Vendas', 'Receitas de vendas de produtos/serviços', 'R'),
('Serviços', 'Receitas de prestação de serviços', 'R'),
('Salários', 'Despesas com salários', 'D'),
('Aluguel', 'Despesas com aluguel', 'D'),
('Material', 'Despesas com material', 'D')
ON CONFLICT DO NOTHING;

-- Criar índices para melhor performance
CREATE INDEX IF NOT EXISTS idx_usuarios_login ON usuarios(login);
CREATE INDEX IF NOT EXISTS idx_clientes_cpf_cnpj ON clientes(cpf_cnpj);
CREATE INDEX IF NOT EXISTS idx_funcionarios_cpf ON funcionarios(cpf);
CREATE INDEX IF NOT EXISTS idx_financeiro_tipo ON financeiro(tipo);
CREATE INDEX IF NOT EXISTS idx_financeiro_status ON financeiro(status);
CREATE INDEX IF NOT EXISTS idx_financeiro_parcelas_financeiro_id ON financeiro_parcelas(financeiro_id);

-- Comentários nas tabelas
COMMENT ON TABLE perfis IS 'Perfis de usuários do sistema';
COMMENT ON TABLE usuarios IS 'Usuários do sistema';
COMMENT ON TABLE clientes IS 'Clientes físicos e jurídicos';
COMMENT ON TABLE servicos IS 'Serviços oferecidos';
COMMENT ON TABLE funcionarios IS 'Funcionários da empresa';
COMMENT ON TABLE categorias_financeiras IS 'Categorias para receitas e despesas';
COMMENT ON TABLE financeiro IS 'Registro de receitas e despesas';
COMMENT ON TABLE financeiro_parcelas IS 'Parcelas de receitas e despesas';
COMMENT ON TABLE cliente_servico IS 'Relacionamento entre clientes e serviços';
