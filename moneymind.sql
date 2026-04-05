-- Base de datos Money Mind
-- Proyecto Intermodular 1º DAW
-- Alumno: José González Martínez


CREATE DATABASE moneymind;

CREATE TABLE Rol (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(50),
    nombre_real VARCHAR(100)
);

CREATE TABLE Usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    contrasena VARCHAR(100),
    fecha_registro DATE,
    id_rol INT,
    FOREIGN KEY (id_rol) REFERENCES Rol(id_rol)
);

CREATE TABLE Categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100),
    tipo VARCHAR(20)
);

CREATE TABLE Movimiento (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(20),
    accion VARCHAR(50),
    cantidad DECIMAL(10,2),
    fecha DATE,
    descripcion TEXT,
    id_usuario INT,
    id_categoria INT,
    id_rol INT,
    
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria),
    FOREIGN KEY (id_rol) REFERENCES Rol(id_rol)
);