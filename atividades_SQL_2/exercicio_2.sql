CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255)
);

CREATE TABLE tb_pizzas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tamanho VARCHAR(20),
    preco DECIMAL(10,2) NOT NULL,
    ingredientes VARCHAR(255),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Tradicional', 'Pizzas clássicas e populares'),
('Premium', 'Sabores especiais e ingredientes selecionados'),
('Doce', 'Pizzas com coberturas doces'),
('Vegetariana', 'Pizzas sem carne, com ingredientes naturais'),
('Apimentada', 'Pizzas com toque picante');

INSERT INTO tb_pizzas (nome, tamanho, preco, ingredientes, categoria_id) VALUES
('Margherita', 'Grande', 42.00, 'Queijo, tomate, manjericão', 1),
('Calabresa', 'Média', 48.00, 'Calabresa, cebola, queijo', 1),
('Chocolate', 'Média', 55.00, 'Chocolate ao leite', 3),
('Brigadeiro', 'Grande', 65.00, 'Chocolate e granulado', 3),
('Pepperoni Premium', 'Grande', 75.00, 'Pepperoni especial, queijo', 2),
('Vegetariana Verde', 'Grande', 58.00, 'Tomate, rúcula, queijo branco', 4),
('Mexicana Hot', 'Grande', 82.00, 'Pimenta jalapeño, carne, queijo', 5),
('Muçarela', 'Média', 39.00, 'Queijo muçarela, orégano', 1);

-- SELECT das pizzas com preço > 45
SELECT * FROM tb_pizzas
WHERE preco > 45.00;

-- SELECT das pizzas com preço entre 50 e 100
SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

-- SELECT das pizzas cujo nome contém a letra M
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- SELECT com INNER JOIN exibindo pizzas + categorias
SELECT p.*, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id;

-- SELECT de pizzas de uma categoria específica
SELECT p.*, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id
WHERE c.nome = 'Doce';