CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255)
);

CREATE TABLE tb_cursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    nivel VARCHAR(20),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Programação', 'Cursos focados em linguagens e desenvolvimento de software'),
('Designer', 'Cursos para criação gráfica e experiência visual'),
('Marketing', 'Cursos voltados a vendas, SEO e marketing digital'),
('Carreira', 'Cursos de desenvolvimento profissional e soft skills'),
('Dados', 'Cursos de análise, BI e ciência de dados');

INSERT INTO tb_cursos (nome, carga_horaria, preco, nivel, categoria_id) VALUES
('Java Completo', 80, 750.00, 'Intermediário', 1),
('Python para Análise de Dados', 60, 900.00, 'Intermediário', 5),
('Design UX/UI', 50, 650.00, 'Iniciante', 2),
('Marketing Digital Essencial', 40, 450.00, 'Iniciante', 3),
('Gestão de Carreira Profissional', 30, 520.00, 'Iniciante', 4),
('Java Avançado', 90, 1100.00, 'Avançado', 1),
('Introdução ao SQL', 25, 300.00, 'Iniciante', 5),
('JavaScript do Zero ao Pro', 70, 700.00, 'Intermediário', 1);

-- SELECT dos cursos com preço > 500
SELECT * FROM tb_cursos
WHERE preco > 500.00;

-- SELECT dos cursos com preço entre 600 e 1000
SELECT * FROM tb_cursos
WHERE preco BETWEEN 600.00 AND 1000.00;

-- SELECT dos cursos cujo nome contém a letra 'J'
SELECT * FROM tb_cursos
WHERE nome LIKE '%J%';

-- SELECT com INNER JOIN unindo cursos + categorias
SELECT c.*, cat.nome AS categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat
ON c.categoria_id = cat.id;

-- SELECT trazendo somente cursos da categoria Java (Programação)
SELECT c.*, cat.nome AS categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat
ON c.categoria_id = cat.id
WHERE cat.nome = 'Programação';