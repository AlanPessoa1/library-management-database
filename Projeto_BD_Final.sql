CREATE DATABASE Biblioteca1;
USE Biblioteca1;
drop database biblioteca1;

CREATE TABLE ENDERECO (
    codigo_endereco INT AUTO_INCREMENT PRIMARY KEY,
    rua VARCHAR(255),
    numero VARCHAR(10),
    complemento VARCHAR(100),
    bairro VARCHAR(100),
    cidade VARCHAR(100),
    cep VARCHAR(10)
);

CREATE TABLE USUARIO (
    codigo_usuario INT PRIMARY KEY auto_increment,
	nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    data_nascimento DATE,
    codigo_endereco INT,
    email VARCHAR(255) UNIQUE,
    login VARCHAR(50) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    usuario_status ENUM('liberado', 'advertido', 'bloqueado') DEFAULT 'liberado',
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (codigo_endereco) REFERENCES ENDERECO(codigo_endereco)
);

CREATE TABLE AUTOR (
    codigo_autor INT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    pseudonimo VARCHAR(100),
    data_nascimento DATE,
    nacionalidade VARCHAR(100)
);

CREATE TABLE GENERO_LITERARIO (
    codigo_genero INT AUTO_INCREMENT PRIMARY KEY,
    nome_genero VARCHAR(100) UNIQUE NOT NULL,
    descricao TEXT
);

CREATE TABLE OBRAIMPRESSA (
    codigo_obra INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    tipo ENUM('Livro', 'ArtigoCientifico') NOT NULL,
    genero_literario VARCHAR(100),
    resumo TEXT,
    referencia_bibliografica TEXT,
    quantidade INT DEFAULT 1,
    idioma VARCHAR(50),
    numero_paginas INT,
    ano_publicacao SMALLINT, 
    editora VARCHAR(255),
    codigo_autor INT,
    codigo_genero INT,
    FOREIGN KEY (codigo_autor) REFERENCES AUTOR(codigo_autor),
    FOREIGN KEY (codigo_genero) REFERENCES GENERO_LITERARIO(codigo_genero)
);

CREATE TABLE CLASSIFICA_OBRA (
    codigo_obra INT,
    codigo_genero INT,
    PRIMARY KEY (codigo_obra, codigo_genero),
    FOREIGN KEY (codigo_obra) REFERENCES OBRAIMPRESSA(codigo_obra),
    FOREIGN KEY (codigo_genero) REFERENCES GENERO_LITERARIO(codigo_genero)
);

CREATE TABLE ESCREVE_OBRA (
    codigo_autor INT,
    codigo_obra INT,
    PRIMARY KEY (codigo_autor, codigo_obra),
    FOREIGN KEY (codigo_autor) REFERENCES AUTOR(codigo_autor),
    FOREIGN KEY (codigo_obra) REFERENCES OBRAIMPRESSA(codigo_obra)
);

CREATE TABLE EMPRESTIMO (
    codigo_emprestimo INT AUTO_INCREMENT PRIMARY KEY,
    data_emprestimo DATE NOT NULL,
    data_entrega DATE NOT NULL,
    data_devolucao_efetiva DATE DEFAULT NULL,
    codigo_usuario INT,
    codigo_obra INT,
    status_emprestimo ENUM('ativo', 'concluído', 'pendente') DEFAULT 'ativo',
    observacoes TEXT,
    FOREIGN KEY (codigo_usuario) REFERENCES USUARIO(codigo_usuario),
    FOREIGN KEY (codigo_obra) REFERENCES OBRAIMPRESSA(codigo_obra)
);

CREATE TABLE RESERVA (
    codigo_reserva INT AUTO_INCREMENT PRIMARY KEY,
    codigo_usuario INT,
    codigo_obra INT,
    data_reserva DATE NOT NULL,
    status_reserva ENUM('pendente', 'atendida', 'cancelada') DEFAULT 'pendente',
    FOREIGN KEY (codigo_usuario) REFERENCES USUARIO(codigo_usuario),
    FOREIGN KEY (codigo_obra) REFERENCES OBRAIMPRESSA(codigo_obra)
);

CREATE TABLE MULTA (
    codigo_multa INT AUTO_INCREMENT PRIMARY KEY,
    codigo_emprestimo INT,
    valor DECIMAL(6,2) NOT NULL,
    data_emissao DATETIME DEFAULT CURRENT_TIMESTAMP,
    status_multa ENUM('pendente', 'paga') DEFAULT 'pendente',
    FOREIGN KEY (codigo_emprestimo) REFERENCES EMPRESTIMO(codigo_emprestimo)
);

CREATE TABLE AVALIACAO (
    codigo_avaliacao INT AUTO_INCREMENT PRIMARY KEY,
    codigo_usuario INT,
    codigo_obra INT,
    nota INT CHECK (nota BETWEEN 1 AND 5),
    comentario TEXT,
    data_avaliacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (codigo_usuario) REFERENCES USUARIO(codigo_usuario),
    FOREIGN KEY (codigo_obra) REFERENCES OBRAIMPRESSA(codigo_obra)
);

CREATE TABLE ADMINISTRA_USUARIO (
    codigo_log INT AUTO_INCREMENT PRIMARY KEY, 
    codigo_admin INT NOT NULL, 
    codigo_usuario INT NOT NULL, 
    data_acao DATETIME DEFAULT CURRENT_TIMESTAMP,
    tipo_acao ENUM('bloquear', 'desbloquear', 'promover') NOT NULL,  
    FOREIGN KEY (codigo_admin) REFERENCES usuario(codigo_usuario),  
    FOREIGN KEY (codigo_usuario) REFERENCES usuario(codigo_usuario) 
);
select *
from biblioteca1.administra_usuario;

CREATE TABLE GERENCIA_OBRA (
    codigo_log INT AUTO_INCREMENT PRIMARY KEY,
    codigo_admin INT NOT NULL,
    codigo_obra INT NOT NULL,
    data_acao DATETIME DEFAULT CURRENT_TIMESTAMP,
    tipo_acao ENUM('adicionar', 'editar', 'remover') NOT NULL,
    FOREIGN KEY (codigo_admin) REFERENCES USUARIO(codigo_usuario),
    FOREIGN KEY (codigo_obra) REFERENCES OBRAIMPRESSA(codigo_obra)
);
select *
from biblioteca1.gerencia_obra;

INSERT INTO ENDERECO (rua, numero, complemento, bairro, cidade, cep) VALUES
('Rua das Flores', '123', 'Apto 101', 'Centro', 'São Paulo', '01001-000'),
('Av. Paulista', '1000', 'Bloco B', 'Bela Vista', 'São Paulo', '01310-000'),
('Rua do Comércio', '50', NULL, 'Boa Viagem', 'Recife', '51020-300'),
('Av. Beira Mar', '456', 'Casa', 'Meireles', 'Fortaleza', '60165-121'),
('Rua XV de Novembro', '789', 'Sala 2', 'Centro', 'Curitiba', '80020-310'),
('Rua Augusta', '305', NULL, 'Consolação', 'São Paulo', '01304-000'),
('Av. Atlântica', '908', 'Cobertura', 'Copacabana', 'Rio de Janeiro', '22010-000'),
('Rua das Palmeiras', '56', 'Casa', 'Jardins', 'São Paulo', '01420-000'),
('Av. Boa Viagem', '112', NULL, 'Boa Viagem', 'Recife', '51030-001'),
('Rua da Praia', '77', 'Casa', 'Centro', 'Florianópolis', '88010-500'),
('Rua do Sol', '89', 'Sala 3', 'Centro', 'Salvador', '40020-900'),
('Rua das Laranjeiras', '210', 'Bloco A', 'Laranjeiras', 'Rio de Janeiro', '22240-010'),
('Av. Independência', '132', 'Apto 402', 'Centro', 'Porto Alegre', '90035-070'),
('Rua dos Pássaros', '45', NULL, 'Vila Madalena', 'São Paulo', '05440-000'),
('Av. Brasil', '550', 'Casa', 'Centro', 'Belo Horizonte', '30120-050');

INSERT INTO USUARIO (codigo_usuario, nome, cpf, data_nascimento, codigo_endereco, email, login, senha, usuario_status, data_cadastro, is_admin) 
VALUES 
(1, 'João Silva', '12345678901', '1990-05-15', 1, 'joao.silva@email.com', 'joaosilva', 'senha123', 'liberado', '2024-02-20', FALSE),
(2, 'Maria Oliveira', '23456789012', '1985-03-20', 2, 'maria.oliveira@email.com', 'mariaoliveira', 'senha456', 'advertido', '2024-01-15', FALSE),
(3, 'Carlos Souza', '34567890123', '1992-08-10', 3, 'carlos.souza@email.com', 'carlossouza', 'senha789', 'liberado', '2023-12-05', TRUE),
(4, 'Ana Pereira', '45678901234', '1980-10-25', 4, 'ana.pereira@email.com', 'anapereira', 'senha101', 'bloqueado', '2023-11-10', FALSE),
(5, 'Lucas Silva', '56789012345', '1988-11-13', 5, 'lucas.silva@email.com', 'lucassilva', 'senha112', 'liberado', '2024-02-01', FALSE),
(6, 'Beatriz Costa', '67890123456', '1995-07-01', 6, 'beatriz.costa@email.com', 'beatrizcosta', 'senha1234', 'liberado', '2023-10-25', TRUE),
(7, 'Felipe Gomes', '78901234567', '1987-01-30', 7, 'felipe.gomes@email.com', 'felipegomes', 'senha2345', 'advertido', '2024-01-10', FALSE),
(8, 'Julia Rocha', '89012345678', '1993-06-12', 8, 'julia.rocha@email.com', 'juliarocha', 'senha3456', 'liberado', '2023-09-30', FALSE),
(9, 'Ricardo Lima', '90123456789', '1994-09-09', 9, 'ricardo.lima@email.com', 'ricardolima', 'senha4567', 'bloqueado', '2023-08-15', FALSE),
(10, 'Roberta Alves', '12345987654', '1982-05-04', 10, 'roberta.alves@email.com', 'robertaalves', 'senha5678', 'liberado', '2024-02-18', FALSE),
(11, 'Eduardo Silva', '23456098765', '1980-11-15', 11, 'eduardo.silva@email.com', 'eduardosilva', 'senha6789', 'advertido', '2023-07-05', FALSE),
(12, 'Fernanda Costa', '34567109876', '1992-03-29', 12, 'fernanda.costa@email.com', 'fernandacosta', 'senha7890', 'liberado', '2023-06-20', FALSE),
(13, 'Victor Santos', '45678210987', '1985-02-14', 13, 'victor.santos@email.com', 'victorsantos', 'senha8901', 'bloqueado', '2024-01-25', FALSE),
(14, 'Camila Oliveira', '56789321098', '1996-05-22', 14, 'camila.oliveira@email.com', 'camilaoliveira', 'senha9012', 'liberado', '2024-02-10', TRUE);

INSERT INTO AUTOR (codigo_autor, nome, pseudonimo, data_nascimento, nacionalidade) 
VALUES 
(1, 'J.K. Rowling', 'Robert Galbraith', '1965-07-31', 'Britânica'),
(2, 'George R.R. Martin', 'G.R.R. Martin', '1948-09-20', 'Americana'),
(3, 'Isaac Asimov', NULL, '1920-01-02', 'Russo-Americano'),
(4, 'J.R.R. Tolkien', 'John Ronald Reuel Tolkien', '1892-01-03', 'Britânica'),
(5, 'Agatha Christie', NULL, '1890-09-15', 'Britânica'),
(6, 'H.G. Wells', NULL, '1866-09-21', 'Britânico'),
(7, 'Stephen King', NULL, '1947-09-21', 'Americano'),
(8, 'F. Scott Fitzgerald', NULL, '1896-09-24', 'Americano'),
(9, 'Ernest Hemingway', NULL, '1899-07-21', 'Americano'),
(10, 'Virginia Woolf', NULL, '1882-01-25', 'Britânica'),
(11, 'Mark Twain', NULL, '1835-11-30', 'Americano'),
(12, 'Oscar Wilde', NULL, '1854-10-16', 'Irlandês'),
(13, 'Hermann Hesse', NULL, '1877-07-02', 'Alemão'),
(14, 'Haruki Murakami', NULL, '1949-01-12', 'Japonês');

INSERT INTO GENERO_LITERARIO (nome_genero, descricao) 
VALUES 
('Fantasia', 'Gênero literário de ficção que envolve elementos mágicos.'),
('Ficção Científica', 'Ficção que lida com avanços tecnológicos e científicos.'),
('Mistério', 'Gênero literário voltado para enigmas e investigações.'),
('Romance', 'Gênero que explora relações amorosas e sociais.'),
('Aventura', 'Gênero caracterizado por situações emocionantes e arriscadas.'),
('Drama', 'Gênero literário que explora emoções e conflitos internos.'),
('Terror', 'Gênero focado em criar medo e suspense.'),
('Thriller', 'Gênero de suspense, geralmente envolvendo mistério e tensão.'),
('Suspense', 'Gênero que provoca expectativa e ansiedade no leitor.'),
('Poesia', 'Gênero literário baseado em expressões artísticas e simbólicas.'),
('Biografia', 'Gênero que narra a vida de uma pessoa real.'),
('Crônica', 'Narrativas curtas que refletem observações cotidianas e sociais.'),
('Ensaios', 'Gênero que aborda temas específicos de maneira profunda e reflexiva.'),
('Comédia', 'Gênero literário que tem como objetivo principal o humor.');

INSERT INTO OBRAIMPRESSA (titulo, tipo, genero_literario, resumo, referencia_bibliografica, quantidade, idioma, numero_paginas, ano_publicacao, editora, codigo_autor, codigo_genero) 
VALUES 
('Harry Potter e a Pedra Filosofal', 'Livro', 'Fantasia', 'Um menino descobre que é um bruxo e vai para uma escola de magia.', 'J.K. Rowling. Harry Potter e a Pedra Filosofal. Editora X, 1997.', 10, 'Português', 320, 1997, 'Editora X', 1, 1),
('Game of Thrones', 'Livro', 'Fantasia', 'Famílias lutam pelo poder no reino de Westeros.', 'George R.R. Martin. Game of Thrones. Editora Y, 1996.', 5, 'Português', 700, 1996, 'Editora Y', 2, 1),
('Fundação', 'Livro', 'Ficção Científica', 'Uma sociedade no futuro luta para manter o conhecimento e evitar a queda do império galáctico.', 'Isaac Asimov. Fundação. Editora Z, 1951.', 7, 'Português', 500, 1951, 'Editora Z', 3, 2),
('O Hobbit', 'Livro', 'Fantasia', 'A jornada de Bilbo Bolseiro em busca de um tesouro perdido.', 'J.R.R. Tolkien. O Hobbit. Editora A, 1937.', 4, 'Português', 310, 1937, 'Editora A', 4, 1),
('Assassinato no Expresso do Oriente', 'Livro', 'Mistério', 'Hercule Poirot resolve um assassinato a bordo de um trem.', 'Agatha Christie. Assassinato no Expresso do Oriente. Editora B, 1934.', 6, 'Português', 250, 1934, 'Editora B', 5, 3),
('A Guerra dos Mundos', 'Livro', 'Ficção Científica', 'Alienígenas invadem a Terra e a humanidade luta pela sobrevivência.', 'H.G. Wells. A Guerra dos Mundos. Editora C, 1898.', 8, 'Português', 300, 1898, 'Editora C', 6, 2),
('It – A Coisa', 'Livro', 'Terror', 'Entidade maligna assombra uma cidade americana.', 'Stephen King. It – A Coisa. Editora D, 1986.', 10, 'Português', 1100, 1986, 'Editora D', 7, 7),
('O Grande Gatsby', 'Livro', 'Romance', 'A história de um milionário solitário nos anos 1920.', 'F. Scott Fitzgerald. O Grande Gatsby. Editora E, 1925.', 4, 'Português', 200, 1925, 'Editora E', 8, 4),
('O Velho e o Mar', 'Livro', 'Drama', 'A luta de um homem idoso contra um peixe enorme.', 'Ernest Hemingway. O Velho e o Mar. Editora F, 1952.', 3, 'Português', 130, 1952, 'Editora F', 9, 6),
('Mrs. Dalloway', 'Livro', 'Drama', 'A história de Clarissa Dalloway e suas reflexões.', 'Virginia Woolf. Mrs. Dalloway. Editora G, 1925.', 4, 'Português', 250, 1925, 'Editora G', 10, 6),
('As Aventuras de Tom Sawyer', 'Livro', 'Aventura', 'A história de Tom e seu amigo Huck Finn em aventuras no rio Mississippi.', 'Mark Twain. As Aventuras de Tom Sawyer. Editora H, 1876.', 6, 'Português', 300, 1876, 'Editora H', 11, 5),
('O Retrato de Dorian Gray', 'Livro', 'Romance', 'Um homem mantém sua juventude, enquanto seu retrato envelhece.', 'Oscar Wilde. O Retrato de Dorian Gray. Editora I, 1890.', 3, 'Português', 270, 1890, 'Editora I', 12, 4),
('O Lobo das Estepes', 'Livro', 'Drama', 'A luta interna de um homem dividido entre dois mundos.', 'Hermann Hesse. O Lobo das Estepes. Editora J, 1927.', 4, 'Português', 200, 1927, 'Editora J', 13, 6),
('Norwegian Wood', 'Livro', 'Romance', 'A história de um jovem e suas relações amorosas e pessoais.', 'Haruki Murakami. Norwegian Wood. Editora K, 1987.', 5, 'Português', 300, 1987, 'Editora K', 14, 4);

INSERT INTO CLASSIFICA_OBRA (codigo_obra, codigo_genero) VALUES
(1, 1), (2, 1), (3, 2), (4, 1), (5, 3), (6, 2), (7, 7), (8, 4), (9, 6), (10, 6), (11, 5), (12, 4), (13, 6), (14, 4);

INSERT INTO ESCREVE_OBRA (codigo_autor, codigo_obra) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12), (13, 13), (14, 14);

INSERT INTO EMPRESTIMO (data_emprestimo, data_entrega, data_devolucao_efetiva, codigo_usuario, codigo_obra, status_emprestimo, observacoes) VALUES
('2024-02-01', '2024-02-15', '2024-02-14', 1, 3, 'concluído', 'Devolvido no prazo'),
('2024-02-05', '2024-02-19', NULL, 2, 7, 'ativo', 'Usuário ainda não devolveu'),
('2024-01-20', '2024-02-03', '2024-02-02', 3, 5, 'concluído', 'Livro devolvido em ótimo estado'),
('2024-02-10', '2024-02-24', NULL, 4, 2, 'ativo', 'Usuário pegou recentemente'),
('2024-01-15', '2024-01-29', '2024-01-30', 5, 6, 'concluído', 'Devolução feita com 1 dia de atraso'),
('2024-01-28', '2024-02-11', NULL, 6, 8, 'pendente', 'Atraso de devolução, usuário advertido'),
('2024-02-03', '2024-02-17', NULL, 7, 12, 'ativo', NULL),
('2024-02-07', '2024-02-21', '2024-02-19', 8, 4, 'concluído', 'Devolução antecipada'),
('2024-01-25', '2024-02-08', '2024-02-07', 9, 9, 'concluído', 'Livro devolvido com pequena avaria'),
('2024-02-12', '2024-02-26', NULL, 10, 1, 'ativo', NULL),
('2024-01-30', '2024-02-13', '2024-02-14', 11, 14, 'concluído', 'Artigo científico devolvido no prazo'),
('2024-02-09', '2024-02-23', NULL, 12, 10, 'ativo', NULL),
('2024-01-22', '2024-02-05', '2024-02-06', 13, 14, 'concluído', 'Livro devolvido com leve amassado na capa'),
('2024-02-06', '2024-02-20', NULL, 14, 11, 'ativo', NULL),
('2024-01-18', '2024-02-01', '2024-02-02', 14, 13, 'concluído', 'Livro devolvido após 1 dia de atraso');

INSERT INTO RESERVA (codigo_usuario, codigo_obra, data_reserva, status_reserva) VALUES
(1, 5, '2024-02-10', 'pendente'),
(2, 7, '2024-01-15', 'atendida'),
(3, 3, '2024-02-05', 'pendente'),
(4, 10, '2024-01-28', 'cancelada'),
(5, 12, '2024-02-07', 'pendente'),
(6, 1, '2024-01-20', 'atendida'),
(7, 8, '2024-02-02', 'pendente'),
(8, 4, '2024-01-18', 'cancelada'),
(9, 9, '2024-02-11', 'pendente'),
(10, 2, '2024-01-30', 'atendida'),
(11, 6, '2024-02-14', 'pendente'),
(12, 13, '2024-01-25', 'atendida'),
(13, 11, '2024-02-06', 'pendente'),
(14, 14, '2024-01-22', 'cancelada');

INSERT INTO MULTA (codigo_emprestimo, valor, data_emissao, status_multa) VALUES
(4, 5.00, '2024-02-05', 'paga'),
(8, 10.00, '2024-02-13', 'pendente'),
(12, 3.50, '2024-02-14', 'paga'),
(14, 7.00, '2024-02-02', 'pendente'),
(7, 20.00, '2024-02-12', 'pendente'),
(3, 4.00, '2024-02-06', 'paga'),
(9, 6.50, '2024-02-17', 'pendente'),
(5, 2.00, '2024-02-08', 'paga'),
(10, 8.00, '2024-02-20', 'pendente'),
(1, 15.00, '2024-02-10', 'pendente'),
(2, 12.50, '2024-01-22', 'paga'),
(6, 9.00, '2024-01-19', 'pendente'),
(11, 11.00, '2024-02-14', 'pendente'),
(13, 5.50, '2024-02-10', 'paga'),
(15, 13.00, '2024-02-09', 'pendente');

INSERT INTO AVALIACAO (codigo_usuario, codigo_obra, nota, comentario, data_avaliacao) VALUES
(1, 3, 5, 'Ótimo livro! Muito envolvente.', '2024-02-15'),
(2, 7, 4, 'Muito interessante, mas poderia ter mais detalhes.', '2024-01-25'),
(3, 1, 5, 'Adorei! Recomendo para todos.', '2024-02-10'),
(4, 5, 3, 'História um pouco previsível, mas ainda assim boa.', '2024-01-30'),
(5, 10, 5, 'Uma leitura incrível e inspiradora.', '2024-02-12'),
(6, 2, 4, 'Fantasioso e bem construído, vale a pena.', '2024-01-22'),
(7, 6, 2, 'Não gostei tanto, achei a narrativa lenta.', '2024-02-08'),
(8, 4, 5, 'Muito bom! Mantém o suspense até o final.', '2024-01-18'),
(9, 8, 3, 'Bom conteúdo, mas um pouco técnico demais.', '2024-02-05'),
(10, 12, 4, 'Dramático e emocionante, gostei bastante.', '2024-02-11'),
(11, 9, 5, 'Autoajuda excelente, mudou minha perspectiva.', '2024-02-07'),
(12, 14, 4, 'Uma abordagem profunda da psicologia.', '2024-01-28'),
(13, 13, 5, 'Muito bem escrito, aborda bem o tema de IA.', '2024-02-14'),
(14, 11, 3, 'Bom, mas esperava mais detalhes na investigação.', '2024-02-02');

INSERT INTO ADMINISTRA_USUARIO (codigo_admin, codigo_usuario, data_acao, tipo_acao) VALUES
(14, 1, '2024-02-10', 'bloquear'),
(14, 2, '2024-01-15', 'desbloquear'),
(14, 3, '2024-02-05', 'promover'),
(3, 4, '2024-01-30', 'bloquear'),
(3, 5, '2024-02-12', 'desbloquear'),
(3, 6, '2024-01-22', 'promover'),
(6, 7, '2024-02-08', 'bloquear'),
(6, 8, '2024-01-18', 'desbloquear'),
(6, 9, '2024-02-05', 'bloquear'),
(3, 10, '2024-02-11', 'desbloquear'),
(3, 11, '2024-02-07', 'promover'),
(6, 12, '2024-01-28', 'bloquear'),
(6, 13, '2024-02-14', 'desbloquear'),
(3, 14, '2024-02-02', 'bloquear');

INSERT INTO GERENCIA_OBRA (codigo_admin, codigo_obra, data_acao, tipo_acao) VALUES
(14, 1, '2024-02-10', 'adicionar'),
(14, 2, '2024-01-15', 'editar'),
(14, 3, '2024-02-05', 'editar'),
(3, 4, '2024-01-30', 'editar'),
(3, 5, '2024-02-12', 'editar'),
(3, 6, '2024-01-22', 'editar'),
(6, 7, '2024-02-08', 'editar'),
(6, 8, '2024-01-18', 'editar'),
(6, 9, '2024-02-05', 'adicionar'),
(3, 10, '2024-02-11', 'adicionar'),
(3, 11, '2024-02-07', 'editar'),
(6, 12, '2024-01-28', 'editar'),
(6, 13, '2024-02-14', 'editar'),
(3, 14, '2024-02-02', 'editar');

-- Projeto Parte 2:


-- (1.1) Consulta com JOIN: Listar os usuários que pegaram mais de um empréstimo e a quantidade de livros emprestados
SELECT u.nome AS usuario, COUNT(e.codigo_emprestimo) AS total_emprestimos
FROM EMPRESTIMO e
JOIN USUARIO u ON e.codigo_usuario = u.codigo_usuario
GROUP BY u.nome
HAVING COUNT(e.codigo_emprestimo) > 1
ORDER BY total_emprestimos DESC;

-- (1.2) Consulta com SEMI-JOIN: Listar usuários que pegaram livros publicados antes do ano 2000
SELECT DISTINCT u.nome, u.login
FROM USUARIO u
WHERE EXISTS (
    SELECT 1 FROM EMPRESTIMO e
    JOIN OBRAIMPRESSA o ON e.codigo_obra = o.codigo_obra
    WHERE e.codigo_usuario = u.codigo_usuario
    AND o.ano_publicacao < 2000
);


-- (2) Alterar uma tabela (esquema):

-- (2.1) Adicionar uma nova coluna "telefone_secundario" na tabela USUARIO
ALTER TABLE USUARIO ADD telefone_secundario VARCHAR(15) NULL;
DESCRIBE USUARIO;

-- (2.2) Remover a coluna "complemento" da tabela ENDERECO
ALTER TABLE ENDERECO DROP COLUMN complemento;
DESCRIBE ENDERECO;

-- (2.3) Alterar o tipo da coluna "numero_paginas" na tabela OBRAIMPRESSA para suportar valores maiores
ALTER TABLE OBRAIMPRESSA MODIFY numero_paginas INT;
DESCRIBE OBRAIMPRESSA;


-- (3) Criar um novo índice para otimizar buscas:

-- (3.1) Criar um índice para melhorar a busca por autores
CREATE INDEX idx_autor_nome ON AUTOR(nome);
SHOW INDEX FROM AUTOR;

-- (3.2) Criar um índice para acelerar a busca por status dos usuários
CREATE INDEX idx_usuario_status ON USUARIO(usuario_status);
SHOW INDEX FROM USUARIO;


-- (4) Atualizar um registro

-- (4.1) Mudar o status de um usuário advertido para bloqueado
UPDATE USUARIO
SET usuario_status = 'bloqueado'
WHERE codigo_usuario = 7;
SELECT codigo_usuario, nome, usuario_status FROM USUARIO WHERE codigo_usuario = 7;

-- (4.2) Atualizar o endereço de um usuário específico
UPDATE USUARIO
SET codigo_endereco = 3
WHERE codigo_usuario = 2;
SELECT codigo_usuario, nome, codigo_endereco FROM USUARIO WHERE codigo_usuario = 2;

-- (4.3) Alterar a data de devolução efetiva de um empréstimo que ainda não foi devolvido
UPDATE EMPRESTIMO
SET data_devolucao_efetiva = '2024-03-05'
WHERE codigo_emprestimo = 5;
SELECT codigo_emprestimo, codigo_usuario, data_emprestimo, data_entrega, data_devolucao_efetiva FROM EMPRESTIMO WHERE codigo_emprestimo = 5;