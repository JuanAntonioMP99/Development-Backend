CREATE DATABASE  biblioteca; 

USE biblioteca;

CREATE TABLE autor (
	autorId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE libro (
	libroId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    autorId INT,
    FOREIGN KEY (autorId) REFERENCES autor(autorId)
);

CREATE TABLE usuario (
	usuarioId INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    autorId INT,
    direccion VARCHAR(200)
);

CREATE TABLE reseña(
	reseñaId INT AUTO_INCREMENT PRIMARY KEY,
	usuarioId INT,
    libroId INT,
    comentario VARCHAR(250),
    FOREIGN KEY (usuarioId) REFERENCES usuario(usuarioId),
    FOREIGN KEY (libroId) REFERENCES libro(libroId)
);

CREATE TABLE prestamo (
	prestamoId INT AUTO_INCREMENT PRIMARY KEY,
	usuarioId INT,
    libroId INT,
    fecha_inicio DATE,
    fecha_final DATE,
    FOREIGN KEY (usuarioId) REFERENCES usuario(usuarioId),
    FOREIGN KEY (libroId) REFERENCES libro(libroId)
);

ALTER TABLE usuario
CHANGE COLUMN autorId edad INT;