USE vendas_lab2_db;

-- Tarefa 3. Exiba o nome de cada produto, seu total de vendas e classifique-o como “Receita Alta” se o total de vendas exceder R$ 300, 
-- caso contrário, “Receita Baixa”.

DESCRIBE pedidos;
DESCRIBE produtos;
DESCRIBE clientes;

SELECT 
    produtos.nome_produto,
    SUM(pedidos.total) AS total_vendas,
    CASE
        WHEN SUM(pedidos.total) > 300 THEN 'Receita Alta'
        ELSE 'Receita Baixa'
    END AS categoria_receita
FROM
    produtos
        INNER JOIN
    pedidos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.nome_produto;