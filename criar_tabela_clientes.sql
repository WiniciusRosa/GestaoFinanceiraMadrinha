-- Script para criar a tabela CLIENTES no PostgreSQL
-- Execute este script no seu banco postgres

-- Criar a sequência personalizada
CREATE SEQUENCE IF NOT EXISTS CLIENTES_id_seq START 1;

CREATE TABLE IF NOT EXISTS CLIENTES (
    ID_CLIENTE          SERIAL PRIMARY KEY,
    TIPO_PESSOA         CHAR(1) NOT NULL CHECK (TIPO_PESSOA IN ('F', 'J')), -- 'F' para Física, 'J' para Jurídica
    NOME_RAZAO          VARCHAR(200) NOT NULL,
    APELIDO_FANTASIA    VARCHAR(150),
    CPF_CNPJ            VARCHAR(20) NOT NULL UNIQUE,
    EMAIL               VARCHAR(150),
    TELEFONE            VARCHAR(20),
    CELULAR             VARCHAR(20),
    ENDERECO            VARCHAR(500),
    NUMERO              VARCHAR(10),
    COMPLEMENTO         VARCHAR(500),
    BAIRRO              VARCHAR(500),
    CIDADE              VARCHAR(500),
    UF                  CHAR(2),
    CEP                 VARCHAR(15),
    ATIVO               CHAR(1) NOT NULL DEFAULT 'S' CHECK (ATIVO IN ('S', 'N')), -- 'S' para Sim, 'N' para Não
    DATA_CRIACAO        TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    DATA_ATUALIZACAO    TIMESTAMPTZ,
    CRIADO_POR          INTEGER, -- Assumindo que será o ID de um usuário. Adicionar FOREIGN KEY depois.
    ATUALIZADO_POR      INTEGER  -- Assumindo que será o ID de um usuário. Adicionar FOREIGN KEY depois.
);

-- Vincular a sequência ao campo ID_CLIENTE
ALTER SEQUENCE CLIENTES_id_seq OWNED BY CLIENTES.ID_CLIENTE;

-- Inserir um cliente de teste
INSERT INTO CLIENTES (TIPO_PESSOA, NOME_RAZAO, APELIDO_FANTASIA, CPF_CNPJ, EMAIL, TELEFONE, CELULAR, ENDERECO, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, UF, CEP, ATIVO) 
VALUES ('F', 'João Silva', 'João', '12345678901', 'joao@email.com', '11999999999', '11888888888', 'Rua das Flores', '123', 'Apto 45', 'Centro', 'São Paulo', 'SP', '01234567', 'S');

-- Verificar se foi inserido
SELECT * FROM CLIENTES;

-- Comentário na tabela
COMMENT ON TABLE CLIENTES IS 'Tabela de clientes físicos e jurídicos';
COMMENT ON COLUMN CLIENTES.TIPO_PESSOA IS 'F para Pessoa Física, J para Pessoa Jurídica';
COMMENT ON COLUMN CLIENTES.ATIVO IS 'S para Ativo, N para Inativo';
