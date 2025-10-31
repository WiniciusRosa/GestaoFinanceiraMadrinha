# 🔧 Solução para Erro ODBC PostgreSQL

## ❌ **Erro Atual:**
```
[Microsoft][ODBC Driver Manager] Nome da fonte de dados não encontrado e nenhum driver padrão especificado
```

## ✅ **Soluções (em ordem de prioridade):**

### **1. Instalar Driver ODBC PostgreSQL**

#### **Passo 1: Download**
- Acesse: https://www.postgresql.org/ftp/odbc/versions/msi/
- Baixe: `psqlodbc_x64.msi` (para Windows 64-bit)
- Ou: `psqlodbc_x86.msi` (para Windows 32-bit)

#### **Passo 2: Instalação**
1. Execute o arquivo `.msi` como **Administrador**
2. Durante a instalação, selecione:
   - ✅ PostgreSQL ODBC Driver (Unicode)
   - ✅ PostgreSQL ODBC Driver (ANSI)
3. Complete a instalação

#### **Passo 3: Verificar Instalação**
1. Abra **Painel de Controle** → **Ferramentas Administrativas** → **Fontes de Dados ODBC**
2. Na aba **Drivers**, procure por:
   - PostgreSQL ODBC Driver(UNICODE)
   - PostgreSQL ODBC Driver(ANSI)

### **2. Criar DSN (Data Source Name)**

#### **Passo 1: Abrir ODBC**
1. **Painel de Controle** → **Ferramentas Administrativas** → **Fontes de Dados ODBC (64-bit)**
2. Clique na aba **DSN do Sistema**
3. Clique **Adicionar**

#### **Passo 2: Configurar DSN**
1. Selecione **PostgreSQL ODBC Driver(UNICODE)**
2. Clique **Concluir**
3. Preencha:
   - **Nome da fonte de dados:** `PostgreSQL`
   - **Servidor:** `localhost`
   - **Porta:** `5432`
   - **Nome do banco de dados:** `postgres`
   - **Nome de usuário:** `postgres`
   - **Senha:** `manager`
4. Clique **Testar** para verificar
5. Clique **OK** para salvar

### **3. Verificar PostgreSQL**

#### **Teste de Conexão Manual**
```bash
# Abrir Prompt de Comando
psql -h localhost -p 5432 -U postgres -d postgres
```

#### **Verificar se está rodando**
1. **Serviços do Windows** (services.msc)
2. Procurar por **postgresql**
3. Verificar se está **Em execução**

### **4. Executar Script do Banco**

#### **Criar Tabelas**
```bash
# No prompt de comando
psql -h localhost -p 5432 -U postgres -d postgres -f script_banco.sql
```

## 🔄 **Teste do Sistema**

Após instalar o driver, execute o sistema novamente. Ele tentará:

1. **Driver Unicode** (PostgreSQL ODBC Driver(UNICODE))
2. **Driver ANSI** (PostgreSQL ODBC Driver(ANSI))  
3. **DSN** (Data Source Name "PostgreSQL")

## 📋 **Checklist de Verificação**

- [ ] PostgreSQL instalado e rodando
- [ ] Driver ODBC PostgreSQL instalado
- [ ] DSN "PostgreSQL" criado (opcional)
- [ ] Script do banco executado
- [ ] Sistema compilado e executado

## 🆘 **Se Ainda Não Funcionar**

### **Alternativa: Usar FireDAC**
Se o ODBC continuar com problemas, posso converter o sistema para usar FireDAC (nativo do Delphi) que tem melhor suporte ao PostgreSQL.

### **Verificar Logs**
O sistema agora mostra qual driver foi usado com sucesso ou lista todas as soluções possíveis.

## 📞 **Suporte**

Se precisar de ajuda adicional, me informe:
1. Qual versão do Windows você está usando?
2. O PostgreSQL está rodando?
3. Conseguiu instalar o driver ODBC?
4. Qual erro aparece agora?
