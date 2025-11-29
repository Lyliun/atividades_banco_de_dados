CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(50) NOT NULL,
descricao VARCHAR(255),
dificuldade VARCHAR(20) 
);

CREATE TABLE tb_personagens (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(50) NOT NULL,
poder_ataque INT NOT NULL,
poder_defesa INT NOT NULL,
nivel INT NOT NULL,
classe_id INT,
FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome, descricao, dificuldade) VALUES
('Guerreiro', 'Especialista em combate corpo a corpo', 'Médio'),
('Mago', 'Manipula magias destrutivas', 'Difícil'),
('Arqueiro', 'Ataques à distância com alta precisão', 'Fácil'),
('Assassino', 'Ataques furtivos e alta agilidade', 'Difícil'),
('Paladino', 'Combina ataque e cura, muito resistente', 'Médio');

INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES
('Shaltear', 2500, 1800, 22, 1),
('Lilith', 1800, 1200, 18, 2),
('Abstra', 2100, 1600, 20, 3),
('Stardust', 3000, 2000, 25, 1),
('Seraphim', 1500, 2500, 19, 5),
('Cocytus', 800, 1100, 14, 3),
('Nightblade', 2700, 900, 23, 4),
('Ainz Own Gown', 2300, 1700, 21, 3);

SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

SELECT p.*, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classe_id = c.id;

SELECT p.*, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classe_id = c.id
WHERE c.nome = 'Arqueiro';