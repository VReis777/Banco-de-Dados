-- PARTE 5: DESAFIO FINAL - REGRA DE NEGÓCIO DINÂMICA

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
    'Ajuste automático: estoque crítico (< 10 unidades)'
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
