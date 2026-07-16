-- ============================================================================
-- Projeto: Controle de Estoque Crítico
-- Objetivo: criação do banco de dados e das tabelas principais.
-- Banco: MySQL
-- ============================================================================

DROP DATABASE IF EXISTS almoxarifado_industrial;
CREATE DATABASE almoxarifado_industrial
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE almoxarifado_industrial;

CREATE TABLE fornecedores (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    nome_fornecedor VARCHAR(100) NOT NULL,
    tempo_entrega_dias INT NOT NULL,
    CONSTRAINT chk_fornecedores_tempo_entrega
        CHECK (tempo_entrega_dias > 0)
);

CREATE TABLE itens_mp (
    id_mp INT AUTO_INCREMENT PRIMARY KEY,
    descricao_mp VARCHAR(120) NOT NULL,
    unidade_medida VARCHAR(20) NOT NULL,
    id_fornecedor INT NOT NULL,
    CONSTRAINT fk_itens_fornecedores
        FOREIGN KEY (id_fornecedor)
        REFERENCES fornecedores(id_fornecedor)
);

CREATE TABLE estoque_atual (
    id_mp INT PRIMARY KEY,
    quantidade_disponivel DECIMAL(10,2) NOT NULL,
    estoque_minimo DECIMAL(10,2) NOT NULL,
    custo_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_estoque_itens
        FOREIGN KEY (id_mp)
        REFERENCES itens_mp(id_mp),
    CONSTRAINT chk_estoque_quantidade_disponivel
        CHECK (quantidade_disponivel >= 0),
    CONSTRAINT chk_estoque_minimo
        CHECK (estoque_minimo >= 0),
    CONSTRAINT chk_estoque_custo_unitario
        CHECK (custo_unitario >= 0)
);

CREATE TABLE movimentacoes (
    id_movimentacao INT AUTO_INCREMENT PRIMARY KEY,
    id_mp INT NOT NULL,
    tipo_movimentacao ENUM('ENTRADA', 'SAIDA') NOT NULL,
    quantidade DECIMAL(10,2) NOT NULL,
    data_movimentacao DATE NOT NULL,
    CONSTRAINT fk_movimentacoes_itens
        FOREIGN KEY (id_mp)
        REFERENCES itens_mp(id_mp),
    CONSTRAINT chk_movimentacoes_quantidade
        CHECK (quantidade > 0)
);
