-- PARTE 2: CRIAÇÃO DAS TABELAS (DDL)

-- Atividade 2.1 — Criar o Schema
CREATE DATABASE IF NOT EXISTS mercado_dinamico;
USE mercado_dinamico;

-- Atividade 2.2 — Criar as Tabelas
-- Atividade 2.3 — Constraints
-- Atividade 2.4 — Relacionamentos

-- Tabela: Categoria
CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    descricao TEXT
);

-- Tabela: Produto
CREATE TABLE Produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    descricao TEXT,
    unidade VARCHAR(50) NOT NULL,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria) ON DELETE RESTRICT
);

-- Tabela: Estoque
CREATE TABLE Estoque (
    id_estoque INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    estoque_minimo INT NOT NULL DEFAULT 0,
    ultima_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_quantidade CHECK (quantidade >= 0),
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON DELETE RESTRICT
);

-- Tabela: Historico_Preco
CREATE TABLE Historico_Preco (
    id_historico INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    data_inicio TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motivo VARCHAR(255),
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON DELETE RESTRICT
);

-- Tabela: Venda
CREATE TABLE Venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_venda TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cliente VARCHAR(255),
    total DECIMAL(10, 2) NOT NULL
);

-- Tabela: Item_Venda
CREATE TABLE Item_Venda (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_venda) REFERENCES Venda(id_venda) ON DELETE RESTRICT,
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto) ON DELETE RESTRICT
);
