-- Cria tabela de usuários
CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    idade INTEGER,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Inserindo dados de teste
INSERT INTO usuarios (nome, email, idade) VALUES
('João Silva', 'joao@email.com', 25),
('Maria Souza', 'maria@email.com', 30),
('Carlos Lima', 'carlos@email.com', 22),
('Ana Costa', 'ana@email.com', 28),
('Pedro Santos', 'pedro@email.com', 35);

-- Outra tabela de exemplo
CREATE TABLE posts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    titulo TEXT NOT NULL,
    conteudo TEXT,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
);

-- Inserindo posts
INSERT INTO posts (usuario_id, titulo, conteudo) VALUES
(1, 'Meu primeiro post', 'Conteúdo do primeiro post'),
(2, 'Aprendendo SQLite', 'SQLite é muito leve e rápido'),
(1, 'JavaScript + SQLite', 'Usando sql.js no navegador'),
(3, 'GitHub Pages', 'Hospedando projetos estáticos');

-- consulta dados
SELECT * from usuarios;

SELECT * from posts;
