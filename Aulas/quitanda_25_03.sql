CREATE DATABASE db_quitanda;

USE db_quitanda; -- apontar para a base de dados

CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(255) NOT NULL,
quantidade INT,
datavalidade DATE,
preco DECIMAL NOT NULL,
PRIMARY KEY(id)
);

SELECT * FROM tb_produtos;

INSERT INTO tb_produtos(nome,quantidade,datavalidade,preco) 
VALUES ("tomate",40,"2026-03-25",14.00);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
VALUES ("maçã",20, "2023-12-15", 5.00);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
VALUES ("laranja",50, "2023-12-15", 10.00);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
VALUES ("banana",200, "2023-12-15", 12.00);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
VALUES ("uva",1200, "2023-12-15", 30.00);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
VALUES ("pêra",500, "2023-12-15", 2.99);

-- Busca tudo
SELECT * FROM tb_produtos;

SELECT nome,quantidade FROM tb_produtos;

SELECT nome,quantidade FROM tb_produtos WHERE id = 2;

SELECT nome,quantidade FROM tb_produtos WHERE id IN (2,3,4);

SELECT nome, preco FROM tb_produtos WHERE preco > 5 AND quantidade < 80;

-- DDL

ALTER TABLE tb_produtos MODIFY preco DECIMAL(6,2);

ALTER TABLE tb_produtos ADD descricao VARCHAR(255);

ALTER TABLE tb_produtos DROP descricao;

ALTER TABLE tb_produtos CHANGE nome nomeproduto VARCHAR(255);

-- DML

-- SET SQL_SAFE_UPDATES = 0; -- cuidado porque um comando errado pode alterar tudo

UPDATE tb_produtos SET preco = 8.20 WHERE id IN (6,2);

UPDATE tb_produtos SET preco = 0.50 WHERE id = 6; -- sempre use o where

DELETE FROM tb_produtos WHERE id = 2;

DROP TABLE tb_produtos; -- apaga tudo 

DROP DATABASE db_teste2;



