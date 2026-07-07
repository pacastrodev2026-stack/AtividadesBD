USE quitanda;

-- 1. Quantos cliente fizeram pedidos com o vendedor João?
SELECT 
	COUNT(pedido.codigo_cliente) AS Total
FROM pedido
INNER JOIN vendedor
	ON pedido.codigo_vendedor = vendedor.codigo_vendedor
WHERE vendedor.nome_vendedor ='Joao';

-- 2. Quantos clientes cada vendedor atendeu?
SELECT 
	vendedor.nome_vendedor, COUNT(pedido.codigo_cliente) AS Total
FROM pedido
INNER JOIN vendedor
	ON pedido.codigo_vendedor = vendedor.codigo_vendedor
GROUP BY vendedor.nome_vendedor;

-- 3. Listar o número total de clientes que tiveram pedidos efetuados nas cidades do Rio de Janeiro, Niterói e Florianópolis.
SELECT 
	cliente.cidade, COUNT(pedido.codigo_cliente) AS Total
FROM pedido
INNER JOIN cliente
	ON pedido.codigo_cliente = cliente.codigo_cliente
WHERE cliente.cidade ='Rio de Janeiro' OR cliente.cidade ='Niteroi' OR cliente.cidade ='Florianopolis'
	GROUP BY cliente.cidade;
    
-- 4. Listar número do pedido, código do produto, quantidade do produto, valor unitário do produto, valor final do produto
SELECT
	item_do_pedido.num_pedido, 
    produto.codigo_produto, 
    item_do_pedido.quantidade, 
    produto.valor_unitario, 
    item_do_pedido.quantidade * produto.valor_unitario AS valor_final
FROM item_do_pedido
INNER JOIN produto;

-- . Listar a comissão obtida por cada vendedor, em cada um dos produtos vendidos sabendo que a faixa de comissão, possui os seguintes valores, A = 10, B = 20 e C = 30;a. DICA: acrescente um campo comissão na tabela vendedor com o valor em decimal referente a sua faixa de comissão
ALTER TABLE vendedor
	ADD comissao numeric (7,2);
    
UPDATE vendedor
	SET comissao =0.1
WHERE faixa_comissao ='A';

UPDATE vendedor
	SET comissao =0.2
WHERE faixa_comissao ='B';

UPDATE vendedor
	SET comissao =0.3
WHERE faixa_comissao ='C';

