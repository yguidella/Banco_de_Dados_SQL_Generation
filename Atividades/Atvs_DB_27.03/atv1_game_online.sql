CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	arma VARCHAR(50) NOT NULL,
	forca INT
);

CREATE TABLE tb_personagens (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    poder INT,
    defesa INT,
	skill VARCHAR(100) NOT NULL,
    nivel INT,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome, arma, forca) VALUES
('Assassino', 'Adaga', 3),
('Mago', 'Cajado', 1),
('Arqueiro', 'Arco', 2),
('Selvagem', 'Mãos', 4),
('Guerreiro', 'Espada', 5);

INSERT INTO tb_personagens (nome, poder, defesa, skill, nivel, classe_id) VALUES
('Gandalf', 5000, 1000, 'Esconder', 5, 2),
('Legolas', 7000, 2000, 'Correr', 7, 3),
('Cavernoso', 8000, 3000, 'Braço', 8, 4),  
('Desnome', 9000, 4000, 'Fugir', 9, 1),
('Flint', 10000, 5000, 'Escudo', 10, 5),
('Bravus', 1500, 1500, 'Empurrão', 2, 5),
('Cal', 1200, 1800, 'Invisibilidade', 3, 2),
('Levioso', 1800, 2200, 'Enganar', 1, 1);

SELECT * FROM tb_personagens
WHERE poder > 2000;

SELECT * FROM tb_personagens
WHERE defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

SELECT p.nome, p.poder, p.defesa, p.nivel, p.skill, c.nome AS classe, c.arma, c.forca
FROM tb_personagens p 
INNER JOIN tb_classes c
ON p.classe_id = c.id;

SELECT p.nome, p.poder, p.defesa, p.nivel, p.skill, c.nome AS classe, c.arma, c.forca
FROM Tb_personagens p 
INNER JOIN tb_classes c
ON p.classe_id = c.id
WHERE c.nome = 'Assassino';





 

