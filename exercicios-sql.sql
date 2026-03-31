---Informações importantes---

---SELECT: Seleciona os campos que apareceram na projeção---
---FROM: Seleciona a ztabela principal da onde será retirado os dados---
---WHERE: Cria uma condição para projetar os dados---
---AS: Serve para renomear o nome do campo ao ser exibido na projeção---
---'Letra' seguida de '.' antes nome do campo é o apelido para referencia de qual tabela é o campo---
---JOIN: Serve para juntar tabelas, onde é necessário criar uma condição de junção usando ON---
---ORDER BY:Ordena os dados em ordem alfabetica; ordem crescente...Pode ser utilizado 'ASC' ou 'DESC'---
---GROUP BY:Ordena os dados para fazer calculos(contara, somar,média)---

---Observação---

---A relação criada dentro do JOIN não precisa ser usando necessariamente a tabela principal no FROM---
---EXEMPLO:
        ---FROM pedido_produto pp
        ---JOIN produto p ON pp.id_produto = p.id_produto
        ---JOIN pedido ped ON pp.id_pedido = ped.id_pedido
        ---JOIN vendedor v ON ped.id_vendedor = v.id_vendedor    ***Se atente a essa linha***
        ---WHERE v.id_vendedor = 4;




use EmpresaDB;
 
SELECT name
FROM sys.tables;
 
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

SELECT
c.nome AS Cliente,
v.nome AS Vendedor,
p.data_pedido AS Data_da_Compra
FROM pedido p
JOIN cliente c ON p.id_cliente = c.id_cliente
JOIN vendedor v ON p.id_vendedor = v.id_vendedor
WHERE p.data_pedido >= '01-03-2026'
AND p.data_pedido < '01-04-2026';

--questão 6--

SELECT
p.nome AS Produto,
c.nome AS Cliente,
C.estado AS Estado
FROM pedido_produto
JOIN produto p ON pedido_produto.id_produto = p.id_produto
JOIN pedido ped ON pedido_produto.id_pedido = ped.id_pedido
JOIN cliente c ON ped.id_cliente = c.id_cliente
WHERE c.estado = 'MG';

--questão 7--

SELECT
nome AS vendedor,
cargo AS Cargo
FROM vendedor
ORDER BY cargo;

--questão 8--

SELECT 
ped.id_pedido AS ID_PEDIDO,
p.nome AS Produto
FROM pedido_produto pp
JOIN produto p ON pp.id_produto = p.id_produto
JOIN pedido ped ON pp.id_pedido = ped.id_pedido
JOIN vendedor v ON ped.id_vendedor = v.id_vendedor
WHERE v.id_vendedor = 4;

--questão 9--

SELECT 
ped.id_pedido AS ID_PEDIDO,
c.nome AS Cliente,
v.nome AS Vendedor
FROM pedido_produto pp
JOIN produto p ON pp.id_produto = p.id_produto
JOIN pedido ped ON pp.id_pedido = ped.id_pedido
JOIN cliente c ON ped.id_cliente = c.id_cliente
JOIN vendedor v ON ped.id_vendedor = v.id_vendedor
WHERE p.id_produto = 5;

