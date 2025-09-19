/*Criar tabelas*/

CREATE TABLE users(
    id_user SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone INT ,
    email VARCHAR(100) NOT NULL,
    login VARCHAR(100) NOT NULL
);

CREATE TABLE classificacao(
    id_categoria SERIAL PRIMARY KEY,
    genero VARCHAR(100) NOT NULL,
    descricao VARCHAR(100) NOT NULL,
    faixa_etaria VARCHAR(100) NOT NULL,
    localizacao VARCHAR(10) NOT NULL
);

CREATE TABLE autor(
    id_autor SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    genero VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50) NOT NULL
);

CREATE TABLE livros(
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    data_publicada DATE,
    editora VARCHAR(100) NOT NULL,
    id_autor INT REFERENCES autor(id_autor),
    id_categoria INT REFERENCES classificacao(id_categoria)
);

CREATE TABLE emprestimo(
    id_emprestimo SERIAL PRIMARY KEY,
    data_emprestimo DATE,
    status VARCHAR(100) NOT NULL,
    id_user INT REFERENCES users(id_user),
    id_categoria INT REFERENCES livros      (id_livro)
);


