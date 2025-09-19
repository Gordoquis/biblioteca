# Listar livros com autor e categoria
SELECT l.titulo, a.nome || ' ' || a.sobrenome AS autor, c.genero
FROM livros l
JOIN autor a ON l.id_autor = a.id_autor
JOIN classificacao c ON l.id_categoria = c.id_categoria;

# Ver empréstimos com usuário e livro
SELECT e.id_emprestimo, u.nome AS usuario, l.titulo, e.data_emprestimo, e.status
FROM emprestimo e
JOIN users u ON e.id_user = u.id_user
JOIN livros l ON e.id_livro = l.id_livro;

# Contar quantos livros por categoria
SELECT c.genero, COUNT(l.id_livro) AS total_livros
FROM classificacao c
LEFT JOIN livros l ON l.id_categoria = c.id_categoria
GROUP BY c.genero;
