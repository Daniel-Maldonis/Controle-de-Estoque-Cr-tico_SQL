# Modelo Entidade-Relacionamento

```mermaid
erDiagram
    FORNECEDORES ||--o{ ITENS_MP : fornece
    ITENS_MP ||--|| ESTOQUE_ATUAL : possui
    ITENS_MP ||--o{ MOVIMENTACOES : registra

    FORNECEDORES {
        int id_fornecedor PK
        varchar nome_fornecedor
        int tempo_entrega_dias
    }

    ITENS_MP {
        int id_mp PK
        varchar descricao_mp
        varchar unidade_medida
        int id_fornecedor FK
    }

    ESTOQUE_ATUAL {
        int id_mp PK, FK
        decimal quantidade_disponivel
        decimal estoque_minimo
        decimal custo_unitario
    }

    MOVIMENTACOES {
        int id_movimentacao PK
        int id_mp FK
        enum tipo_movimentacao
        decimal quantidade
        date data_movimentacao
    }
```

## Leitura do Modelo

- Um fornecedor pode fornecer vários itens de matéria-prima.
- Cada item possui um único registro de estoque atual.
- Cada item pode ter várias movimentações de entrada ou saída.
