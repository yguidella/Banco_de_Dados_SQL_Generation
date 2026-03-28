USE db_quitanda;

SELECT * FROM tb_produtos;
SELECT * FROM tb_categorias;

-- SELECT com ORDER KEY

SELECT * FROM tb_produtos ORDER BY quantidade ASC; -- ASC CRESCENTE DESC DESCRESCENTE

SELECT * FROM tb_produtos WHERE preco BETWEEN 5 AND 15;

SELECT * FROM tb_produtos WHERE nome LIKE "%to%";
SELECT * FROM tb_produtos WHERE nome LIKE "%a";
SELECT * FROM tb_produtos WHERE nome LIKE "a%";

-- Funções Matemáticas

SELECT AVG (preco) AS media FROM tb_produtos;
SELECT SUM(quantidade) AS soma FROM tb_produtos;

-- INNER JOIN

SELECT nome, quantidade, preco, tb_categorias.descricao FROM tb_produtos
INNER JOIN tb_categorias ON tb_produtos.categoriaid = tb_categorias.id;

-- LEFT JOIN

SELECT nome, quantidade, preco, tb_categorias.descricao FROM tb_produtos
LEFT JOIN tb_categorias ON tb_produtos.categoriaid = tb_categorias.id;












