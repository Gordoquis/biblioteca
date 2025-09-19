# Inserindo usuários
INSERT INTO users (nome, telefone, email, login) VALUES
('Ana Silva', 119876543, 'ana.silva@email.com', 'anasilva'),   -- id_user = 1
('Carlos Souza', 219987654, 'carlos.souza@email.com', 'carloss'), -- id_user = 2
('Mariana Costa', 319123456, 'mariana.costa@email.com', 'maricosta'); -- id_user = 3

# Inserindo categorias/classificação
INSERT INTO classificacao (genero, descricao, faixa_etaria, localizacao) VALUES
('Ficção Científica', 'Livros de ficção futurista e científica', '12+', 'A1'), -- id_categoria = 1
('Romance', 'Histórias de amor e drama', '14+', 'B2'),                        -- id_categoria = 2
('História', 'Livros de fatos históricos', '10+', 'C3');                      -- id_categoria = 3

# Inserindo autores
INSERT INTO autor (nome, sobrenome, genero, nacionalidade) VALUES
('Isaac', 'Asimov', 'Masculino', 'Russo-Americano'),   -- id_autor = 1
('Jane', 'Austen', 'Feminino', 'Britânica'),           -- id_autor = 2
('Yuval', 'Harari', 'Masculino', 'Israelense');        -- id_autor = 3

# Inserindo livros (relacionando autor e categoria)
INSERT INTO livros (titulo, data_publicada, editora, id_autor, id_categoria) VALUES
('Fundação', '1951-06-01', 'Gnome Press', 1, 1),   -- id_livro = 1
('Orgulho e Preconceito', '1813-01-28', 'T. Egerton', 2, 2), -- id_livro = 2
('Sapiens: Uma Breve História da Humanidade', '2011-01-01', 'Harvill Secker', 3, 3); -- id_livro = 3

# Inserindo empréstimos (relacionando usuário e livro)
INSERT INTO emprestimo (data_emprestimo, status, id_user, id_livro) VALUES
('2025-09-01', 'Em andamento', 1, 1), -- Ana pegou "Fundação"
('2025-09-05', 'Concluído', 2, 2),   -- Carlos pegou "Orgulho e Preconceito"
('2025-09-10', 'Em andamento', 3, 3); -- Mariana pegou "Sapiens"