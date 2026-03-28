CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE estudantes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    idade INT,
    turma VARCHAR(50),
    nota DECIMAL(4,2)
);

INSERT INTO estudantes (nome, idade, turma, nota) VALUES
("Yasmin", 32, "JS14", 10.0),
("André", 30, "JS14", 7.0),
("Marlos", 31, "JS14", 8.5),
("Wadssa", 28, "JS14", 9.0),
("Fernando", 20, "JS13", 2.5),
("Felipe", 21, "JS13", 3.0),
("João", 18, "JS13", 4.0),
("Maria", 40, "JS13", 5.0);

SELECT * FROM estudantes WHERE nota > 7.0;
SELECT * FROM estudantes WHERE nota < 7.0;
SELECT * FROM estudantes WHERE nota >= 7.0;

UPDATE estudantes SET nota = 7.5 WHERE id = 8;
UPDATE estudantes SET turma = "JS14" WHERE id = 8;