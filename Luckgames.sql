CREATE TABLE clientes(
    ID_Cliente INT PRIMARY KEY,
    nome VARCHAR NOT NULL,
    telefone INT
    CPF INT NOT NULL
);
CREATE TABLE aparelhos(
    ID_aparelho INT PRIMARY KEY,
    marca VARCHAR NOT NULL,
    tipo VARCHAR NOT NULL,
    num_serie VARCHAR NOT NULL,
    modelo VARCHAR,
    data_entrada INT DATETIME,
    descricao_problema VARCHAR,
    FK_cliente_id INT,
    FOREIGN KEY (FK_cliente_id) REFERENCES clientes(ID_Cliente)
);
CREATE TABLE funcionarios(
    id_funcinario INT PRIMARY KEY,
    nome_funcionario VARCHAR (255) NOT NULL,
    cargo VARCHAR, 
    telefone INT NOT NULL,
    tipo_acesso VARCHAR NOT NULL,
    senha INT NOT NULL
);
  

