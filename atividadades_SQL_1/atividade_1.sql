CREATE DATABASE db_rh;

USE db_rh;

CREATE TABLE colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    salario DECIMAL(10,2) NOT NULL,
    departamento VARCHAR(50),
    tempo_empresa INT -- em meses
);

INSERT INTO colaboradores (nome, cargo, salario, departamento, tempo_empresa) VALUES
('Mariana Alves', 'Analista de RH', 3200.00, 'Recursos Humanos', 18),
('João Pereira', 'Desenvolvedor Jr', 1800.00, 'Tecnologia', 6),
('Carlos Batista', 'Gerente de Projetos', 7500.00, 'TI', 36),
('Larissa Torres', 'Assistente Administrativo', 1900.00, 'Administração', 12),
('Fernanda Costa', 'Coordenadora de Marketing', 4200.00, 'Marketing', 24);

-- Select dos colaboradores com salários maior que 2000

SELECT * FROM colaboradores
WHERE salario > 2000;

-- Select dos colabores com salários menor que 2000

SELECT * FROM colaboradores
WHERE salario < 2000;

-- Atualiza registro

UPDATE colaboradores
SET salario = 2500.00
WHERE id = 2;