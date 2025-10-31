# 🔧 Instalação do Driver ODBC PostgreSQL

## ❌ **Erro Atual:**
```
[DCC Fatal Error] uDataModule.pas(6): F1026 File not found: 'FireDAC.Phys.PG.dcu'
```

## ✅ **Solução Implementada:**

O FireDAC não está disponível no Delphi XE, então removi e configurei apenas ADO com múltiplas opções de conexão.

## 📥 **Instalar Driver ODBC PostgreSQL**

### **Passo 1: Download**
1. Acesse: https://www.postgresql.org/ftp/odbc/versions/msi/
2. Baixe a versão mais recente:
   - **Windows 64-bit:** `psqlodbc_x64.msi`
   - **Windows 32-bit:** `psqlodbc_x86.msi`

### **Passo 2: Instalação**
1. Execute o arquivo `.msi` como **Administrador**
2. Durante a instalação, selecione:
   - ✅ PostgreSQL ODBC Driver (Unicode)
   - ✅ PostgreSQL ODBC Driver (ANSI)
3. Complete a instalação

### **Passo 3: Verificar Instalação**
1. **Painel de Controle** → **Ferramentas Administrativas** → **Fontes de Dados ODBC (64-bit)**
2. Na aba **Drivers**, procure por:
   - PostgreSQL ODBC Driver(UNICODE)
   - PostgreSQL ODBC Driver(ANSI)

## 🚀 **Executar o Sistema**

### **1. Executar Script do Banco:**
```bash
# Duplo clique no arquivo:
EXECUTAR_SCRIPT.bat
```

### **2. Compilar:**
```bash
dcc32 -B SistemaGestao.dpr
```

### **3. Executar:**
```bash
SistemaGestao.exe
```

## 🔄 **Sistema Agora Tenta 4 Métodos:**

1. **Driver Unicode** - `PostgreSQL ODBC Driver(UNICODE)`
2. **Driver ANSI** - `PostgreSQL ODBC Driver(ANSI)`
3. **DSN Padrão** - `Data Source=PostgreSQL`
4. **DSN Alternativo** - `Data Source=PostgreSQL35W`

## 📋 **Checklist de Verificação**

- [ ] PostgreSQL instalado e rodando
- [ ] Driver ODBC PostgreSQL instalado
- [ ] Script do banco executado (`EXECUTAR_SCRIPT.bat`)
- [ ] Sistema compilado sem erros
- [ ] Sistema executado com sucesso

## 🆘 **Se Ainda Não Funcionar**

### **Criar DSN Manualmente:**
1. **Painel de Controle** → **Fontes de Dados ODBC (64-bit)**
2. Aba **DSN do Sistema** → **Adicionar**
3. Selecionar **PostgreSQL ODBC Driver(UNICODE)**
4. Configurar:
   - **Nome:** `PostgreSQL`
   - **Servidor:** `localhost`
   - **Porta:** `5432`
   - **Banco:** `postgres`
   - **Usuário:** `postgres`
   - **Senha:** `manager`
5. **Testar** e **OK**

### **Verificar PostgreSQL:**
```bash
# Testar conexão manual
psql -h localhost -p 5432 -U postgres -d postgres
```

## 📞 **Suporte**

Se precisar de ajuda:
1. Qual versão do Windows?
2. PostgreSQL está rodando?
3. Driver ODBC instalado?
4. Qual erro aparece agora?

**O sistema agora é compatível com Delphi XE e tenta múltiplas formas de conexão!** 🎉✨
