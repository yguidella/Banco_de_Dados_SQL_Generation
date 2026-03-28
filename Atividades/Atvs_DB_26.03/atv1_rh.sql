CREATE DATABASE db_rh;

USE db_rh;

CREATE TABLE colaboradores (

	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	cargo VARCHAR (100),
	salario DECIMAL (10,2),
	data_admissao DATE

);

INSERT INTO colaboradores (nome, cargo, salario, data_admissao) VALUES
("Andreia", "Assistente", 1600.00, "2022-05-12"),
("José", "Estagiário", 1000.00, "2019-12-10"),
("Ananda", "Analista", 3000.00, "2026-01-15"),
("Adriana", "Supervisora", 5000.00, "2017-07-07"),
("Geandro", "Gerente", 3000.00, "2024-07-06");

INSERT INTO colaboradores (nome, cargo, salario, data_admissao) VALUES
("Yasmin", "Estagiária", 1000.00, "2026-02-13");

SELECT * FROM colaboradores WHERE salario > 2000;
SELECT * FROM colaboradores WHERE salario < 2000;

UPDATE colaboradores SET salario = 10000.00 WHERE id = 6;