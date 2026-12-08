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
(10, 3, 3, 'Beliche', 'Embaixo', 50.00),
(11, 2, 4, 'Beliche', 'Em cima', 40.00),
(12, 2, 5, 'Beliche', 'Embaixo', 45.00),
(13, 2, 6, 'Beliche', 'Em cima', 40.00),
(14, 2, 7, 'Beliche', 'Embaixo', 45.00),
(15, 2, 8, 'Beliche', 'Em cima', 40.00),
(16, 3, 4, 'Beliche', 'Em cima', 45.00),
(17, 3, 5, 'Beliche', 'Embaixo', 50.00),
(18, 3, 6, 'Beliche', 'Em cima', 45.00),
(19, 3, 7, 'Beliche', 'Embaixo', 50.00),
(20, 3, 8, 'Beliche', 'Em cima', 45.00),
(21, 3, 9, 'Beliche', 'Embaixo', 50.00),
(22, 3, 10, 'Beliche', 'Em cima', 45.00),
(23, 3, 11, 'Beliche', 'Embaixo', 50.00),
(24, 3, 12, 'Beliche', 'Em cima', 45.00);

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

-- CONSULTA DE DISPONIBILIDADE POR QUARTO
-- A disponibilidade considera as vagas ocupadas em reservas ATIVAS
-- que coincidam com o periodo pesquisado.
SET @data_consulta_inicio = '2027-01-10 12:00:00';
SET @data_consulta_fim = '2027-01-13 12:00:00';
SET @qtd_vagas_desejadas = 1;

SELECT
    q.id_quarto,
    q.numero AS quarto,
    q.capacidade,
    COUNT(v.id_vaga) AS total_vagas_cadastradas,
    SUM(CASE WHEN EXISTS (
        SELECT 1
        FROM reserva_vaga rv
        JOIN reserva r ON r.id_reserva = rv.id_reserva
        WHERE rv.id_vaga = v.id_vaga
          AND r.status = 'ATIVA'
          AND r.data_hora_inicio < @data_consulta_fim
          AND r.data_hora_fim > @data_consulta_inicio
    ) THEN 1 ELSE 0 END) AS vagas_ocupadas,
    SUM(CASE WHEN NOT EXISTS (
        SELECT 1
        FROM reserva_vaga rv
        JOIN reserva r ON r.id_reserva = rv.id_reserva
        WHERE rv.id_vaga = v.id_vaga
          AND r.status = 'ATIVA'
          AND r.data_hora_inicio < @data_consulta_fim
          AND r.data_hora_fim > @data_consulta_inicio
    ) THEN 1 ELSE 0 END) AS vagas_disponiveis
FROM quarto q
JOIN vaga v ON v.id_quarto = q.id_quarto AND v.ativa = TRUE
GROUP BY q.id_quarto, q.numero, q.capacidade
HAVING vagas_ocupadas < q.capacidade
   AND vagas_disponiveis >= @qtd_vagas_desejadas
ORDER BY q.numero;

-- DETALHAMENTO DAS VAGAS LIVRES NO PERIODO PESQUISADO
SELECT
    q.numero AS quarto,
    q.possui_banheiro,
    v.id_vaga,
    v.numero_vaga,
    v.tipo_cama,
    v.posicao_cama,
    v.valor_diaria
FROM vaga v
JOIN quarto q ON q.id_quarto = v.id_quarto
WHERE v.ativa = TRUE
  AND NOT EXISTS (
      SELECT 1
      FROM reserva_vaga rv
      JOIN reserva r ON r.id_reserva = rv.id_reserva
      WHERE rv.id_vaga = v.id_vaga
        AND r.status = 'ATIVA'
        AND r.data_hora_inicio < @data_consulta_fim
        AND r.data_hora_fim > @data_consulta_inicio
  )
ORDER BY q.numero, v.numero_vaga;

-- VAGAS LIVRES SOMENTE EM QUARTOS COM BANHEIRO
SELECT
    q.numero AS quarto,
    v.id_vaga,
    v.numero_vaga,
    v.tipo_cama,
    v.posicao_cama,
    v.valor_diaria
FROM vaga v
JOIN quarto q ON q.id_quarto = v.id_quarto
WHERE v.ativa = TRUE
  AND q.possui_banheiro = TRUE
  AND NOT EXISTS (
      SELECT 1
      FROM reserva_vaga rv
      JOIN reserva r ON r.id_reserva = rv.id_reserva
      WHERE rv.id_vaga = v.id_vaga
        AND r.status = 'ATIVA'
        AND r.data_hora_inicio < @data_consulta_fim
        AND r.data_hora_fim > @data_consulta_inicio
  )
ORDER BY q.numero, v.numero_vaga;

-- VAGAS LIVRES COM A CARACTERISTICA 'PERTO DA JANELA'
SELECT
    q.numero AS quarto,
    v.id_vaga,
    v.numero_vaga,
    v.tipo_cama,
    v.posicao_cama,
    v.valor_diaria
FROM vaga v
JOIN quarto q ON q.id_quarto = v.id_quarto
JOIN vaga_caracteristica vc ON vc.id_vaga = v.id_vaga
JOIN caracteristica c ON c.id_caracteristica = vc.id_caracteristica
WHERE v.ativa = TRUE
  AND c.descricao = 'Perto da janela'
  AND NOT EXISTS (
      SELECT 1
      FROM reserva_vaga rv
      JOIN reserva r ON r.id_reserva = rv.id_reserva
      WHERE rv.id_vaga = v.id_vaga
        AND r.status = 'ATIVA'
        AND r.data_hora_inicio < @data_consulta_fim
        AND r.data_hora_fim > @data_consulta_inicio
  )
ORDER BY q.numero, v.numero_vaga;

-- RESERVA E PAGAMENTO
-- Informe abaixo o cliente, quarto, periodo, quantidade de vagas e pagamento.
SET @id_cliente_reserva = 3;
SET @id_quarto_reserva = 1;
SET @data_inicio_reserva = '2027-02-10 12:00:00';
SET @data_fim_reserva = '2027-02-13 12:00:00';
SET @qtd_vagas_reserva = 1;
SET @bandeira_cartao = 'VISA';
SET @codigo_transacao = 'TX0003';

-- Guarda as vagas livres escolhidas para que a reserva e o pagamento
-- utilizem exatamente as mesmas vagas.
DROP TEMPORARY TABLE IF EXISTS tmp_vagas_reserva;
CREATE TEMPORARY TABLE tmp_vagas_reserva (
    id_vaga INT PRIMARY KEY,
    valor_diaria DECIMAL(10,2) NOT NULL
);

START TRANSACTION;

-- Bloqueia o registro do quarto durante a validacao da reserva.
SET @capacidade_quarto = NULL;
SELECT capacidade
INTO @capacidade_quarto
FROM quarto
WHERE id_quarto = @id_quarto_reserva
FOR UPDATE;

-- Conta as vagas ocupadas no periodo solicitado.
SELECT COUNT(*)
INTO @vagas_ocupadas_reserva
FROM vaga v
WHERE v.id_quarto = @id_quarto_reserva
  AND v.ativa = TRUE
  AND EXISTS (
      SELECT 1
      FROM reserva_vaga rv
      JOIN reserva r ON r.id_reserva = rv.id_reserva
      WHERE rv.id_vaga = v.id_vaga
        AND r.status = 'ATIVA'
        AND r.data_hora_inicio < @data_fim_reserva
        AND r.data_hora_fim > @data_inicio_reserva
  );

-- Seleciona a quantidade solicitada de vagas ainda livres.
INSERT INTO tmp_vagas_reserva (id_vaga, valor_diaria)
SELECT id_vaga, valor_diaria
FROM (
    SELECT
        v.id_vaga,
        v.valor_diaria,
        ROW_NUMBER() OVER (ORDER BY v.id_vaga) AS ordem
    FROM vaga v
    WHERE v.id_quarto = @id_quarto_reserva
      AND v.ativa = TRUE
      AND NOT EXISTS (
          SELECT 1
          FROM reserva_vaga rv
          JOIN reserva r ON r.id_reserva = rv.id_reserva
          WHERE rv.id_vaga = v.id_vaga
            AND r.status = 'ATIVA'
            AND r.data_hora_inicio < @data_fim_reserva
            AND r.data_hora_fim > @data_inicio_reserva
      )
) AS vagas_livres
WHERE ordem <= @qtd_vagas_reserva;

SET @vagas_encontradas = (SELECT COUNT(*) FROM tmp_vagas_reserva);
SET @soma_diarias = (SELECT COALESCE(SUM(valor_diaria), 0) FROM tmp_vagas_reserva);
SET @qtd_diarias_reserva = DATEDIFF(@data_fim_reserva, @data_inicio_reserva);
SET @valor_total_reserva = @soma_diarias * @qtd_diarias_reserva;

-- A reserva so e inserida se a capacidade e a quantidade de vagas
-- fisicamente cadastradas forem suficientes.
INSERT INTO reserva (
    id_cliente, data_hora_reserva, data_hora_inicio, data_hora_fim,
    qtd_diarias, valor_total, status
)
SELECT
    @id_cliente_reserva,
    NOW(),
    @data_inicio_reserva,
    @data_fim_reserva,
    @qtd_diarias_reserva,
    @valor_total_reserva,
    'ATIVA'
WHERE @capacidade_quarto IS NOT NULL
  AND @qtd_vagas_reserva > 0
  AND @qtd_diarias_reserva > 0
  AND @vagas_ocupadas_reserva + @qtd_vagas_reserva <= @capacidade_quarto
  AND @vagas_encontradas = @qtd_vagas_reserva;

-- Guarda se a reserva foi realmente criada.
SET @reserva_criada = ROW_COUNT();
SET @id_reserva_criada = IF(@reserva_criada = 1, LAST_INSERT_ID(), NULL);

-- Vincula as vagas somente se a reserva tiver sido criada.
INSERT INTO reserva_vaga (id_reserva, id_vaga, valor_diaria)
SELECT @id_reserva_criada, id_vaga, valor_diaria
FROM tmp_vagas_reserva
WHERE @reserva_criada = 1;

-- Registra o pagamento somente se a reserva tiver sido criada.
INSERT INTO pagamento (
    id_reserva, valor, bandeira_cartao, codigo_transacao,
    status, data_hora_pagamento
)
SELECT
    @id_reserva_criada,
    @valor_total_reserva,
    @bandeira_cartao,
    @codigo_transacao,
    'APROVADO',
    NOW()
WHERE @reserva_criada = 1;

COMMIT;

-- Informa se a reserva e o pagamento foram realizados.
SELECT
    CASE
        WHEN @reserva_criada = 1 THEN 'Reserva e pagamento realizados.'
        ELSE 'Reserva nao realizada: vagas insuficientes ou dados invalidos.'
    END AS resultado,
    @id_reserva_criada AS id_reserva,
    @vagas_ocupadas_reserva AS vagas_que_ja_estavam_ocupadas,
    @vagas_encontradas AS vagas_selecionadas,
    @valor_total_reserva AS valor_total;

DROP TEMPORARY TABLE IF EXISTS tmp_vagas_reserva;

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
