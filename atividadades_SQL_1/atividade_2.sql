CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE db_produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    descricao VARCHAR(255)
);

INSERT INTO db_produtos
(nome, categoria, preco, estoque, descricao) VALUES
('Mouse Gamer RGB', 'Periféricos', 150.00, 40, 'Mouse com iluminação RGB e 6 botões programáveis'),
('Teclado Mecânico Blue Switch', 'Periféricos', 420.00, 25, 'Teclado mecânico com switches blue'),
('Cadeira Gamer X3', 'Móveis', 1200.00, 10, 'Cadeira ergonômica com ajuste lombar'),
('Monitor 27" 144Hz', 'Monitores', 1899.00, 12, 'Monitor gamer 144Hz Full HD'),
('Headset Surround 7.1', 'Áudio', 320.00, 18, 'Headset com som surround e microfone removível'),
('Mesa Digitalizadora XP-Pen', 'Acessórios', 690.00, 8, 'Mesa digitalizadora para design e ilustração'),
('Webcam Full HD', 'Acessórios', 230.00, 50, 'Webcam 1080p com foco automático'),
('SSD 1TB NVMe', 'Armazenamento', 499.90, 100, 'SSD NVMe de alta velocidade 1TB');

-- Select com valor maior que 500

SELECT * FROM db_produtos
WHERE preco > 500;

-- Select com valor menor que 500

SELECT * FROM db_produtos
WHERE preco < 500;

-- Atualiza registro

UPDATE db_produtos 
SET preco = 450.00
WHERE id = 8;
