-- ============================================================================
-- Projeto: Controle de Estoque Crítico
-- Objetivo: carga inicial de dados para testes e demonstração.
-- ============================================================================

USE almoxarifado_industrial;

INSERT INTO fornecedores (nome_fornecedor, tempo_entrega_dias) VALUES
    ('Gerdau Metais', 5),
    ('Alumínio Alcoa', 7),
    ('Parafusos MetalFix', 3);

INSERT INTO itens_mp (descricao_mp, unidade_medida, id_fornecedor) VALUES
    ('Tarugo de Aço 1045 Ø50mm', 'Kg', 1),
    ('Barra de Alumínio Hexagonal', 'Kg', 2),
    ('Chapa de Inox 2mm', 'm²', 1),
    ('Parafuso Allen M8', 'Unidade', 3);

INSERT INTO estoque_atual (
    id_mp,
    quantidade_disponivel,
    estoque_minimo,
    custo_unitario
) VALUES
    (1, 1500.00, 2000.00, 15.50),
    (2, 800.00, 500.00, 28.00),
    (3, 150.00, 300.00, 62.00),
    (4, 5000.00, 1000.00, 0.45);

INSERT INTO movimentacoes (
    id_mp,
    tipo_movimentacao,
    quantidade,
    data_movimentacao
) VALUES
    (1, 'SAIDA', 500.00, '2026-07-01'),
    (2, 'ENTRADA', 300.00, '2026-07-02'),
    (3, 'SAIDA', 180.00, '2026-07-03'),
    (4, 'SAIDA', 1500.00, '2026-07-04');
