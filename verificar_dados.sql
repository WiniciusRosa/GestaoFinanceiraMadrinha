-- Script para verificar dados na tabela CLIENTES
-- Execute este script no PostgreSQL

-- Verificar se a tabela existe e tem dados
SELECT 'Verificando tabela CLIENTES...' as status;

-- Contar total de registros
SELECT 'Total de registros: ' || COUNT(*) as total FROM CLIENTES;

-- Mostrar estrutura da tabela
SELECT column_name, data_type, is_nullable 
FROM information_schema.columns 
WHERE table_name = 'clientes' 
ORDER BY ordinal_position;

-- Mostrar todos os dados
SELECT 
    ID_CLIENTE,
    NOME_RAZAO,
    TIPO_PESSOA,
    CPF_CNPJ,
    EMAIL,
    TELEFONE,
    CELULAR,
    CIDADE,
    UF,
    ATIVO
FROM CLIENTES 
ORDER BY NOME_RAZAO
LIMIT 10;
