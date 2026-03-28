-- PARTE 4: CONSULTAS SQL (DQL)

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
