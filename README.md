# Controle de Estoque Crítico

Projeto SQL para simular o controle de estoque de matérias-primas em um almoxarifado industrial. O objetivo é identificar itens abaixo do estoque mínimo, apoiar decisões de compra e acompanhar movimentações de entrada e saída.

## Objetivo

Este projeto demonstra como um banco de dados relacional pode ser usado para:

- Cadastrar fornecedores e seus prazos de entrega.
- Registrar itens de matéria-prima.
- Controlar saldo atual, estoque mínimo e custo unitário.
- Consultar materiais em situação crítica.
- Calcular o valor total investido em estoque.
- Analisar movimentações de entrada e saída.

## Tecnologias

- MySQL
- SQL

## Estrutura do Projeto

```text
.
├── README.md
├── .gitignore
├── docs/
│   ├── modelo-entidade-relacionamento.md
│   └── resultados-esperados.md
└── sql/
    ├── 01_schema.sql
    ├── 02_seed_data.sql
    └── 03_queries.sql
```

## Como Executar

1. Abra o MySQL Workbench, DBeaver ou outro cliente SQL compatível com MySQL.
2. Execute os arquivos nesta ordem:

```sql
sql/01_schema.sql
sql/02_seed_data.sql
sql/03_queries.sql
```

## Modelo de Dados

O banco `almoxarifado_industrial` possui quatro tabelas principais:

- `fornecedores`: dados dos fornecedores e prazo médio de entrega.
- `itens_mp`: cadastro das matérias-primas.
- `estoque_atual`: saldo disponível, estoque mínimo e custo unitário.
- `movimentacoes`: histórico simplificado de entradas e saídas.

O diagrama completo está disponível em [`docs/modelo-entidade-relacionamento.md`](docs/modelo-entidade-relacionamento.md).

## Principais Consultas

- Relatório de reposição urgente.
- Valor total do estoque atual.
- Classificação operacional dos itens.
- Volume movimentado por tipo de operação.
- Sugestão de quantidade para reposição.

## Exemplo de Regra de Negócio

Um item é considerado crítico quando:

```sql
quantidade_disponivel < estoque_minimo
```

Nesses casos, o projeto calcula a quantidade necessária para reposição e mostra o fornecedor responsável.

## Possíveis Melhorias Futuras

- Criar tabela de pedidos de compra.
- Registrar usuários responsáveis pelas movimentações.
- Adicionar validade/lote para materiais perecíveis.
- Criar dashboards com Power BI, Excel ou Looker Studio.
- Implementar procedimentos armazenados para baixa automática de estoque.
