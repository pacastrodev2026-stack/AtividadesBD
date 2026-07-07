-- Listar todos os produtos com respectivas descrições, unidades e valores unitários;
SELECT * 
	FROM produto;
    
-- Listar o CPFCNPJ, nome do cliente e seu endereço;
SELECT CPFCNPJ, nome_cliente, endereco
	FROM cliente;
    
--  Listar o número do pedido, o código do produto e a quantidade dos itens do pedido com quantidade igual a 35;
SELECT num_pedido, codigo_produto, quantidade
	FROM item_do_pedido
WHERE quantidade ='35';

-- Quais clientes que moram em Niterói?
SELECT cidade, nome_cliente
	FROM cliente
WHERE cidade ='Niteroi';

-- Listar os clientes e seus respectivos endereços, que moram em São Paulo ou estejam na faixa de CEP entre '30077000' e '30079000';
SELECT nome_cliente, endereco
	FROM cliente
WHERE CEP BETWEEN '30077000' AND '30079000' OR UF ='SP';

-- Mostrar todos os pedidos que não tenham prazo de entrega igual a 15 dias;
SELECT num_pedido
	FROM pedido 
WHERE NOT prazo_entrega ='15';

-- Listar o código do produto e a descrição dos produtos que tenham valor unitário na faixa de R$ 0,32 até R$ 2,00;
SELECT codigo_produto, descricao_produto
	FROM produto
WHERE valor_unitario BETWEEN '0.32' AND '2.00';

-- Listar todos os produtos que tenham o seu nome começando pela letra Q;
SELECT descricao_produto
	FROM produto
WHERE descricao_produto LIKE 'q%';

-- 9. Listar os vendedores que seu nome não começa por 'Jo';
SELECT nome_vendedor 
	FROM vendedor
WHERE NOT nome_vendedor LIKE 'jo%';

-- 10. Listar os vendedores que são da faixa de comissão A e B;
SELECT nome_vendedor, faixa_comissao
	FROM vendedor
WHERE faixa_comissao ='A' OR 'B';