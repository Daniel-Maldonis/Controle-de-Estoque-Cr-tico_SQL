-- ============================================================================
-- Projeto: Controle de Estoque Crítico
-- Objetivo: consultas analíticas para tomada de decisão.
-- ============================================================================

USE almoxarifado_industrial;

-- 1. Relatório de reposição urgente.
-- Lista os materiais com estoque abaixo do mínimo configurado.
SELECT
    i.descricao_mp,
    i.unidade_medida,
    e.quantidade_disponivel,
    e.estoque_minimo,
    (e.estoque_minimo - e.quantidade_disponivel) AS quantidade_a_repor,
    f.nome_fornecedor,
    f.tempo_entrega_dias
FROM estoque_atual AS e
INNER JOIN itens_mp AS i
    ON e.id_mp = i.id_mp
INNER JOIN fornecedores AS f
    ON i.id_fornecedor = f.id_fornecedor
WHERE e.quantidade_disponivel < e.estoque_minimo
ORDER BY quantidade_a_repor DESC;

-- 2. Valor total investido no estoque atual.
SELECT
    ROUND(SUM(quantidade_disponivel * custo_unitario), 2) AS valor_total_estoque
FROM estoque_atual;

-- 3. Análise de criticidade com classificação operacional.
SELECT
    i.descricao_mp,
    e.quantidade_disponivel,
    e.estoque_minimo,
    CASE
        WHEN e.quantidade_disponivel < e.estoque_minimo THEN 'COMPRA IMEDIATA'
        WHEN e.quantidade_disponivel = e.estoque_minimo THEN 'ESTOQUE NO LIMITE'
        ELSE 'ESTOQUE OK'
    END AS situacao_operacional
FROM estoque_atual AS e
INNER JOIN itens_mp AS i
    ON e.id_mp = i.id_mp
ORDER BY situacao_operacional, i.descricao_mp;

-- 4. Total movimentado agrupado por tipo.
SELECT
    tipo_movimentacao,
    COUNT(*) AS qtd_operacoes,
    SUM(quantidade) AS volume_total
FROM movimentacoes
GROUP BY tipo_movimentacao
ORDER BY tipo_movimentacao;

-- 5. Estimativa de custo para repor itens críticos até o estoque mínimo.
SELECT
    i.descricao_mp,
    (e.estoque_minimo - e.quantidade_disponivel) AS quantidade_a_comprar,
    e.custo_unitario,
    ROUND((e.estoque_minimo - e.quantidade_disponivel) * e.custo_unitario, 2) AS custo_estimado_reposicao,
    f.nome_fornecedor
FROM estoque_atual AS e
INNER JOIN itens_mp AS i
    ON e.id_mp = i.id_mp
INNER JOIN fornecedores AS f
    ON i.id_fornecedor = f.id_fornecedor
WHERE e.quantidade_disponivel < e.estoque_minimo
ORDER BY custo_estimado_reposicao DESC;
