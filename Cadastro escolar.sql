CREATE DATABASE escola_portfolio;
USE escola_portfolio;

SELECT DATABASE();

CREATE TABLE cursos (
    id_curso INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    PRIMARY KEY (id_curso)
);

CREATE TABLE aluno (
    id_aluno INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    PRIMARY KEY (id_aluno)
);

CREATE TABLE professor (
    id_professor INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100),
    PRIMARY KEY (id_professor)
);

CREATE TABLE disciplina (
    id_disciplina INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    id_professor INT,
    PRIMARY KEY (id_disciplina),
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor)
);

CREATE TABLE matricula (
    id_matricula INT NOT NULL AUTO_INCREMENT,
    id_aluno INT NOT NULL,
    id_curso INT NOT NULL,
    data_matricula DATE NOT NULL,
    PRIMARY KEY (id_matricula),
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

SHOW TABLES;

INSERT INTO cursos (nome, carga_horaria) VALUES
('Análise e Desenvolvimento de Sistemas', 2400),
('Ciência de Dados', 2200),
('Sistemas de Informação', 2600);

INSERT INTO aluno (nome, email) VALUES
('Brendo Barbosa', 'brendo@email.com'),
('Maria Santos', 'maria@email.com'),
('João Oliveira', 'joao@email.com');

INSERT INTO professor (nome, especialidade) VALUES
('Carlos Souza', 'Banco de Dados'),
('Ana Lima', 'Programação'),
('Marcos Pereira', 'Redes');

INSERT INTO disciplina (nome, id_professor) VALUES
('Banco de Dados I', 1),
('Programação Web', 2),
('Redes de Computadores', 3);

INSERT INTO matricula (id_aluno, id_curso, data_matricula) VALUES
(1, 1, '2025-02-01'),
(2, 2, '2025-02-05'),
(3, 1, '2025-02-10');

SELECT * FROM professor;

SELECT
    a.nome AS aluno,
    c.nome AS curso,
    m.data_matricula
FROM matricula m
JOIN aluno a ON m.id_aluno = a.id_aluno
JOIN cursos c ON m.id_curso = c.id_curso;

SELECT
    c.nome AS curso,
    COUNT(m.id_aluno) AS total_alunos
FROM cursos c
LEFT JOIN matricula m ON c.id_curso = m.id_curso
GROUP BY c.nome;

CREATE VIEW vw_matriculas AS
SELECT
    a.nome AS aluno,
    c.nome AS curso,
    m.data_matricula
FROM matricula m
JOIN aluno a ON m.id_aluno = a.id_aluno
JOIN cursos c ON m.id_curso = c.id_curso;


SELECT * FROM vw_matriculas
WHERE curso = 'Análise e Desenvolvimento de Sistemas';

SELECT * FROM vw_matriculas
WHERE data_matricula >= '2025-02-05';

USE escola_portfolio;

DELIMITER $$

CREATE PROCEDURE sp_matricular_aluno (
    IN p_id_aluno INT,
    IN p_id_curso INT,
    IN p_data DATE
)
BEGIN
    INSERT INTO matricula (id_aluno, id_curso, data_matricula)
    VALUES (p_id_aluno, p_id_curso, p_data);
END$$

DELIMITER ;

CALL sp_matricular_aluno(1, 2, '2025-03-01');

USE escola_portfolio;

Create Table log_matricula (
id_log INT Auto_INCREMENT PRIMARY KEY,
id_aluno INT,
id_curso INT,
data_matricula DATE,
data_registro DATETIME
); 

DELIMITER $$

CREATE TRIGGER try_log_matricula
AFTER INSERT ON matricula
FOR EACH ROW
BEGIN
	Insert into log_matricula (
		id_aluno,
        id_curso,
        data_matricula,
        data_registro
    )
    Values (
    NEW.id_aluno,
    NEW.id_curso,
    NEW.data_matricula,
    NOW()
);
END$$
DELIMITER ;

CALL sp_matricular_aluno (2, 1, '2025-03-05');
SELECT * FROM log_matricula;

SELECT * FROM matricula;














