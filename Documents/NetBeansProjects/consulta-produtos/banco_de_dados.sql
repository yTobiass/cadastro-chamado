-- ============================================
-- Script SQL — Loja Virtual de Eletrônicos
-- Execute no MySQL antes de rodar o projeto
-- ============================================

CREATE DATABASE IF NOT EXISTS loja_virtual
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE loja_virtual;

CREATE TABLE IF NOT EXISTS produto (
    id        BIGINT         NOT NULL AUTO_INCREMENT,
    nome      VARCHAR(150)   NOT NULL,
    descricao TEXT,
    preco     DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO produto (nome, descricao, preco) VALUES
('Smartphone Galaxy A55',     'Tela AMOLED 6.6", 8 GB RAM, 256 GB, câmera 50 MP',  1899.90),
('Notebook Dell Inspiron 15', 'Intel Core i5, 16 GB RAM, SSD 512 GB, Windows 11',  3499.00),
('Smart TV LG 55" 4K',        'Resolução 4K UHD, WebOS, HDR10, Bluetooth 5.0',     2750.00),
('Fone Sony WH-1000XM5',      'Cancelamento de ruído ativo, autonomia de 30 horas',1199.99),
('Tablet Samsung Tab A9+',    'Tela 11", 4 GB RAM, 64 GB, Wi-Fi + 4G LTE',         1350.00);
