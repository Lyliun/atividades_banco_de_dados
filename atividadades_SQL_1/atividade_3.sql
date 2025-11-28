CREATE DATABASE db_escola;

USE db_escola;

CREATE TABLE estudantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    serie VARCHAR(20),
    nota DECIMAL(4,2) NOT NULL,
    turno VARCHAR(20)
);

INSERT INTO estudantes (nome, idade, serie, nota, turno) VALUES
('Ana Silva', 15, '9º Ano', 8.5, 'Manhã'),
('Bruno Santos', 16, '1º Ano', 6.8, 'Tarde'),
('Carla Pereira', 14, '8º Ano', 7.2, 'Manhã'),
('Daniel Rocha', 17, '2º Ano', 5.9, 'Noite'),
('Eduarda Paiva', 15, '9º Ano', 9.1, 'Manhã'),
('Felipe Gomes', 16, '1º Ano', 4.5, 'Tarde'),
('Giovana Martins', 13, '7º Ano', 7.8, 'Manhã'),
('Henrique Sousa', 17, '3º Ano', 6.0, 'Noite');

-- Select dos alunos com nota superior a 7

SELECT * FROM estudantes
WHERE nota > 7.0;

-- Select dos alunos com nota inferior a 7

SELECT * FROM estudantes
WHERE nota < 7.0;

-- Atualiza o registro

UPDATE estudantes
SET nota = 7.5
Where id = 6