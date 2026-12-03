USE vendas_lab2_db;

-- Tarefa 5. Liste cada pedido com os três primeiros caracteres do nome do cliente, o nome do produto e o valor total do pedido.

DESCRIBE pedidos;
DESCRIBE produtos;
DESCRIBE clientes;

SELECT pedidos.id_pedido, LEFT(clientes.nome_cliente, 3) AS nome_cliente_abreviado, 
		produtos.nome_produto, pedidos.total
FROM pedidos 
INNER JOIN clientes 
ON pedidos.id_cliente = clientes.id_cliente
INNER JOIN Produtos 
ON produtos.id_produto = pedidos.id_produto
GROUP BY pedidos.id_pedido;
							