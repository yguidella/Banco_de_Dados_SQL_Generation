CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    nivel VARCHAR(50),
    descricao VARCHAR(100)
);

CREATE TABLE tb_cursos (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR (109) NOT NULL,
    instrutor VARCHAR(50),
    periodo VARCHAR(50),
    preco DECIMAL(8,2),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, nivel, descricao) VALUES
	('Java', 'Avançado', 'Cursos em Java'),
	('Inglês', 'Iniciante', 'Cursos de Speaking Inglês'),
	('Banco de Dados', 'Intermediário', 'Cursos de SQL'),
	('Excel', 'Iniciante', 'Cursos introdutórios'),
	('FullStack', 'Avançado', 'Cursos para quem quer fazer tudo');
    
INSERT INTO tb_cursos (nome, instrutor, periodo, preco, categoria_id) VALUES
	('Java EAD', 'Marlos', 'Manhã' , 455.00, 1),
    ('Java HÍBRIDO', 'André', 'Tarde', 620.00, 1),
    ('Inglês PRESENCIAL', 'Beatriz', 'Noite', 500.00, 2),
	('Inglês ONLINE', 'Bianca', 'Manhã', 300.00, 2),
    ('Banco de Dados na prática', 'Wadssa', 'Tarde', 800.00, 3),
    ('MySQL teórico', 'Júlia', 'Noite',  1000.00, 3),
    ('Excel - Introdução a criação de tabelas', 'Charles', 'Manhã', 550.00, 4),
    ('FullStack JavaScript', 'Geandro', 'Manhã', 9999.99, 5);
    
SELECT * FROM tb_cursos WHERE preco > 500.00;
SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE nome LIKE '%J%';

SELECT cs.nome, cs.instrutor, cs.periodo, cs.preco, ctg.nome AS categoria, ctg.nivel, ctg.descricao
FROM tb_cursos cs
INNER JOIN tb_categorias ctg
ON cs.categoria_id = ctg.id;

SELECT cs.nome, cs.instrutor, cs.periodo, cs.preco, ctg.nome AS categoria, ctg.nivel, ctg.descricao
FROM tb_cursos cs
INNER JOIN tb_categorias ctg
ON cs.categoria_id = ctg.id
WHERE ctg.nome = 'Java';

SELECT ctg.nome, AVG(cs.preco) AS media_preco
FROM tb_cursos cs
INNER JOIN tb_categorias ctg
ON cs.categoria_id = ctg.id
GROUP BY ctg.nome;

 



 

