CREATE TABLE aluno (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    curso_id INT,
    CONSTRAINT fk_curso FOREIGN KEY (curso_id) REFERENCES curso(id)
);


INSERT INTO aluno (nome, curso_id, email) VALUES 
('Alice Souza', 1, 'alice@email.com'),
('Bruno Lima', 2, 'bruno@email.com'),
('Carla Dias', 1, 'carla@email.com'),
('João Pedro', 3, 'joao@email.com');


INSERT INTO curso (nome, carga_horaria, docente_id) VALUES 
('Engenharia de Software', 3600, 1),
('Análise de Sistemas', 2800, 2),
('Ciência da Computação', 4000, 1),
('Engenharia de Hardware', 3600, 3),
('Análise de Dados', 1000, 2);