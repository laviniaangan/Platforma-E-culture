CREATE DATABASE ecultura_db;
USE ecultura_db;

CREATE TABLE utilizatori (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nume VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    parola VARCHAR(100),
    tip_utilizator ENUM('client', 'admin') DEFAULT 'client'
);

CREATE TABLE evenimente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titlu VARCHAR(200),
    descriere TEXT,
    data_eveniment DATETIME,
    locatie VARCHAR(200),
    pret DECIMAL(10, 2),
    locuri_disponibile INT
);

-- Inserăm un admin de test
INSERT INTO utilizatori (nume, email, parola, tip_utilizator) 
VALUES ('Administrator', 'admin@ecultura.ro', 'admin123', 'admin');