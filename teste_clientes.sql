-- Script para inserir clientes de teste
-- Execute este script no PostgreSQL

-- Limpar dados existentes (opcional)
-- DELETE FROM CLIENTES;

-- Inserir clientes de exemplo futurísticos
INSERT INTO CLIENTES (TIPO_PESSOA, NOME_RAZAO, APELIDO_FANTASIA, CPF_CNPJ, EMAIL, TELEFONE, CELULAR, ENDERECO, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, UF, CEP, ATIVO) 
VALUES 
('F', 'ALEXANDER CYBER', 'Alex', '12345678901', 'alex@cyber.com', '11999999999', '11888888888', 'Rua das Flores', '123', 'Apto 45', 'Centro', 'São Paulo', 'SP', '01234567', 'S'),
('F', 'NOVA STAR', 'Nova', '98765432100', 'nova@star.com', '11988888888', '11777777777', 'Av. Paulista', '456', 'Casa 2', 'Bela Vista', 'São Paulo', 'SP', '01310100', 'S'),
('J', 'QUANTUM TECH LTDA', 'Quantum', '12345678000195', 'contato@quantum.com', '11333333333', '11222222222', 'Rua Comercial', '789', 'Sala 100', 'Vila Madalena', 'São Paulo', 'SP', '05433000', 'S'),
('F', 'NEXUS PRIME', 'Nexus', '11122233344', 'nexus@prime.com', '11977777777', '11666666666', 'Rua da Paz', '321', '', 'Jardins', 'São Paulo', 'SP', '01452000', 'N'),
('J', 'CYBER DYNAMICS S.A.', 'Cyber Dynamics', '98765432000123', 'info@cyber.com', '11555555555', '11444444444', 'Av. Faria Lima', '1000', 'Conjunto 200', 'Itaim Bibi', 'São Paulo', 'SP', '04538132', 'S'),
('F', 'AURORA SYSTEMS', 'Aurora', '55566677788', 'aurora@systems.com', '11966666666', '11555555555', 'Rua das Palmeiras', '555', 'Casa 10', 'Vila Olímpia', 'São Paulo', 'SP', '04551000', 'S'),
('J', 'NEXUS CONSULTORIA', 'Nexus Consultoria', '11111111000111', 'contato@nexus.com', '11444444444', '11333333333', 'Av. Brigadeiro', '200', 'Sala 50', 'Jardins', 'São Paulo', 'SP', '01452000', 'S'),
('F', 'PHOENIX RISING', 'Phoenix', '22233344455', 'phoenix@rising.com', '11955555555', '11444444444', 'Rua Phoenix', '777', 'Torre A', 'Cyber City', 'São Paulo', 'SP', '04560000', 'S'),
('J', 'STARFLEET CORP', 'Starfleet', '33344455500166', 'info@starfleet.com', '11444444444', '11333333333', 'Av. Enterprise', '1001', 'Deck 1', 'Space District', 'São Paulo', 'SP', '04570000', 'S'),
('F', 'MATRIX MASTER', 'Matrix', '44455566677', 'matrix@master.com', '11933333333', '11222222222', 'Rua Matrix', '999', 'Neo Tower', 'Digital Zone', 'São Paulo', 'SP', '04580000', 'S'),
('J', 'CYBERNETICS INC', 'Cybernetics', '55566677700188', 'contact@cybernetics.com', '11222222222', '11111111111', 'Av. Cyber', '2000', 'Floor 42', 'Tech Hub', 'São Paulo', 'SP', '04590000', 'S'),
('F', 'QUANTUM LEAP', 'Quantum', '66677788899', 'quantum@leap.com', '11911111111', '11000000000', 'Rua Quantum', '3000', 'Lab 1', 'Science Park', 'São Paulo', 'SP', '04600000', 'S');

-- Verificar se foram inseridos
SELECT 'Total de clientes inseridos: ' || COUNT(*) as resultado FROM CLIENTES;

-- Mostrar resumo dos clientes
SELECT 
    ID_CLIENTE,
    NOME_RAZAO,
    TIPO_PESSOA,
    CPF_CNPJ,
    EMAIL,
    TELEFONE,
    CIDADE,
    UF,
    ATIVO
FROM CLIENTES 
ORDER BY NOME_RAZAO;
