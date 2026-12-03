USE vendas_lab2_db;

DESCRIBE pedidos;
DESCRIBE produtos;
DESCRIBE clientes;

-- Tarefa 4. Encontre clientes que fizeram pelo menos dois pedidos em dezembro de 2023,
-- com cada pedido totalizando mais de R$ 100. Exiba seus nomes e o número de pedidos qualificados.

SELECT
    clientes.nome_cliente,
    COUNT(pedidos.id_pedido) AS total_pedidos
FROM clientes
INNER JOIN pedidos
    ON clientes.id_cliente = pedidos.id_cliente
WHERE pedidos.total > 100
  AND pedidos.data_pedido BETWEEN '2023-12-01' AND '2023-12-31'
GROUP BY clientes.nome_cliente
HAVING COUNT(pedidos.id_pedido) >= 2;

