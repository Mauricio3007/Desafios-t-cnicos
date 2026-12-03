USE vendas_lab2_db;

-- Tarefa 6. Agrupe os pedidos pelo nome do produto,
-- converta os nomes dos produtos para minúsculas
-- e mostre a quantidade total pedida para cada produto, ordenando pelo nome do produto.

DESCRIBE pedidos;
DESCRIBE produtos;
DESCRIBE clientes;

SELECT
LOWER(produtos.nome_produto) AS nome_produto_minusculo,
SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM produtos
INNER JOIN pedidos
ON produtos.id_produto = pedidos.id_produto
GROUP BY LOWER(produtos.nome_produto)
ORDER BY nome_produto_minusculo;