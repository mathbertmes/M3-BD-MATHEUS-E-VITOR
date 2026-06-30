DROP SCHEMA IF EXISTS aluguel_carros;
CREATE SCHEMA aluguel_carros;
USE aluguel_carros;

-- ---------------------------------------- Tabelas ----------------------------------------

CREATE TABLE Marca (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Modelo (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    id_marca BIGINT NOT NULL,

    CONSTRAINT fk_modelo_marca FOREIGN KEY (id_marca) REFERENCES Marca(id)
);

CREATE TABLE Categoria (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255),
    valor_diaria DECIMAL(10,2) NOT NULL
);

CREATE TABLE Filial (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE
);

CREATE TABLE Endereco_filial (
	id_filial BIGINT PRIMARY KEY,
    rua VARCHAR(50) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep CHAR(8) NOT NULL,
    complemento VARCHAR(100),

    CONSTRAINT fk_endereco_filial FOREIGN KEY (id_filial) REFERENCES Filial(id)
);

CREATE TABLE Telefone_filial (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(20) NOT NULL,
    id_filial BIGINT NOT NULL,

    CONSTRAINT fk_telefone_filial FOREIGN KEY (id_filial) REFERENCES Filial(id)
);

CREATE TABLE Funcionario (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    cargo VARCHAR(50) NOT NULL,
    id_filial BIGINT NOT NULL,

    CONSTRAINT fk_funcionario_filial FOREIGN KEY (id_filial) REFERENCES Filial(id)
);

CREATE TABLE Telefone_funcionario (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(20) NOT NULL,
    id_funcionario BIGINT NOT NULL,

    CONSTRAINT fk_telefone_funcionario FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id)
);

CREATE TABLE Cliente (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    cnh CHAR(11) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Endereco_cliente (
	id_cliente BIGINT PRIMARY KEY,
    rua VARCHAR(50) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    bairro VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep CHAR(8) NOT NULL,
    complemento VARCHAR(100),

    CONSTRAINT fk_endereco_cliente FOREIGN KEY (id_cliente) REFERENCES Cliente(id)
);

CREATE TABLE Telefone_cliente (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(20) NOT NULL,
    id_cliente BIGINT NOT NULL,

    CONSTRAINT fk_telefone_cliente FOREIGN KEY (id_cliente) REFERENCES Cliente(id)
);

CREATE TABLE Veiculo (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    placa CHAR(7) NOT NULL UNIQUE,
    cor VARCHAR(30) NOT NULL,
    quilometragem INT NOT NULL DEFAULT 0,
    ano YEAR NOT NULL,
    status_veiculo ENUM(
        'Disponível',
        'Alugado',
        'Manutenção'
    ) NOT NULL,

    id_modelo BIGINT NOT NULL,
    id_categoria BIGINT NOT NULL,
    id_filial BIGINT NOT NULL,

    CONSTRAINT fk_veiculo_modelo FOREIGN KEY (id_modelo) REFERENCES Modelo(id),
    CONSTRAINT fk_veiculo_categoria FOREIGN KEY (id_categoria) REFERENCES Categoria(id),
    CONSTRAINT fk_veiculo_filial FOREIGN KEY (id_filial) REFERENCES Filial(id)
);

CREATE TABLE Locacao (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    data_locacao DATE NOT NULL,
    data_retirada DATE NOT NULL,
    data_prevista_devolucao DATE NOT NULL,
    data_devolucao DATE,
    valor_total DECIMAL(10,2) NOT NULL,
    status_locacao ENUM(
        'Ativa',
        'Finalizada',
        'Cancelada'
    ) NOT NULL,

    id_cliente BIGINT NOT NULL,
    id_veiculo BIGINT NOT NULL,
    id_funcionario BIGINT NOT NULL,

    CONSTRAINT fk_locacao_cliente FOREIGN KEY (id_cliente) REFERENCES Cliente(id),
    CONSTRAINT fk_locacao_veiculo FOREIGN KEY (id_veiculo) REFERENCES Veiculo(id),
    CONSTRAINT fk_locacao_funcionario FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id)
);

CREATE TABLE Pagamento (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    valor DECIMAL(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,
    forma_pagamento ENUM(
        'Dinheiro',
        'Pix',
        'Cartão de Débito',
        'Cartão de Crédito',
        'Boleto'
    ) NOT NULL,

    status_pagamento ENUM(
        'Pendente',
        'Pago',
        'Cancelado'
    ) NOT NULL,

    id_locacao BIGINT NOT NULL,

    CONSTRAINT fk_pagamento_locacao FOREIGN KEY (id_locacao) REFERENCES Locacao(id)
);

-- ---------------------------------------- Inserts ----------------------------------------

INSERT INTO Marca (nome) VALUES
('Toyota'),
('Chevrolet'),
('Volkswagen'),
('Fiat'),
('Hyundai');

INSERT INTO Modelo (nome, id_marca) VALUES
('Corolla', 1),
('Hilux', 1),
('Onix', 2),
('Tracker', 2),
('Polo', 3),
('T-Cross', 3),
('Argo', 4),
('HB20', 5);

INSERT INTO Categoria (nome, descricao, valor_diaria) VALUES
('Hatch', 'Veículos compactos', 120.00),
('Sedã', 'Veículos sedã', 180.00),
('SUV', 'Veículos utilitários esportivos', 250.00),
('Picape', 'Veículos utilitários de carga', 320.00);

INSERT INTO Filial (nome, cnpj) VALUES
('Tijucas', '12345678000190'),
('Itapema', '98765432000110'),
('Itajaí', '45678912000155');

INSERT INTO Endereco_filial (id_filial, rua, numero, bairro, cidade, estado, cep, complemento) VALUES
(1, 'Avenida Bayer Filho', '50', 'Centro', 'Tijucas', 'SC', '88200000', NULL),
(2, 'Rua 236', '120', 'Meia Praia', 'Itapema', 'SC', '88220000', 'Sala 02'),
(3, 'Rua Hercílio Luz', '890', 'Centro', 'Itajaí', 'SC', '88301000', NULL);

INSERT INTO Telefone_filial (numero, id_filial) VALUES
('4832631000', 1),
('48999887766', 1),
('4733672200', 2),
('47999112233', 2),
('4733445500', 3);

INSERT INTO Funcionario (nome, cpf, cargo, id_filial) VALUES
('Vitor Hugo Reis de Jesus', '12345678901', 'Gerente', 1),
('Júlia Silveira de Jesus', '23456789012', 'Atendente', 1),
('Matheus Souza Bertemes', '34567890123', 'Gerente', 2),
('Mariana dos Santos', '45678901234', 'Atendente', 2),
('Maurício Pasetto de Freitas', '56789012345', 'Gerente', 3),
('Gabriel da Luz', '67890123456', 'Atendente', 3);

INSERT INTO Telefone_funcionario (numero, id_funcionario) VALUES
('48999990001', 1),
('48999880011', 1),
('48999990002', 2),
('47999990003', 3),
('47999887744', 4),
('47999990005', 5),
('47999990006', 6);

INSERT INTO Cliente (nome, cpf, cnh, email) VALUES
('Kauã Betineli Correia', '11122233344', '12345678901', 'kaua@gmail.com'),
('Germano Rodrigues Gomes', '22233344455', '23456789012', 'germano@gmail.com'),
('Carlos Vinícius Espíndola', '33344455566', '34567890123', 'carlos.vinicius@gmail.com'),
('Mariany Santos Laus', '44455566677', '45678901234', 'mariany@gmail.com'),
('Marcos Vinícius Tomazi', '55566677788', '56789012345', 'marcos@gmail.com'),
('Luiza Pasquini', '66677788899', '67890123456', 'luiza@gmail.com');

INSERT INTO Endereco_cliente (id_cliente, rua, numero, bairro, cidade, estado, cep, complemento) VALUES
(1, 'Rua Avelino José da Silva', '150', 'Universitário', 'Tijucas', 'SC', '88200000', 'Casa'),
(2, 'Rua 700', '90', 'Centro', 'Balneário Camboriú', 'SC', '88330000', NULL),
(3, 'Rua José Manoel Reis', '87', 'Centro', 'Tijucas', 'SC', '88200000', NULL),
(4, 'Rua José Manoel Reis', '87', 'Centro', 'Tijucas', 'SC', '88200000', NULL),
(5, 'Rua Indaial', '1200', 'São João', 'Itajaí', 'SC', '88304000', 'Casa'),
(6, 'Rua das Flores', '55', 'Centro', 'Tijucas', 'SC', '88200000', NULL);

INSERT INTO Telefone_cliente (numero, id_cliente) VALUES
('48999991111', 1),
('48999882222', 1),
('47999996666', 2),
('48999994444', 3),
('48999993333', 3),
('48999993333', 4),
('48999994444', 4),
('47999997777', 5),
('48999998888', 6);

INSERT INTO Veiculo (placa, cor, quilometragem, ano, status_veiculo, id_modelo, id_categoria, id_filial) VALUES
('ABC1D23', 'Prata', 35000, 2022, 'Disponível', 1, 2, 1),
('BCD2E34', 'Branco', 12000, 2023, 'Alugado', 3, 1, 1),
('CDE3F45', 'Preto', 8000, 2024, 'Disponível', 6, 3, 2),
('DEF4G56', 'Branco', 41000, 2021, 'Disponível', 2, 4, 2),
('EFG5H67', 'Vermelho', 15000, 2023, 'Disponível', 8, 1, 3),
('FGH6I78', 'Preto', 26000, 2022, 'Disponível', 5, 1, 3),
('GHI7J89', 'Branco', 6000, 2024, 'Alugado', 4, 3, 2),
('HIJ8K90', 'Prata', 9000, 2024, 'Disponível', 7, 1, 1);

INSERT INTO Locacao (data_locacao, data_retirada, data_prevista_devolucao, data_devolucao, valor_total,
	status_locacao, id_cliente, id_veiculo, id_funcionario) VALUES
('2025-06-01', '2025-06-01', '2025-06-05', '2025-06-05', 720, 'Finalizada', 1, 1, 1),
('2025-06-10', '2025-06-10', '2025-06-15', NULL, 600, 'Ativa', 2, 2, 2),
('2025-06-12', '2025-06-12', '2025-06-16', '2025-06-15', 500, 'Finalizada', 3, 3, 3),
('2025-06-18', '2025-06-18', '2025-06-20', NULL, 640, 'Cancelada', 4, 4, 4),
('2025-06-22', '2025-06-22', '2025-06-28', NULL, 1750, 'Ativa', 5, 7, 5),
('2025-06-25', '2025-06-25', '2025-06-27', '2025-06-27', 240, 'Finalizada', 6, 6, 6);

INSERT INTO Pagamento (valor, data_pagamento, forma_pagamento, status_pagamento, id_locacao) VALUES
(720, '2025-06-01', 'Cartão de Crédito', 'Pago', 1),
(300, '2025-06-10', 'Pix', 'Pendente', 2),
(500, '2025-06-12', 'Dinheiro', 'Pago', 3),
(640, '2025-06-18', 'Boleto', 'Cancelado', 4),
(875, '2025-06-22', 'Cartão de Débito', 'Pendente',5),
(240, '2025-06-25', 'Pix', 'Pago', 6);
