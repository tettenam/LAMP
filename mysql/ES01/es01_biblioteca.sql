/**
 * \mainpage es01_biblioteca.sql
 * @brief Creazione, popolamento e verifica del database biblioteca (ES01b).
 * @author [Nome Cognome] - Classe [Classe]
 * @version 1.0 30/11/2026 Versione iniziale
 */

CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

CREATE TABLE IF NOT EXISTS autori (
    id_autore INT AUTO_INCREMENT PRIMARY KEY,
    nome_autore VARCHAR(50) NOT NULL,
    nazionalita VARCHAR(50),
    data_nascita DATE,
    data_morte DATE
);

INSERT INTO autori (nome_autore, nazionalita, data_nascita, data_morte) VALUES
('Jane Austen', 'Inglese', '1775-12-16', '1817-07-18'),
('George Orwell', 'Inglese', '1903-06-25', '1950-01-21'),
('Harper Lee', 'Americana', '1926-04-28', '2016-02-19');

CREATE TABLE IF NOT EXISTS categorie (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL
);

INSERT INTO categorie (nome_categoria) VALUES
('Romanzo'),
('Saggio'),
('Fantascienza'),
('Mistero');

CREATE TABLE IF NOT EXISTS libri (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titolo VARCHAR(100) NOT NULL,
    id_autore INT,
    id_categoria INT,
    anno_pubblicazione INT,
    FOREIGN KEY (id_autore) REFERENCES autori(id_autore),
    FOREIGN KEY (id_categoria) REFERENCES categorie(id_categoria)
);

INSERT INTO libri (titolo, id_autore, id_categoria, anno_pubblicazione) VALUES
('Orgoglio e pregiudizio', 1, 1, 1813),
('1984', 2, 3, 1949),
('Il buio oltre la siepe', 3, 1, 1960),
('Guerra e pace', 1, 1, 1869);

SHOW TABLES;
SELECT * FROM autori;
SELECT * FROM categorie;
SELECT * FROM libri;
