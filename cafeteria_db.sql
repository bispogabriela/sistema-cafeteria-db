CREATE DATABASE cafeteria_db;
USE cafeteria_db;

CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10,2) NOT NULL
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    cliente VARCHAR(100) NOT NULL,
    data_pedido DATE NOT NULL,
    id_produto INT,
    quantidade INT NOT NULL,
    valor_total DECIMAL(10,2),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

INSERT INTO produtos (nome, categoria, preco) VALUES
('Café Expresso', 'Bebida', 6.50),
('Cappuccino', 'Bebida', 9.00),
('Croissant de Chocolate', 'Alimento', 7.50);

INSERT INTO pedidos (cliente, data_pedido, id_produto, quantidade, valor_total) VALUES
('Maria Oliveira', '2025-11-04', 1, 2, 13.00),
('João Pereira', '2025-11-04', 2, 1, 9.00),
('Ana Costa', '2025-11-04', 3, 3, 22.50);
