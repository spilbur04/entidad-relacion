DROP SCHEMA public;

CREATE SCHEMA IF NOT EXISTS biblioteca;

CREATE TABLE IF NOT EXISTS biblioteca.autores(
 id_autor INT UNIQUE NOT NULL primary key,
 Nombre_autor VARCHAR (50) NOT NULL,
 Fecha_nacimiento DATE NOT NULL,
 Pais_origen VARCHAR (50) NOT NULL
 );

 CREATE TABLE IF NOT EXISTS biblioteca.categorias(
 id_categoria INT UNIQUE NOT NULL primary key,
 nombre_categoria VARCHAR (50) NOT NULL
 );

CREATE TABLE IF NOT EXISTS biblioteca.libros(
Id_libro INT UNIQUE NOT NULL primary key,
Titulo VbibliotecaARCHAR(50) NOT NULL,
ISBN VARCHAR (50) NOT NULL,
Fecha_publicacion DATE NOT NULL,
Pais VARCHAR(20) NOT NULL,
N_paginas VARCHAR(50) NOT NULL,
id_autor INT NOT NULL,
id_categoria INT NOT NULL,

CONSTRAINT fk_autor FOREIGN KEY (id_autor) REFERENCES biblioteca.autores (id_autor),
CONSTRAINT fk_categoria FOREIGN KEY (id_categoria) REFERENCES biblioteca.categorias (id_categoria)

);
 
