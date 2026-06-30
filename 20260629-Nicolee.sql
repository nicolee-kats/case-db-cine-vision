CREATE DATABASE IF NOT EXISTS sistema_base;
USE sistema_base;

-- ------------------------------------------------------------
-- Tabela: Pessoa
-- Representa qualquer entidade humana no sistema
-- (usuário, cliente, colaborador, participante, etc.)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS pessoa (
    id_pessoa              INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    email           VARCHAR(150) UNIQUE,
    data_nascimento DATE,
    telefone        VARCHAR(20),
    status_pessoa          VARCHAR(20) DEFAULT 'ativo'
);

-- ------------------------------------------------------------
-- Tabela: Item
-- Representa qualquer recurso, produto ou elemento do sistema
-- (produto, livro, equipamento, serviço, vaga, etc.)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS item (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    descricao TEXT,
    valor DECIMAL(10,2),
    quantidade_disponivel INT DEFAULT 0,
    classificacao_indicativa VARCHAR(20)
);

-- ------------------------------------------------------------
-- Tabela: Registro
-- Representa uma relação entre Pessoa e Item
-- (compra, empréstimo, inscrição, reserva, etc.)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS registro (
    id_registro           INT AUTO_INCREMENT PRIMARY KEY,
    id_pessoa    INT NOT NULL,
    id_item     INT NOT NULL,
    data_registro DATE DEFAULT NULL,
    observacao   TEXT,
    status_registro VARCHAR(20) DEFAULT 'reservado',
    FOREIGN KEY (id_pessoa) REFERENCES pessoa(id_pessoa),
    FOREIGN KEY (id_item)   REFERENCES item(id_item)
);

-- ------------------------------------------------------------
-- Dados
-- Quais outros dados poderiam fazer parte do seu banco?
-- ------------------------------------------------------------

INSERT INTO pessoa (nome, email, data_nascimento, telefone, status_pessoa) VALUES

('Pedro Henrique Martins', 'pedro.martins@email.com', '1999-12-30', '51987654321', 'ativo'),

('Camila Rodrigues Alves', 'camila.alves@email.com', '2010-04-25', '71976549876', 'ativo'),

('Rafael Mendes Carvalho', 'rafael.carvalho@email.com', '2003-06-12', '85988776655', 'inativo'),

('Isabela Fernandes Rocha', 'isabela.rocha@email.com', '2007-08-20', '11993456789', 'ativo'),

('Matheus Ribeiro Gomes', 'matheus.gomes@email.com', '2001-02-14', '21999887744', 'ativo');

INSERT INTO item (nome, categoria, descricao, valor, classificacao_indicativa ) VALUES
('Harry Potter', 'Fantasia', 'Filme de magia', 25.00, '10 anos'),

('Interestelar', 'Ficção Científica', 'Filme sobre uma viagem espacial', 32.00, '10 anos'),

('Jogos Vorazes', 'Ação', 'Filme sobre uma competição em um futuro distópico.', 27.00, '14 anos'),

('Alice no País das Maravilhas', 'Fantasia', 'Filme sobre uma garota em um mundo mágico e diferente.', 22.00, 'Livre');

INSERT INTO registro (id_pessoa,id_item, data_registro, observacao, status_registro) VALUES
(8, 1, '2026-06-29', 'Sessão das 19h - Sala 3', 'pago'),

(9, 3, '2026-06-30', 'Sessão das 16h - Sala 2', 'reservado'),

(11, 2, '2026-06-29', 'Sessão das 21h - Sala 5', 'pago'),

(12, 5, '2026-07-01', 'Sessão das 18h - Sala 1', 'cancelado');

-- ------------------------------------------------------------
-- Agora:
-- 1. Defina o contexto do seu sistema (Fase 1)
-- 2. Gere dados coerentes com esse contexto com IA (Fase 2)
--    e adicione os dados usando INSERT
-- 3. Formule suas perguntas e escreva os comandos abaixo (Fase 3)
-- ------------------------------------------------------------

-- Pergunta 1 (UPDATE):
-- [escreva aqui uma pergunta que pode ser respondida usando UPDATE]
-- [agora escreva o código que ajuda a responder essa pergunta logo abaixo]

--- Um cliente atualizou seu telefone em seu cadastro, como alterar essa informação?
UPDATE pessoa
SET telefone = '11988887777'
WHERE id_pessoa = 8;

-- Pergunta 2 (DELETE):
-- [escreva aqui uma pergunta que pode ser respondida usando DELETE]
-- [agora escreva o código que ajuda a responder essa pergunta logo abaixo]

--- Um cliente cancelou uma reserva. Como remover esse registro?
DELETE FROM registro
WHERE id_registro = 9;

-- Pergunta 3 (ALTER TABLE):
-- [escreva aqui uma pergunta que pode ser respondida usando ALTER TABLE]
-- [agora escreva o código que ajuda a responder essa pergunta logo abaixo]

--- O cinema decidiu adicionar uma informação sobre a classificação indicativa dos filmes.
ALTER TABLE item
ADD classificao_indicativa VARCHAR(20);