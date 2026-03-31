use EmpresaDB;
 
SHOW TABLES
SELECT *
FROM pedido;
 
SELECT *
FROM VENDEDOR;
 
SELECT *
FROM produto;
 
SELECT *
FROM pedido;
 
SELECT *
FROM pedido_produto;
 
--Qustão 1--
 
SELECT nome, cidade, estado 
FROM cliente
WHERE estado = 'SP'
Order by nome;
 
--Questão 2--
 
SELECT SUM(valor_total_pago) AS VALOR_TOTAL
FROM pedido
WHERE cupom_desconto = 'sim';
 
--Questão 3--
 
SELECT cargo, COUNT(id_vendedor) AS Total_vendedores
FROM vendedor
GROUP BY cargo;
 
--Questão 4--
 
SELECT DISTINCT(id_pedido) AS Total_de_saida, id_produto
FROM pedido_produto
WHERE id_pedido >= 5;
 
-- questão 5--
 
SELECT p.id_pedido,n.nome, p.mes
FROM pedido as p
LEFT JOIN cliente as n 
ON p.mes = 'Março';