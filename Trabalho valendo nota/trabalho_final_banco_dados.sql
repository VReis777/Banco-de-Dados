-- TRABALHO FINAL: SISTEMA DE MERCADO COM PREÇO DINÂMICO
-- Serratec - Residência em Tecnologia da Informação
-- Autor: Manus AI
-- Data: 26 de Março de 2026

-- Este arquivo contém todos os comandos SQL para a criação do banco de dados,
-- tabelas, inserção de dados, consultas e o desafio final, conforme solicitado
-- no documento do trabalho.


-- ###########################################################################
-- PARTE 2: CRIAÇÃO DAS TABELAS (DDL)
-- ###########################################################################

-- Atividade 2.1 — Criar o Schema
CREATE DATABASE IF NOT EXISTS mercado_dinamico;
USE mercado_dinamico;

-- Atividade 2.2 — Criar as Tabelas
-- Atividade 2.3 — Constraints
-- Atividade 2.4 — Relacionamentos

-- Tabela: Categoria
CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    descricao TEXT
);

-- Tabela: Produto
CREATE TABLE Produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    descricao TEXT,
    unidade VARCHAR(50) NOT NULL,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria) ON DELETE RESTRICT
);

-- Tabela: Estoque
CREATE TABLE Estoque (
    id_estoque INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    estoque_minimo INT NOT NULL DEFAULT 0,
    ultima_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_quantidade CHECK (quantidade >= 0),
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON DELETE RESTRICT
);

-- Tabela: Historico_Preco
CREATE TABLE Historico_Preco (
    id_historico INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    data_inicio TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motivo VARCHAR(255),
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON DELETE RESTRICT
);

-- Tabela: Venda
CREATE TABLE Venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_venda TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cliente VARCHAR(255),
    total DECIMAL(10, 2) NOT NULL
);

-- Tabela: Item_Venda
CREATE TABLE Item_Venda (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_venda) REFERENCES Venda(id_venda) ON DELETE RESTRICT,
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON DELETE RESTRICT
);


-- ###########################################################################
-- PARTE 3: INSERÇÃO DE DADOS (DML)
-- ###########################################################################

USE mercado_dinamico;

-- Inserção de Categorias (Mínimo de 4)
INSERT INTO Categoria (nome, descricao) VALUES
("Laticínios", "Produtos derivados do leite"),
("Bebidas", "Bebidas em geral, alcoólicas e não alcoólicas"),
("Hortifruti", "Frutas, verduras e legumes frescos"),
("Padaria", "Pães, bolos e produtos de confeitaria"),
("Limpeza", "Produtos para limpeza doméstica e pessoal");

-- Inserção de Produtos (Mínimo de 15, distribuídos entre categorias)
INSERT INTO Produto (nome, descricao, unidade, id_categoria) VALUES
("Leite Integral 1L", "Leite de vaca integral, caixa 1 litro", "UN", 1), -- Laticínios
("Queijo Minas Frescal 500g", "Queijo fresco tipo Minas", "UN", 1), -- Laticínios
("Iogurte Natural 170g", "Iogurte natural integral", "UN", 1), -- Laticínios
("Refrigerante Cola 2L", "Refrigerante sabor cola, garrafa 2 litros", "UN", 2), -- Bebidas
("Água Mineral 500ml", "Água mineral sem gás", "UN", 2), -- Bebidas
("Suco de Laranja 1L", "Suco de laranja natural, caixa 1 litro", "UN", 2), -- Bebidas
("Maçã Fuji", "Maçã vermelha, fresca", "KG", 3), -- Hortifruti
("Banana Prata", "Banana fresca, cacho", "KG", 3), -- Hortifruti
("Alface Crespa", "Alface fresca, maço", "UN", 3), -- Hortifruti
("Pão Francês", "Pão crocante, assado na hora", "UN", 4), -- Padaria
("Bolo de Chocolate 500g", "Bolo caseiro de chocolate", "UN", 4), -- Padaria
("Detergente Líquido 500ml", "Detergente para louças", "UN", 5), -- Limpeza
("Sabão em Pó 1kg", "Sabão para lavar roupas", "UN", 5), -- Limpeza
("Desinfetante 1L", "Desinfetante para uso geral", "UN", 5), -- Limpeza
("Café Torrado e Moído 500g", "Café tradicional", "UN", 2); -- Bebidas

-- Inserção de Estoque (Inicial para todos os produtos, variando quantidades, alguns com estoque baixo)
-- id_produto 1 a 15
INSERT INTO Estoque (id_produto, quantidade, estoque_minimo) VALUES
(1, 50, 10),  -- Leite Integral (ok)
(2, 8, 5),   -- Queijo Minas (baixo)
(3, 30, 10),  -- Iogurte Natural (ok)
(4, 15, 5),   -- Refrigerante Cola (ok)
(5, 100, 20), -- Água Mineral (ok)
(6, 7, 5),   -- Suco de Laranja (baixo)
(7, 25, 10),  -- Maçã Fuji (ok)
(8, 12, 5),   -- Banana Prata (ok)
(9, 5, 3),    -- Alface Crespa (muito baixo)
(10, 40, 10), -- Pão Francês (ok)
(11, 6, 5),   -- Bolo de Chocolate (baixo)
(12, 20, 5),  -- Detergente Líquido (ok)
(13, 10, 5),  -- Sabão em Pó (ok)
(14, 9, 5),   -- Desinfetante (baixo)
(15, 25, 10); -- Café (ok)

-- Inserção de Histórico de Preços (Cada produto com pelo menos 2 registros, simulando alteração)
-- Preços iniciais
INSERT INTO Historico_Preco (id_produto, preco, data_inicio, motivo) VALUES
(1, 4.50, "2026-01-01 10:00:00", "Preço inicial"),
(2, 25.00, "2026-01-01 10:00:00", "Preço inicial"),
(3, 3.20, "2026-01-01 10:00:00", "Preço inicial"),
(4, 7.99, "2026-01-01 10:00:00", "Preço inicial"),
(5, 1.50, "2026-01-01 10:00:00", "Preço inicial"),
(6, 6.00, "2026-01-01 10:00:00", "Preço inicial"),
(7, 8.90, "2026-01-01 10:00:00", "Preço inicial"),
(8, 5.50, "2026-01-01 10:00:00", "Preço inicial"),
(9, 2.80, "2026-01-01 10:00:00", "Preço inicial"),
(10, 0.80, "2026-01-01 10:00:00", "Preço inicial"),
(11, 15.00, "2026-01-01 10:00:00", "Preço inicial"),
(12, 3.90, "2026-01-01 10:00:00", "Preço inicial"),
(13, 12.00, "2026-01-01 10:00:00", "Preço inicial"),
(14, 7.50, "2026-01-01 10:00:00", "Preço inicial"),
(15, 18.00, "2026-01-01 10:00:00", "Preço inicial");

-- Alterações de preços (pelo menos 2 registros por produto)
INSERT INTO Historico_Preco (id_produto, preco, data_inicio, motivo) VALUES
(1, 4.75, "2026-02-15 09:00:00", "Ajuste de mercado"),
(2, 27.50, "2026-02-20 11:30:00", "Aumento de fornecedor"),
(3, 3.50, "2026-03-01 14:00:00", "Promoção"),
(4, 8.50, "2026-03-05 16:00:00", "Ajuste de mercado"),
(5, 1.60, "2026-03-10 10:00:00", "Aumento de fornecedor"),
(6, 6.50, "2026-03-12 13:00:00", "Ajuste de mercado"),
(7, 9.20, "2026-03-15 08:00:00", "Promoção"),
(8, 5.80, "2026-03-18 11:00:00", "Ajuste de mercado"),
(9, 3.00, "2026-03-20 15:00:00", "Aumento de fornecedor"),
(10, 0.90, "2026-03-22 17:00:00", "Ajuste de mercado"),
(11, 16.00, "2026-03-25 09:00:00", "Aumento de fornecedor"),
(12, 4.10, "2026-03-26 10:00:00", "Promoção"),
(13, 12.50, "2026-03-27 11:00:00", "Ajuste de mercado"),
(14, 7.80, "2026-03-28 12:00:00", "Aumento de fornecedor"),
(15, 19.00, "2026-03-29 13:00:00", "Ajuste de mercado");

-- Inserção de Vendas (Mínimo de 10 vendas, cada uma com 2 a 5 itens diferentes)
-- Venda 1
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-20 10:30:00", "Maria Silva", 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 1, 2, 4.75, 9.50), -- Leite Integral
(@last_venda_id, 4, 1, 7.99, 7.99),
(@last_venda_id, 7, 0.5, 8.90, 4.45);
UPDATE Venda SET total = 9.50 + 7.99 + 4.45 WHERE id_venda = @last_venda_id;

-- Venda 2
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-20 11:00:00", NULL, 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 10, 5, 0.80, 4.00),
(@last_venda_id, 9, 1, 2.80, 2.80);
UPDATE Venda SET total = 4.00 + 2.80 WHERE id_venda = @last_venda_id;

-- Venda 3
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-21 14:00:00", "João Pereira", 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 2, 1, 27.50, 27.50),
(@last_venda_id, 6, 2, 6.00, 12.00),
(@last_venda_id, 11, 1, 15.00, 15.00);
UPDATE Venda SET total = 27.50 + 12.00 + 15.00 WHERE id_venda = @last_venda_id;

-- Venda 4
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-21 15:30:00", NULL, 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 3, 3, 3.50, 10.50),
(@last_venda_id, 5, 4, 1.60, 6.40),
(@last_venda_id, 12, 1, 3.90, 3.90);
UPDATE Venda SET total = 10.50 + 6.40 + 3.90 WHERE id_venda = @last_venda_id;

-- Venda 5
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-22 09:00:00", "Ana Costa", 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 1, 1, 4.75, 4.75),
(@last_venda_id, 8, 1.5, 5.80, 8.70),
(@last_venda_id, 13, 1, 12.00, 12.00);
UPDATE Venda SET total = 4.75 + 8.70 + 12.00 WHERE id_venda = @last_venda_id;

-- Venda 6
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-22 10:15:00", NULL, 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 15, 1, 18.00, 18.00),
(@last_venda_id, 4, 2, 8.50, 17.00);
UPDATE Venda SET total = 18.00 + 17.00 WHERE id_venda = @last_venda_id;

-- Venda 7
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-23 13:00:00", "Carlos Souza", 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 7, 1, 9.20, 9.20),
(@last_venda_id, 10, 3, 0.90, 2.70),
(@last_venda_id, 14, 1, 7.50, 7.50);
UPDATE Venda SET total = 9.20 + 2.70 + 7.50 WHERE id_venda = @last_venda_id;

-- Venda 8
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-23 16:45:00", NULL, 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 2, 1, 27.50, 27.50),
(@last_venda_id, 3, 2, 3.50, 7.00);
UPDATE Venda SET total = 27.50 + 7.00 WHERE id_venda = @last_venda_id;

-- Venda 9
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-24 11:00:00", "Fernanda Lima", 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 5, 2, 1.60, 3.20),
(@last_venda_id, 6, 1, 6.50, 6.50),
(@last_venda_id, 11, 1, 16.00, 16.00);
UPDATE Venda SET total = 3.20 + 6.50 + 16.00 WHERE id_venda = @last_venda_id;

-- Venda 10
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-24 14:30:00", NULL, 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 9, 1, 3.00, 3.00),
(@last_venda_id, 12, 2, 4.10, 8.20),
(@last_venda_id, 13, 1, 12.50, 12.50);
UPDATE Venda SET total = 3.00 + 8.20 + 12.50 WHERE id_venda = @last_venda_id;

-- Venda 11 (extra para garantir mais de 10)
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-25 10:00:00", "Pedro Santos", 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 1, 1, 4.75, 4.75),
(@last_venda_id, 15, 1, 19.00, 19.00);
UPDATE Venda SET total = 4.75 + 19.00 WHERE id_venda = @last_venda_id;

-- Venda 12 (extra)
INSERT INTO Venda (data_venda, cliente, total) VALUES ("2026-03-25 15:00:00", NULL, 0.00);
SET @last_venda_id = LAST_INSERT_ID();
INSERT INTO Item_Venda (id_venda, id_produto, quantidade, preco_unitario, subtotal) VALUES
(@last_venda_id, 8, 2, 5.80, 11.60),
(@last_venda_id, 14, 1, 7.80, 7.80);
UPDATE Venda SET total = 11.60 + 7.80 WHERE id_venda = @last_venda_id;


-- ###########################################################################
-- PARTE 4: CONSULTAS SQL (DQL)
-- ###########################################################################

USE mercado_dinamico;

-- C1: Lista de Produtos com Categorias BÁSICO
-- Retorne o nome de cada produto junto com o nome de sua categoria. Ordene pelo nome da categoria e
-- depois pelo nome do produto. Inclua todos os produtos, mesmo os sem categoria.
SELECT
    p.nome AS nome_produto,
    c.nome AS categoria,
    p.unidade
FROM
    Produto p
LEFT JOIN
    Categoria c ON p.id_categoria = c.id_categoria
ORDER BY
    categoria, nome_produto;

-- C2: Estoque Atual de Todos os Produtos BÁSICO
-- Mostre o nome de cada produto, sua quantidade em estoque e o estoque mínimo definido. Ordene pelos
-- produtos com menor estoque primeiro.
SELECT
    p.nome AS nome_produto,
    e.quantidade AS quantidade_estoque,
    e.estoque_minimo
FROM
    Produto p
JOIN
    Estoque e ON p.id_produto = e.id_produto
ORDER BY
    quantidade_estoque ASC;

-- C3: Histórico Completo de Preços INTERMEDIÁRIO
-- Liste todos os registros de alteração de preço, mostrando o nome do produto, o preço, a data de início e o
-- motivo. Ordene por produto e depois por data decrescente (mais recente primeiro).
SELECT
    p.nome AS nome_produto,
    hp.preco,
    hp.data_inicio,
    hp.motivo
FROM
    Historico_Preco hp
JOIN
    Produto p ON hp.id_produto = p.id_produto
ORDER BY
    p.nome ASC, hp.data_inicio DESC;

-- C4: Preço Atual de Cada Produto INTERMEDIÁRIO
-- Mostre o preço vigente de cada produto (o registro mais recente no histórico). Não inclua produtos sem
-- histórico de preço.
SELECT
    p.nome AS nome_produto,
    hp.preco AS preco_atual,
    hp.data_inicio AS data_vigencia
FROM
    Produto p
JOIN
    Historico_Preco hp ON p.id_produto = hp.id_produto
WHERE
    hp.data_inicio = (
        SELECT MAX(data_inicio)
        FROM Historico_Preco
        WHERE id_produto = p.id_produto
    )
ORDER BY
    p.nome;

-- C5: Total de Vendas por Período INTERMEDIÁRIO
-- Mostre o total faturado em cada venda, com a data e o nome do cliente. Inclua também a quantidade de
-- itens diferentes em cada venda. Ordene pelas vendas mais recentes.
SELECT
    v.id_venda,
    v.data_venda,
    v.cliente,
    v.total AS total_venda,
    COUNT(iv.id_item) AS qtd_itens
FROM
    Venda v
JOIN
    Item_Venda iv ON v.id_venda = iv.id_venda
GROUP BY
    v.id_venda, v.data_venda, v.cliente, v.total
ORDER BY
    v.data_venda DESC;

-- C6: Produto Mais Vendido AVANÇADO
-- Identifique quais produtos foram mais vendidos em termos de quantidade total de unidades. Liste os 5
-- mais vendidos.
SELECT
    p.nome AS nome_produto,
    c.nome AS categoria,
    SUM(iv.quantidade) AS total_unidades_vendidas
FROM
    Item_Venda iv
JOIN
    Produto p ON iv.id_produto = p.id_produto
LEFT JOIN
    Categoria c ON p.id_categoria = c.id_categoria
GROUP BY
    p.id_produto, p.nome, c.nome
ORDER BY
    total_unidades_vendidas DESC
LIMIT 5;

-- C7: Produtos com Estoque Crítico AVANÇADO
-- Liste os produtos cuja quantidade em estoque está abaixo do estoque mínimo definido. Mostre também o
-- preço atual de cada produto.
SELECT
    p.nome AS nome_produto,
    e.quantidade AS quantidade_atual,
    e.estoque_minimo,
    (SELECT hp.preco
     FROM Historico_Preco hp
     WHERE hp.id_produto = p.id_produto
     ORDER BY hp.data_inicio DESC
     LIMIT 1) AS preco_atual
FROM
    Produto p
JOIN
    Estoque e ON p.id_produto = e.id_produto
WHERE
    e.quantidade < e.estoque_minimo
ORDER BY
    p.nome;

-- C8: Faturamento Total por Categoria AVANÇADO
-- Calcule o total faturado com produtos de cada categoria, considerando todos os itens de venda. Ordene
-- pelo maior faturamento.
SELECT
    c.nome AS categoria,
    SUM(iv.subtotal) AS faturamento_total,
    COUNT(iv.id_item) AS total_itens_vendidos
FROM
    Item_Venda iv
JOIN
    Produto p ON iv.id_produto = p.id_produto
JOIN
    Categoria c ON p.id_categoria = c.id_categoria
GROUP BY
    c.nome
ORDER BY
    faturamento_total DESC;


-- ###########################################################################
-- PARTE 5: DESAFIO FINAL - REGRA DE NEGÓCIO DINÂMICA
-- ###########################################################################

USE mercado_dinamico;

-- 01. Identificar os Produtos Afetados
-- Escreva uma consulta SELECT que liste todos os produtos cujo estoque atual é menor que 10
-- unidades. A consulta deve retornar: nome do produto, quantidade em estoque e o preço atual
-- (último registro no histórico).
SELECT
    p.nome AS nome_produto,
    e.quantidade AS quantidade_em_estoque,
    (SELECT hp.preco
     FROM Historico_Preco hp
     WHERE hp.id_produto = p.id_produto
     ORDER BY hp.data_inicio DESC
     LIMIT 1) AS preco_atual
FROM
    Produto p
JOIN
    Estoque e ON p.id_produto = e.id_produto
WHERE
    e.quantidade < 10;

-- 02. Calcular o Novo Preço
-- Para cada produto identificado, calcule o novo preço (preco_atual * 1.15). Mostre esse cálculo na
-- própria consulta SELECT antes de inserir, para visualizar o impacto antes de confirmar.
SELECT
    p.nome AS nome_produto,
    e.quantidade AS quantidade_em_estoque,
    (SELECT hp.preco
     FROM Historico_Preco hp
     WHERE hp.id_produto = p.id_produto
     ORDER BY hp.data_inicio DESC
     LIMIT 1) AS preco_atual,
    ROUND(((SELECT hp.preco
             FROM Historico_Preco hp
             WHERE hp.id_produto = p.id_produto
             ORDER BY hp.data_inicio DESC
             LIMIT 1) * 1.15), 2) AS novo_preco
FROM
    Produto p
JOIN
    Estoque e ON p.id_produto = e.id_produto
WHERE
    e.quantidade < 10;

-- 03. Registrar no Histórico de Preços
-- Insira um novo registro na tabela HISTORICO_PRECO para cada produto afetado, contendo:
-- * O novo preço calculado
-- * data_inicio = momento atual (CURRENT_TIMESTAMP)
-- * motivo = 'Ajuste automático: estoque crítico (< 10 unidades)'

-- Para simular a inserção de forma dinâmica, usaremos um bloco de INSERT...SELECT.
-- É importante notar que em um ambiente real, isso seria feito via uma aplicação ou stored procedure
-- para garantir que o preco_atual seja o mais recente no momento da execução.

INSERT INTO Historico_Preco (id_produto, preco, data_inicio, motivo)
SELECT
    p.id_produto,
    ROUND(((SELECT hp.preco
             FROM Historico_Preco hp
             WHERE hp.id_produto = p.id_produto
             ORDER BY hp.data_inicio DESC
             LIMIT 1) * 1.15), 2) AS novo_preco,
    CURRENT_TIMESTAMP,
    "Ajuste automático: estoque crítico (< 10 unidades)"
FROM
    Produto p
JOIN
    Estoque e ON p.id_produto = e.id_produto
WHERE
    e.quantidade < 10;

-- 04. Validar a Alteração
-- Execute novamente a consulta C4 (preço atual) e a consulta C7 (estoque crítico) para confirmar
-- que os novos preços estão refletidos. Compare os valores antes e depois das inserções.

-- Validação C4 (Preço Atual de Cada Produto) após o ajuste
-- (Esta é a mesma consulta C4 da Parte 4, executada novamente para validação)
SELECT
    p.nome AS nome_produto,
    hp.preco AS preco_atual,
    hp.data_inicio AS data_vigencia
FROM
    Produto p
JOIN
    Historico_Preco hp ON p.id_produto = hp.id_produto
WHERE
    hp.data_inicio = (
        SELECT MAX(data_inicio)
        FROM Historico_Preco
        WHERE id_produto = p.id_produto
    )
ORDER BY
    p.nome;

-- Validação C7 (Produtos com Estoque Crítico) após o ajuste
-- (Esta é a mesma consulta C7 da Parte 4, executada novamente para validação)
SELECT
    p.nome AS nome_produto,
    e.quantidade AS quantidade_atual,
    e.estoque_minimo,
    (SELECT hp.preco
     FROM Historico_Preco hp
     WHERE hp.id_produto = p.id_produto
     ORDER BY hp.data_inicio DESC
     LIMIT 1) AS preco_atual
FROM
    Produto p
JOIN
    Estoque e ON p.id_produto = e.id_produto
WHERE
    e.quantidade < e.estoque_minimo
ORDER BY
    p.nome;
