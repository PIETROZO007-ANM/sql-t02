--Criando um banco de dados
CREATE DATABASE sistemadefarmacia;
--
USE farmacia;


-- Criando uma tabela no banco de dados
CREATE TABLE farmacia (
    cnpj BIGINT PRIMARY KEY,
    nomefarmacia VARCHAR(255) NOT NULL,
    telefone INT,
    rua VARCHAR(255) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    complemento VARCHAR(100),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado CHAR(2) NOT NULL
    cep BIGINT NOT NULL
);


--criando nova tabela
CREATE TABLE farmaceutico(
    rg INT PRIMARY KEY,
    nomefarmaceutico VARCHAR(255) NOT NULL,
    cnpj_farmacia CHAR(14),
    FOREIGN KEY (cnpj_farmacia)  
        REFERENCES farmacia(cnpj)
);


--criando terceira tabela
CREATE TABLE produto(
    codproduto INT PRIMARY KEY,
    quantproduto INT NOT NULL,
    valorproduto DECIMAL(10,2) NOT NULL,
    cnpj_farmacia CHAR(14),
    FOREIGN KEY (cnpj_farmacia)
        REFERENCES farmacia(cnpj)
);






--Inserir Varios dados na primeira tabela
INSERT INTO farmacia(
    cnpj,
    nome_farmacia,
    telefone,
    rua,
    numero,
    complemento,
    bairro,
    cidade,
    estado_uf,
    cep
)
VALUES(
    '1111111000111',
    'Farmácia Popular',
    11999990001,
    'Av. Brasil',
    '1000',
    NULL,
    'Jardins',
    'São Paulo',
    'SP',
    '01452000'
),
(
    '22222222000122',
    'Drogaria Vida',
    11888887777,
    'Rua Central',
    '45',
    'Sala 2',
    'Centro',
    'Campinas',
    'SP',
    '13010000'
),
(
    '33333333000133',
    'Farmácia Bem Estar',
    11777776666,
    'Rua Saúde',
    '789',
    NULL,
    'Vila Nova',
    'Santos',
    'SP',
    '11015000'
);

--Inserindo dado da tabela farmaceutico(FK foi referenciado)
INSERT INTO farmaceutico(
    rg,
    nomefarmaceutico,
    cnpj_farmacia
)
VALUES(
    12345678,
    'João Carlos da Silva',
    '1111111000111'
);

--Inserindo dados na tabela de produto
INSERT INTO produto(S
    quantproduto,
    valorproduto,
    cnpj_farmacia
)
VALUES(
    50,
    19.90,
    '1111111000111'
);

--Alterar coluna data 
ALTER TABLE farmacia
MODIFY cep CHAR(8) NOT NULL;

--Alterando outra coluna
ALTER TABLE produto
MODIFY codproduto INT AUTO_INCREMENT;

--Alterando um dado específico de uma coluna
UPDATE farmacia
SET telefone = 11987654321
WHERE cnpj = '12345678000199';

--Alterar telefone para bigint, assim ele aceite números com 9
ALTER TABLE farmacia
MODIFY telefone BIGINT NOT NULL;

--Listando todos os dados de uma tabela
SELECT *
FROM farmacia;

--Listando os dados de duas colunas
SELECT nome_farmacia, cidade
FROM farmacia;

--Listando com filtro
SELECT *
FROM farmacia
WHERE cidade = 'São paulo';

--Listar com comparação
SELECT *
FROM produto
WHERE quantproduto > 20;

SELECT *
FROM farmacia
WHERE cidade = 'São Paulo'
AND bairro = 'Jardins';


SELECT * 
FROM farmacia
WHERE cidade = 'São Paulo'
OR cidade = 'Campinas';


SELECT * 
FROM produto
WHERE valorproduto BETWEEN 10 AND 50;


--Busca por texto
SELECT * 
FROM farmacia
WHERE nome_farmacia LIKE 'Farmácia%';


--Busca por palavra específica
SELECT * 
FROM farmacia
WHERE nome_farmacia LIKE '%Vida%';


--Ordem ascendente
SELECT *
FROM farmacia
ORDER BY nome_farmacia ASC;


--Ordem descendente/decrescente
SELECT * 
FROM farmacia
ORDER BY cidade DESC;


--limite de registros
SELECT *
FROM farmacia
LIMIT 2;

--Mostrando, por exemplo, o produto mais barato
SELECT *
FROM produto
ORDER BY valorproduto ASC
LIMIT 1;
 
-- where, order by, limit (combinados)
SELECT *
FROM farmacia
WHERE cidade = 'São Paulo'
ORDER BY nomefarmacia
LIMIT 2;

--Join relacionando tabelas
SELECT p.codproduto, p.valorproduto, fa.nome_farmacia
FROM produto p
JOIN farmacia fa ON p.cnpj_farmacia = fa.cnpj;

--Inner Join - Farmacêutico e Farmácia
SELECT
    farmaceutico.nomefarmaceutico,
    farmacia.nome_farmacia,
    farmacia.cidade
FROM farmaceutico
INNER JOIN farmacia
ON farmaceutico.cnpj_farmacia = farmacia.cnpj;

--Inner Join + Where
SELECT
    p.codproduto,
    p.valorproduto
FROM produto p
INNER JOIN farmacia f
ON p.cnpj_farmacia = f.cnpj
WHERE f.nome_farmacia = 'Farmácia Popular';

--Inner Join + Order By
SELECT
    p.codproduto,
    p.valorproduto,
    f.nome_farmacia
FROM produto p
INNER JOIN farmacia f
ON p.cnpj_farmacia = f.cnpj
ORDER BY p.valorproduto ASC;

--Deletar um dado da tabela(Tente apagar sempre pela PRIMARY KEY)
DELETE FROM farmacia
WHERE cnpj = '12345678000199'


--Deletar a tabela do banco de dados
DROP TABLE farmacia;

DROP DATABASE sistemadefarmacia;


--Criando novo usuário no banco de dados 
CREATE USER 'usuario_farmacia'@'localhost'
IDENTIFIED BY 'senha123';

--Concedendo permissões - total
GRANT ALL PRIVILEGES
ON sistemadefarmacia.*
TO 'usuario_farmacia'@'localhost';

GRANT select
ON sistemadefarmacia.*
TO 'usuario_farmacia'@'localhost';
 
--Concedendo permissões específicas
GRANT select, INSERT
ON sistemadefarmacia.*
TO 'usuario_farmacia'@'localhost';
 
--Revogando permissões de um usuário
REVOKE INSERT
ON sistemadefarmacia.*
FROM 'usuario_farmacia'@'localhost';
 
--Revogando todas as permissões do ussuário
REVOKE ALL PRIVILEGES
ON sistemadefarmacia.*
FROM  'usuario_farmacia'@'localhost';

--Excluíndo usuário
DROP USER 'usuario_farmacia'@'localhost';