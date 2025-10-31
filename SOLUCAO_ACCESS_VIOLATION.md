# Solução para Access Violation na Tela de Clientes

## Problema
```
Access violation at address 004056F2 in module 'SistemaGestao.exe'. Read of address FFFFFFEC.
```

## Causa
O erro de Access Violation geralmente ocorre por:
1. **DataModule não inicializado** - `dmPrincipal` pode ser nil
2. **Conexão com banco não estabelecida** - Query falha ao executar
3. **Nomes de campos incorretos** - SQL tentando acessar campos inexistentes
4. **Objetos não inicializados** - `FListaClientes` ou `FClienteAtual` podem ser nil

## Soluções Aplicadas

### 1. Correção dos Nomes dos Campos
- **Antes**: `SELECT id, nome FROM clientes`
- **Depois**: `SELECT ID_CLIENTE, NOME_RAZAO FROM CLIENTES`

### 2. Verificações de Segurança Adicionadas
```pascal
// Verificar se o DataModule está disponível
if not Assigned(dmPrincipal) then
begin
  ShowMessage('DataModule não está inicializado!');
  Exit;
end;
```

### 3. Tratamento de Erros Melhorado
- Adicionado `try-except` com mensagens específicas
- Verificação de objetos antes de usar
- Liberação correta de memória

### 4. Métodos Corrigidos
- `ListarClientes` - Nomes de campos corretos
- `BuscarCliente` - Todos os campos da tabela
- `CarregarClientes` - Verificações de segurança

## Como Testar

### 1. Verificar se a tabela existe
Execute o script SQL:
```sql
SELECT * FROM CLIENTES LIMIT 1;
```

### 2. Testar DataModule
Adicione este código temporariamente no FormCreate:
```pascal
procedure TestarDataModule;
begin
  if not Assigned(dmPrincipal) then
    ShowMessage('DataModule não inicializado!')
  else if not dmPrincipal.NDConnection.Connected then
    ShowMessage('Conexão não ativa!')
  else
    ShowMessage('DataModule OK!');
end;
```

### 3. Verificar Ordem de Criação
Certifique-se de que o DataModule é criado antes da tela de clientes:
```pascal
// No projeto principal
Application.CreateForm(TdmPrincipal, dmPrincipal);
Application.CreateForm(TfrmClientes, frmClientes);
```

## Arquivos Modificados
- `uDataModule.pas` - Correção dos métodos de cliente
- `uClientes.pas` - Verificações de segurança adicionadas

## Próximos Passos
1. Execute o script `criar_tabela_clientes.sql`
2. Teste a abertura da tela de clientes
3. Se ainda houver erro, verifique a ordem de criação dos forms
