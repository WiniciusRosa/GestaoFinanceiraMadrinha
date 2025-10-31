# Configuração do Sistema de Gestão

## 📋 Pré-requisitos

### 1. PostgreSQL
- PostgreSQL instalado e rodando
- Banco de dados `postgres` criado
- Usuário `postgres` com senha `manager`

### 2. Driver ODBC PostgreSQL
- Instalar o driver ODBC para PostgreSQL
- Download: https://www.postgresql.org/ftp/odbc/versions/msi/

## 🔧 Configuração do Banco de Dados

### 1. Executar Script SQL
Execute o arquivo `script_banco.sql` no seu banco PostgreSQL:

```sql
-- Conectar ao PostgreSQL
psql -h localhost -p 5432 -U postgres -d postgres

-- Executar o script
\i script_banco.sql
```

### 2. Verificar Conexão
O sistema tentará conectar automaticamente com as seguintes credenciais:
- **Host:** localhost
- **Porta:** 5432
- **Usuário:** postgres
- **Senha:** manager
- **Banco:** postgres
- **SSL:** disable

## 🚀 Execução do Sistema

### 1. Compilar o Projeto
```bash
dcc32 -B SistemaGestao.dpr
```

### 2. Executar
```bash
SistemaGestao.exe
```

## 👤 Usuários Padrão

O sistema cria automaticamente os seguintes usuários:

### Administrador
- **Login:** admin
- **Senha:** admin
- **Perfil:** Administrador (acesso total)

### Operador
- **Login:** operador
- **Senha:** 123
- **Perfil:** Operador (acesso limitado)

## 📊 Estrutura do Banco

### Tabelas Principais:
- `perfis` - Perfis de usuários
- `usuarios` - Usuários do sistema
- `clientes` - Clientes físicos e jurídicos
- `servicos` - Serviços oferecidos
- `funcionarios` - Funcionários da empresa
- `categorias_financeiras` - Categorias financeiras
- `financeiro` - Receitas e despesas
- `financeiro_parcelas` - Parcelas financeiras
- `cliente_servico` - Relacionamento cliente-serviço

## 🔍 Solução de Problemas

### Erro de Conexão
1. Verificar se o PostgreSQL está rodando
2. Verificar se o driver ODBC está instalado
3. Testar conexão manual:
   ```bash
   psql -h localhost -p 5432 -U postgres -d postgres
   ```

### Erro de Driver ODBC
1. Instalar PostgreSQL ODBC Driver
2. Verificar se está na versão Unicode
3. Testar conexão ODBC no Painel de Controle

### Erro de Permissões
1. Verificar se o usuário `postgres` tem permissões
2. Verificar se o banco `postgres` existe
3. Verificar se as tabelas foram criadas

## 📝 Logs

O sistema exibe mensagens de:
- ✅ Conexão estabelecida com sucesso
- ❌ Erro de conexão com detalhes
- ❌ Erro de driver ODBC

## 🔄 Backup

Para fazer backup do banco:
```bash
pg_dump -h localhost -p 5432 -U postgres -d postgres > backup.sql
```

Para restaurar:
```bash
psql -h localhost -p 5432 -U postgres -d postgres < backup.sql
```
