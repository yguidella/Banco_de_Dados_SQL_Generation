CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    categoria VARCHAR(100),
    preco DECIMAL(10,2),
    estoque INT
);

INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
("Notebook", "Eletrônicos", 5000.00, 20),
("Teclado Bluetooth", "Eletrônicos", 200.00, 60),
("Mouse Bluetooth", "Eletrônicos", 80.00, 90),
("Fone Bluetooth", "Eletrônicos", 150.00, 35),
("Monitor", "Eletrônicos", 300.00, 15),
("Mesa", "Móveis", 500.00, 9),
("Cadeira", "Móveis", 300.00, 5),
("Caixa de Som Bluetooth", "Eletrônicos", 200.00, 30);

SELECT * FROM produtos WHERE preco > 500;
SELECT * FROM produtos WHERE preco < 500;

UPDATE produtos SET preco = 600.00 WHERE id = 5;
UPDATE produtos SET estoque = 50 WHERE id = 2;