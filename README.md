# 🏢 Sistema de Gestão - Delphi XE + PostgreSQL

Sistema completo de gestão empresarial desenvolvido em **Delphi XE** com **PostgreSQL**, utilizando **apenas componentes nativos** do Delphi.

## 🎯 **Características**

- ✅ **100% Componentes Nativos** (ADO, sem bibliotecas de terceiros)
- ✅ **Interface Moderna** e intuitiva
- ✅ **Módulos Completos** (Clientes, Serviços, Funcionários, Financeiro)
- ✅ **Sistema de Login** com autenticação
- ✅ **CRUD Completo** para todas as entidades
- ✅ **Relatórios Financeiros** integrados

## 📋 **Pré-requisitos**

### **1. Software Necessário:**
- ✅ **Delphi XE** (ou superior)
- ✅ **PostgreSQL** 12+ instalado
- ✅ **Driver ODBC PostgreSQL** (para componentes nativos ADO)

### **2. Instalação do Driver ODBC PostgreSQL:**
1. Baixe o driver ODBC PostgreSQL do site oficial
2. Instale o driver no Windows
3. Configure a fonte de dados ODBC (DSN) para PostgreSQL

## 🗄️ **Configuração do Banco de Dados**

### **1. Criar Banco PostgreSQL:**
```sql
-- Conectar como postgres
CREATE DATABASE gestao_sistema;
\c gestao_sistema;

-- Criar tabelas
CREATE TABLE perfis (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT
);

CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    login VARCHAR(50) UNIQUE NOT NULL,
    senha VARCHAR(100) NOT NULL,
    perfil_id INTEGER REFERENCES perfis(id),
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE clientes_pf (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    endereco TEXT,
    data_nascimento DATE,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE clientes_pj (
    id SERIAL PRIMARY KEY,
    razao_social VARCHAR(200) NOT NULL,
    cnpj VARCHAR(18) UNIQUE NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    endereco TEXT,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE servicos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    duracao_minutos INTEGER,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE funcionarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    email VARCHAR(100),
    telefone VARCHAR(20),
    endereco TEXT,
    cargo VARCHAR(100),
    salario DECIMAL(10,2),
    data_admissao DATE,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE categorias_financeiras (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    tipo VARCHAR(20) CHECK (tipo IN ('RECEITA', 'DESPESA'))
);

CREATE TABLE receitas (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER REFERENCES clientes_pf(id),
    servico_id INTEGER REFERENCES servicos(id),
    valor DECIMAL(10,2) NOT NULL,
    data_recebimento DATE NOT NULL,
    descricao TEXT,
    categoria_id INTEGER REFERENCES categorias_financeiras(id)
);

CREATE TABLE despesas (
    id SERIAL PRIMARY KEY,
    descricao TEXT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento DATE,
    categoria_id INTEGER REFERENCES categorias_financeiras(id),
    funcionario_id INTEGER REFERENCES funcionarios(id)
);

CREATE TABLE parcelas (
    id SERIAL PRIMARY KEY,
    receita_id INTEGER REFERENCES receitas(id),
    valor DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento DATE,
    status VARCHAR(20) DEFAULT 'PENDENTE' CHECK (status IN ('PENDENTE', 'PAGO', 'VENCIDO'))
);

CREATE TABLE cliente_servico (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER REFERENCES clientes_pf(id),
    servico_id INTEGER REFERENCES servicos(id),
    data_contratacao DATE NOT NULL,
    observacoes TEXT
);

-- Inserir dados iniciais
INSERT INTO perfis (nome, descricao) VALUES 
('Administrador', 'Acesso total ao sistema'),
('Operador', 'Acesso limitado ao sistema');

INSERT INTO usuarios (login, senha, perfil_id) VALUES 
('admin', '123456', 1),
('operador', '123456', 2);

INSERT INTO categorias_financeiras (nome, descricao, tipo) VALUES 
('Vendas', 'Receitas de vendas de serviços', 'RECEITA'),
('Salários', 'Pagamento de funcionários', 'DESPESA'),
('Aluguel', 'Despesas com aluguel', 'DESPESA');
```

### **2. Configurar DSN ODBC:**
1. Abra **Painel de Controle** → **Ferramentas Administrativas** → **Fontes de Dados ODBC**
2. Na aba **DSN do Sistema**, clique em **Adicionar**
3. Selecione **PostgreSQL ODBC Driver**
4. Configure:
   - **Nome da Fonte de Dados**: `PostgreSQL`
   - **Servidor**: `localhost`
   - **Porta**: `5432`
   - **Banco de Dados**: `gestao_sistema`
   - **Usuário**: `postgres`
   - **Senha**: `sua_senha`

## ⚙️ **Configuração do Projeto**

### **1. Ajustar Conexão:**
Edite o arquivo `uDataModule.pas` e ajuste a string de conexão:

```pascal
// Opção 1: Usando DSN
ADOConnection1.ConnectionString := 
  'Provider=MSDASQL.1;' +
  'Persist Security Info=False;' +
  'Data Source=PostgreSQL;' +
  'User ID=postgres;' +
  'Password=sua_senha_aqui;' +
  'Initial Catalog=gestao_sistema';

// Opção 2: String direta (sem DSN)
ADOConnection1.ConnectionString := 
  'Driver={PostgreSQL ODBC Driver(UNICODE)};' +
  'Server=localhost;' +
  'Port=5432;' +
  'Database=gestao_sistema;' +
  'Uid=postgres;' +
  'Pwd=sua_senha_aqui;';
```

### **2. Compilar o Projeto:**
1. Abra o arquivo `SistemaGestao.dpr` no Delphi XE
2. Pressione **F9** ou **Build** → **Build All**
3. O executável será gerado na pasta do projeto

## 🚀 **Executando o Sistema**

### **1. Primeira Execução:**
1. Execute o arquivo `SistemaGestao.exe`
2. Use as credenciais padrão:
   - **Usuário**: `admin`
   - **Senha**: `123456`

### **2. Navegação:**
- **Login** → Autenticação de usuários
- **Menu Principal** → Acesso aos módulos
- **Clientes** → Cadastro de clientes PF/PJ
- **Serviços** → Gestão de serviços
- **Funcionários** → Cadastro de funcionários
- **Financeiro** → Controle de receitas/despesas

## 📊 **Módulos do Sistema**

### **1. Módulo de Clientes:**
- ✅ Cadastro de clientes físicos e jurídicos
- ✅ Validação de CPF/CNPJ
- ✅ Histórico de serviços contratados
- ✅ Relatórios de clientes

### **2. Módulo de Serviços:**
- ✅ Cadastro de serviços
- ✅ Controle de preços e duração
- ✅ Status ativo/inativo
- ✅ Relatórios de serviços

### **3. Módulo de Funcionários:**
- ✅ Cadastro completo de funcionários
- ✅ Controle de cargos e salários
- ✅ Histórico de admissões
- ✅ Relatórios de funcionários

### **4. Módulo Financeiro:**
- ✅ Controle de receitas e despesas
- ✅ Categorização financeira
- ✅ Controle de parcelas
- ✅ Relatórios financeiros
- ✅ Dashboard com resumos

## 🔧 **Componentes Utilizados (Nativos)**

### **1. Conexão com Banco:**
- `TADOConnection` - Conexão com PostgreSQL via ODBC
- `TADOQuery` - Execução de comandos SQL
- `TDataSource` - Fonte de dados para componentes visuais

### **2. Interface:**
- `TForm` - Formulários principais
- `TEdit` - Campos de entrada
- `TButton` - Botões de ação
- `TLabel` - Rótulos e textos
- `TComboBox` - Listas suspensas
- `TDateTimePicker` - Seleção de datas
- `TStringGrid` - Grade de dados

### **3. Validação:**
- Validação de CPF/CNPJ
- Validação de e-mail
- Validação de campos obrigatórios
- Tratamento de erros de conexão

## 🛠️ **Estrutura do Projeto**

```
SistemaGestao/
├── SistemaGestao.dpr          # Arquivo principal do projeto
├── uClasses.pas               # Classes/Records das entidades
├── uDataModule.pas            # Módulo de dados (ADO)
├── uDataModule.dfm            # Formulário do módulo de dados
├── uLogin.pas                 # Formulário de login
├── uLogin.dfm                 # Interface do login
├── uPrincipal.pas             # Formulário principal
├── uPrincipal.dfm             # Interface principal
├── uClientes.pas              # Módulo de clientes
├── uClientes.dfm              # Interface de clientes
├── uServicos.pas              # Módulo de serviços
├── uServicos.dfm              # Interface de serviços
├── uFuncionarios.pas          # Módulo de funcionários
├── uFuncionarios.dfm          # Interface de funcionários
├── uFinanceiro.pas            # Módulo financeiro
├── uFinanceiro.dfm            # Interface financeira
└── README.md                  # Este arquivo
```

## 🔐 **Segurança**

### **1. Autenticação:**
- Sistema de login com usuário e senha
- Controle de perfis (Administrador/Operador)
- Sessão de usuário ativa

### **2. Validações:**
- Validação de entrada de dados
- Sanitização de SQL (parâmetros)
- Tratamento de exceções

## 📈 **Relatórios Disponíveis**

### **1. Relatórios de Clientes:**
- Lista de clientes por período
- Clientes por tipo (PF/PJ)
- Histórico de serviços por cliente

### **2. Relatórios Financeiros:**
- Receitas por período
- Despesas por categoria
- Fluxo de caixa
- Relatório de parcelas

### **3. Relatórios de Funcionários:**
- Lista de funcionários ativos
- Folha de pagamento
- Histórico de admissões

## 🐛 **Solução de Problemas**

### **1. Erro de Conexão:**
- Verifique se o PostgreSQL está rodando
- Confirme as credenciais de acesso
- Teste a conexão ODBC

### **2. Erro de Compilação:**
- Verifique se todas as units estão no projeto
- Confirme se o ADO está habilitado no Delphi
- Verifique as referências de bibliotecas

### **3. Erro de Execução:**
- Verifique se o driver ODBC está instalado
- Confirme se o DSN está configurado
- Teste a string de conexão

## 📞 **Suporte**

Para suporte técnico ou dúvidas sobre o sistema:

1. **Verifique este README** primeiro
2. **Consulte os comentários** no código
3. **Teste a conexão** com o banco
4. **Verifique os logs** de erro

## 🎉 **Conclusão**

Este sistema de gestão foi desenvolvido utilizando **apenas componentes nativos** do Delphi XE, garantindo:

- ✅ **Compatibilidade** total com Delphi XE
- ✅ **Estabilidade** e confiabilidade
- ✅ **Facilidade** de manutenção
- ✅ **Performance** otimizada
- ✅ **Segurança** de dados

O sistema está pronto para uso em ambiente de produção! 🚀
