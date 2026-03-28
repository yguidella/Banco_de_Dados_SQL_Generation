CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;
--
CREATE TABLE tb_categorias (
	id INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(50) NOT NULL,
    tamanho VARCHAR(50),
    descricao VARCHAR(100)
);

CREATE TABLE tb_pizzas (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    ingredientes VARCHAR(255),
    preco DECIMAL (6,2),
    borda BOOLEAN,
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (tipo, tamanho, descricao) VALUES
	('Doces', 'Broto', 'Pizzas 20cm doces'),
	('Vegetarianas', 'Grande', 'Pizzas 40 cm sem carne mas com lactose'),
	('Veganas', 'Média', 'Pizzas 30 cm sem carne e sem lactose'),
	('Salgadas', 'Grande', 'Pizzas 40 cm Salgadas'),
	('Doces', 'Grande', 'Pizzas 40 cm doces');

INSERT INTO tb_pizzas (nome, ingredientes, preco, borda, categoria_id) VALUES
	('Calabresa', 'Calabresa, cebola, tomate', 45.00, TRUE, 4),
    ('Chocolate Branco', 'Leite Condensado, chocolate branco derretido, confete', 45.00, FALSE, 5),
    ('Marguerita', 'Queijo, azeitona, tomate, manjericão', 50.00 , TRUE, 2),
    ('Brocolis', 'brocolis, azeitona, tomate, alho frito, queijo vegano' , 30.00, FALSE, 3),
    ('Pretigio', 'Coco, chocolate, chocolate branco, creme' , 20.00, FALSE, 1),
    ('Veggie Mix', 'Legumes, queijo', 25.00, TRUE, 2),
    ('Especial da Casa Salgada', 'Segredo', 60.00, TRUE, 4),
    ('Especial da Casa Doce', 'Segredo', 60.00, TRUE, 5);
    
    SELECT * FROM tb_pizzas WHERE preco > 45.00;
	SELECT * FROM tb_pizzas WHERE preco >= 45.00;
    SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;
    
    SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';
    
    SELECT p.nome, p.preco, p.ingredientes, p.borda, c.tipo AS categoria, c.tamanho, c.descricao
    FROM tb_pizzas p
    INNER JOIN tb_categorias c
    ON p.categoria_id = c.id;
    
    SELECT p.nome, p.preco, p.ingredientes, p.borda, c.tipo AS categoria, c.tamanho, c.descricao
    FROM tb_pizzas p
    INNER JOIN tb_categorias c
    ON p.categoria_id = c.id
    WHERE c.tipo = 'Doces';
    
    SELECT nome, preco FROM tb_pizzas ORDER BY preco DESC LIMIT 3;
    
    
    
    
    
    
    
    
    
    
    
    




    

    