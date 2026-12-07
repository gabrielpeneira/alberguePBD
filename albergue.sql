CREATE DATABASE albergue;
USE albergue;

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    documento VARCHAR(20) NOT NULL
);

CREATE TABLE quarto (
    id_quarto INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(10) NOT NULL UNIQUE,
    capacidade INT NOT NULL,
    possui_banheiro BOOLEAN NOT NULL,
    CHECK (capacidade IN (4, 8, 12)),
    CHECK ((capacidade = 8 AND possui_banheiro = FALSE)
        OR (capacidade IN (4, 12) AND possui_banheiro = TRUE))
);

CREATE TABLE vaga (
    id_vaga INT AUTO_INCREMENT PRIMARY KEY,
    id_quarto INT NOT NULL,
    numero_vaga INT NOT NULL,
    tipo_cama VARCHAR(20) NOT NULL,
    posicao_cama VARCHAR(20),
    valor_diaria DECIMAL(10,2) NOT NULL,
    ativa BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY (id_quarto) REFERENCES quarto(id_quarto)
);

CREATE TABLE caracteristica (
    id_caracteristica INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE vaga_caracteristica (
    id_vaga INT NOT NULL,
    id_caracteristica INT NOT NULL,
    PRIMARY KEY (id_vaga, id_caracteristica),
    FOREIGN KEY (id_vaga) REFERENCES vaga(id_vaga),
    FOREIGN KEY (id_caracteristica) REFERENCES caracteristica(id_caracteristica)
);

CREATE TABLE reserva (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_hora_reserva DATETIME NOT NULL,
    data_hora_inicio DATETIME NOT NULL,
    data_hora_fim DATETIME NOT NULL,
    qtd_diarias INT NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVA',
    data_hora_cancelamento DATETIME,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    CHECK (TIME(data_hora_inicio) = '12:00:00'),
    CHECK (TIME(data_hora_fim) = '12:00:00'),
    CHECK (data_hora_fim > data_hora_inicio),
    CHECK (status IN ('ATIVA', 'CANCELADA'))
);

CREATE TABLE reserva_vaga (
    id_reserva INT NOT NULL,
    id_vaga INT NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_reserva, id_vaga),
    FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva),
    FOREIGN KEY (id_vaga) REFERENCES vaga(id_vaga)
);

CREATE TABLE pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_reserva INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    bandeira_cartao VARCHAR(20) NOT NULL,
    codigo_transacao VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL,
    data_hora_pagamento DATETIME NOT NULL,
    FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva)
);


INSERT INTO cliente (nome, email, telefone, documento) VALUES
('Ana Souza', 'ana@email.com', '21999990001', '11111111111'),
('Bruno Lima', 'bruno@email.com', '21999990002', '22222222222'),
('Carla Dias', 'carla@email.com', '21999990003', '33333333333');

INSERT INTO quarto (id_quarto, numero, capacidade, possui_banheiro) VALUES
(1, '101', 4, TRUE),
(2, '102', 8, FALSE),
(3, '103', 12, TRUE);

INSERT INTO vaga (id_vaga, id_quarto, numero_vaga, tipo_cama, posicao_cama, valor_diaria) VALUES
(1, 1, 1, 'Beliche', 'Embaixo', 60.00),
(2, 1, 2, 'Beliche', 'Em cima', 55.00),
(3, 1, 3, 'Beliche', 'Embaixo', 60.00),
(4, 1, 4, 'Beliche', 'Em cima', 55.00),
(5, 2, 1, 'Beliche', 'Embaixo', 45.00),
(6, 2, 2, 'Beliche', 'Em cima', 40.00),
(7, 2, 3, 'Beliche', 'Embaixo', 45.00),
(8, 3, 1, 'Beliche', 'Embaixo', 50.00),
(9, 3, 2, 'Beliche', 'Em cima', 45.00),
(10, 3, 3, 'Beliche', 'Embaixo', 50.00);

INSERT INTO caracteristica (id_caracteristica, descricao) VALUES
(1, 'Perto da porta'),
(2, 'Perto da janela'),
(3, 'Sol da manha'),
(4, 'Quarto sem sol');

INSERT INTO vaga_caracteristica (id_vaga, id_caracteristica) VALUES
(1, 1), (1, 3),
(2, 1),
(3, 2), (3, 3),
(4, 2),
(5, 4),
(6, 2), (6, 4),
(7, 4),
(8, 2), (8, 3),
(9, 3),
(10, 1);

INSERT INTO reserva (id_cliente, data_hora_reserva, data_hora_inicio, data_hora_fim, qtd_diarias, valor_total, status) VALUES
(1, '2026-12-01 10:00:00', '2027-01-10 12:00:00', '2027-01-13 12:00:00', 3, 345.00, 'ATIVA');

INSERT INTO reserva_vaga (id_reserva, id_vaga, valor_diaria) VALUES
(1, 1, 60.00),
(1, 2, 55.00);

INSERT INTO pagamento (id_reserva, valor, bandeira_cartao, codigo_transacao, status, data_hora_pagamento) VALUES
(1, 345.00, 'VISA', 'TX0001', 'APROVADO', '2026-12-01 10:05:00');


INSERT INTO cliente (nome, email, telefone, documento) VALUES
('Diego Rocha', 'diego@email.com', '21999990004', '44444444444');

INSERT INTO reserva (id_cliente, data_hora_reserva, data_hora_inicio, data_hora_fim, qtd_diarias, valor_total, status) VALUES
(2, '2026-12-02 15:00:00', '2027-01-11 12:00:00', '2027-01-12 12:00:00', 1, 45.00, 'ATIVA');

INSERT INTO reserva_vaga (id_reserva, id_vaga, valor_diaria) VALUES
(2, 5, 45.00);

INSERT INTO pagamento (id_reserva, valor, bandeira_cartao, codigo_transacao, status, data_hora_pagamento) VALUES
(2, 45.00, 'MASTERCARD', 'TX0002', 'APROVADO', '2026-12-02 15:03:00');


SELECT * FROM cliente;

SELECT r.id_reserva, c.nome, r.data_hora_inicio, r.data_hora_fim, r.valor_total, r.status
FROM reserva r
JOIN cliente c ON c.id_cliente = r.id_cliente;

SELECT v.id_vaga, q.numero AS quarto, v.tipo_cama, v.posicao_cama, c.descricao
FROM vaga v
JOIN quarto q ON q.id_quarto = v.id_quarto
JOIN vaga_caracteristica vc ON vc.id_vaga = v.id_vaga
JOIN caracteristica c ON c.id_caracteristica = vc.id_caracteristica
ORDER BY v.id_vaga;

SELECT q.numero AS quarto, q.possui_banheiro, v.id_vaga, v.numero_vaga, v.tipo_cama, v.posicao_cama, v.valor_diaria
FROM vaga v
JOIN quarto q ON q.id_quarto = v.id_quarto
WHERE v.ativa = TRUE
AND v.id_vaga NOT IN (
    SELECT rv.id_vaga
    FROM reserva_vaga rv
    JOIN reserva r ON r.id_reserva = rv.id_reserva
    WHERE r.status = 'ATIVA'
    AND r.data_hora_inicio < '2027-01-13 12:00:00'
    AND r.data_hora_fim > '2027-01-10 12:00:00'
);

SELECT q.numero AS quarto, v.id_vaga, v.numero_vaga, v.tipo_cama, v.posicao_cama, v.valor_diaria
FROM vaga v
JOIN quarto q ON q.id_quarto = v.id_quarto
WHERE v.ativa = TRUE
AND q.possui_banheiro = TRUE
AND v.id_vaga NOT IN (
    SELECT rv.id_vaga
    FROM reserva_vaga rv
    JOIN reserva r ON r.id_reserva = rv.id_reserva
    WHERE r.status = 'ATIVA'
    AND r.data_hora_inicio < '2027-01-13 12:00:00'
    AND r.data_hora_fim > '2027-01-10 12:00:00'
);

SELECT q.numero AS quarto, v.id_vaga, v.numero_vaga, v.tipo_cama, v.posicao_cama, v.valor_diaria
FROM vaga v
JOIN quarto q ON q.id_quarto = v.id_quarto
JOIN vaga_caracteristica vc ON vc.id_vaga = v.id_vaga
JOIN caracteristica c ON c.id_caracteristica = vc.id_caracteristica
WHERE v.ativa = TRUE
AND c.descricao = 'Perto da janela'
AND v.id_vaga NOT IN (
    SELECT rv.id_vaga
    FROM reserva_vaga rv
    JOIN reserva r ON r.id_reserva = rv.id_reserva
    WHERE r.status = 'ATIVA'
    AND r.data_hora_inicio < '2027-01-13 12:00:00'
    AND r.data_hora_fim > '2027-01-10 12:00:00'
);


UPDATE cliente
SET telefone = '21988880001'
WHERE id_cliente = 1;

UPDATE vaga
SET valor_diaria = 65.00
WHERE id_vaga = 1;

UPDATE reserva
SET status = 'CANCELADA', data_hora_cancelamento = NOW()
WHERE id_reserva = 2
AND status = 'ATIVA'
AND DATEDIFF(data_hora_inicio, NOW()) >= 3;

UPDATE pagamento
SET status = 'ESTORNADO'
WHERE id_reserva = 2
AND id_reserva IN (SELECT id_reserva FROM reserva WHERE status = 'CANCELADA');


DELETE FROM pagamento WHERE id_reserva = 2;

DELETE FROM reserva_vaga WHERE id_reserva = 2;

DELETE FROM reserva WHERE id_reserva = 2;

DELETE FROM vaga_caracteristica WHERE id_vaga = 10 AND id_caracteristica = 1;

DELETE FROM cliente WHERE id_cliente = 4;

