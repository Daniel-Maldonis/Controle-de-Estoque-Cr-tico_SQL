# Resultados Esperados

Este documento resume o que as principais consultas do arquivo `sql/03_queries.sql` devem demonstrar.

## 1. Reposição Urgente

Itens que devem aparecer como críticos:

| Matéria-prima | Estoque atual | Estoque mínimo | Quantidade a repor | Fornecedor |
| --- | ---: | ---: | ---: | --- |
| Tarugo de Aço 1045 Ø50mm | 1500.00 | 2000.00 | 500.00 | Gerdau Metais |
| Chapa de Inox 2mm | 150.00 | 300.00 | 150.00 | Gerdau Metais |

## 2. Valor Total do Estoque

O valor total estimado do estoque atual deve ser:

```text
57250.00
```

## 3. Classificação Operacional

Itens abaixo do estoque mínimo devem aparecer como `COMPRA IMEDIATA`.

Itens acima do estoque mínimo devem aparecer como `ESTOQUE OK`.

## 4. Movimentações

O relatório de movimentações deve agrupar as operações por:

- `ENTRADA`
- `SAIDA`

## 5. Custo Estimado de Reposição

Itens críticos devem apresentar a quantidade a comprar e o custo estimado para voltar ao estoque mínimo.
