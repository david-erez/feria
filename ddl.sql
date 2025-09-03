create database FERIA;
USE FERIA;
DELIMITER $$
CREATE PROCEDURE ddl()
BEGIN
CREATE TABLE ciudad(
id INT PRIMARY KEY NOT NULL,
nombre VARCHAR(20)
);
CREATE TABLE feria (
id INT PRIMARY KEY NOT NULL,
id_ciudad INT,
fecha_inicio DATE,
fecha_fin DATE
);
CREATE TABLE empresa (
id INT PRIMARY KEY NOT NULL,
nombre VARCHAR (20)
);
CREATE TABLE tematica (
id INT PRIMARY KEY NOT NULL,
nombre VARCHAR (60)
);
CREATE TABLE  pabellon (
id INT PRIMARY KEY NOT NULL,
id_tematica INT,
nombre VARCHAR (50),
FOREIGN KEY (id_tematica) REFERENCES tematica(id)
);
CREATE TABLE stand (
id INT PRIMARY KEY NOT NULL,
id_pabellon INT,
id_empresa INT,
nombre VARCHAR (50),
FOREIGN KEY (id_pabellon) REFERENCES pabellon(id),
FOREIGN KEY (id_empresa) REFERENCES empresa(id)
);
CREATE TABLE responsable (
id INT PRIMARY KEY NOT NULL, 
nombre VARCHAR(50)
);
CREATE TABLE producto (
id INT PRIMARY KEY NOT NULL,
nombre VARCHAR (100)
);
CREATE TABLE responsable_producto (
id_responsable INT,
id_producto INT,
PRIMARY KEY (id_responsable, id_producto),
FOREIGN KEY (id_responsable) REFERENCES responsable(id),
FOREIGN KEY (id_producto) REFERENCES producto(id)
);
CREATE TABLE  visitante (
id INT PRIMARY KEY NOT NULL,
tipo_registro VARCHAR (200),
nombre VARCHAR(50),
email VARCHAR (150),
telefono INT
);
CREATE TABLE entrada (
id INT PRIMARY KEY NOT NULL,
id_visitante INT UNIQUE,
nombre VARCHAR (100),
FOREIGN KEY (id_visitante) REFERENCES visitante(id)
);
CREATE TABLE ponente (
id INT PRIMARY KEY NOT NULL,
nombre VARCHAR (50)
);
CREATE TABLE charla (
id INT PRIMARY KEY NOT NULL, 
id_empresa INT UNIQUE,
id_producto INT,
nombre VARCHAR (100),
FOREIGN KEY (id_empresa) REFERENCES empresa(id),
FOREIGN KEY (id_producto) REFERENCES producto(id)
);
CREATE TABLE demostracion (
id INT PRIMARY KEY NOT NULL,
id_producto INT,
nombre VARCHAR (100),
FOREIGN KEY (id_producto) REFERENCES producto(id)
);
CREATE TABLE charla_visitante (
id_charla INT,
id_visitante INT,
PRIMARY KEY (id_charla, id_visitante),
FOREIGN KEY (id_charla) REFERENCES charla(id),
FOREIGN KEY (id_visitante) REFERENCES visitante(id)
);
CREATE TABLE demostracion_visitante (
id_demostracion INT,
id_visitante INT,
PRIMARY KEY (id_demostracion, id_visitante),
FOREIGN KEY (id_demostracion) REFERENCES demostracion(id),
FOREIGN KEY (id_visitante) REFERENCES visitante(id)
);
alter table producto add column id_stand int;
alter table producto
add constraint fk_producto_stand
foreign key (id_stand) references stand(id);
END $$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE borrar_base_datos()
BEGIN
DROP DATABASE FERIA;
END$$
DELIMITER ; 