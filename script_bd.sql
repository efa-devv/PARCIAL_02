DROP DATABASE IF EXISTS firma_abogados;
CREATE DATABASE firma_abogados;
USE firma_abogados;

DROP TABLE IF EXISTS expedientes;
DROP TABLE IF EXISTS usuarios;

create table usuarios (
    id_usuario int auto_increment primary key,
    usuario varchar(45) not null,
    contrasena varchar(45) not null,
    nombre varchar(45)
);

CREATE TABLE aseguradoras (
    id_aseguradora INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20)
);

CREATE TABLE tipos_caso (
    id_tipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL
);

CREATE TABLE abogados (
    id_abogado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL,
    apellido VARCHAR(45) NOT NULL
);

ALTER TABLE abogados ADD correo VARCHAR(100);

CREATE TABLE juzgados (
    id_juzgado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100)
);

CREATE TABLE expedientes (
    id_expediente INT AUTO_INCREMENT PRIMARY KEY,
    conductor VARCHAR(100) NOT NULL,
    numero_caso VARCHAR(45) NOT NULL,
    id_aseguradora INT NOT NULL,
    id_tipo INT NOT NULL,
    id_abogado INT NOT NULL,
    id_juzgado INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    formato VARCHAR(45),
    estado VARCHAR(20) DEFAULT 'Pendiente'
);

INSERT INTO usuarios (usuario, contrasena, nombre) VALUES ('jperez', '1234', 'Lic. Juan Perez');
INSERT INTO usuarios (usuario, contrasena, nombre) VALUES ('admin', 'admin', 'Administrador');

INSERT INTO aseguradoras (nombre, telefono) VALUES ('ASSA', '300-2772');
INSERT INTO aseguradoras (nombre, telefono) VALUES ('ANCON', '210-8700');
INSERT INTO aseguradoras (nombre, telefono) VALUES ('CONANCE', '208-9500');
INSERT INTO aseguradoras (nombre, telefono) VALUES ('INTEROCEANICA', '205-0700');
INSERT INTO aseguradoras (nombre) VALUES ('PARTICULAR');

INSERT INTO tipos_caso (id_tipo, nombre) VALUES (1, 'TRANSITO');
INSERT INTO tipos_caso (id_tipo, nombre) VALUES (2, 'PENAL');

INSERT INTO abogados (nombre, apellido, correo) VALUES
('Diane', 'Campbell', 'dcampbell@delgado.com'),
('Harold', 'Gray', 'hgray@delgado.com'),
('William', 'Harris', 'wharris@delgado.com'),
('Keith', 'Lee', 'klee@delgado.com');
INSERT INTO abogados (nombre, apellido) VALUES ('Samuel', 'Jackson');

INSERT INTO juzgados (nombre) VALUES
('JUZGADO 1RO (PEDREGAL)'),
('JUZGADO 2DO (PEDREGAL)'),
('JUZGADO 3RO (PEDREGAL)'),
('JUZGADO 4TO (PEDREGAL)'),
('JUZGADO 5TO (PEDREGAL)'),
('ALCALDIA DE PANAMA'),
('CHITRE');

INSERT INTO expedientes (conductor, numero_caso, id_aseguradora, id_tipo, id_abogado, id_juzgado, fecha_inicio, fecha_fin, formato, estado) VALUES
('ANTHONY TREJO', '5435401', 1, 1, 1, 5, '2019-01-07', '2019-03-10', '5435401', 'En curso'),
('ANGEL DELGADO', '5435402', 2, 1, 2, 4, '2019-01-07', NULL, '5435402', 'Pendiente'),
('RICARDO DE ALBA', '5435403', 1, 2, 3, 5, '2019-01-07', '2019-04-01', '5435403', 'En curso'),
('MARTIN AMADO MARTINEZ', '5435404', 1, 1, 4, 1, '2017-03-09', '2017-06-20', '5435404', 'Cerrado'),
('ERICK VEGA', '5435405', 2, 1, 2, 3, '2018-02-13', '2018-05-30', '5435405', 'Cerrado'),
('MELISSA DIAZ', '5435406', 3, 2, 1, 6, '2018-11-02', NULL, '5435406', 'Pendiente'),
('GUILLERMO UNGO', '5435407', 2, 1, 3, 7, '2019-07-12', NULL, '5435407', 'Pendiente'),
('GILDA DE GOLDNER', '5435408', 1, 1, 1, 2, '2019-01-07', '2019-02-15', '5435408', 'Cerrado');

CREATE VIEW vista_expedientes AS
SELECT e.id_expediente, e.conductor, e.numero_caso,
       a.nombre AS aseguradora,
       t.nombre AS tipo_caso,
       CONCAT(ab.nombre, ' ', ab.apellido) AS abogado,
       j.nombre AS juzgado,
       e.fecha_inicio, e.fecha_fin, e.estado
FROM expedientes e, aseguradoras a, tipos_caso t, abogados ab, juzgados j
WHERE e.id_aseguradora = a.id_aseguradora
AND e.id_tipo = t.id_tipo
AND e.id_abogado = ab.id_abogado
AND e.id_juzgado = j.id_juzgado;

CREATE VIEW vista_total_aseguradora AS
SELECT a.nombre AS aseguradora, COUNT(*) AS total_expedientes
FROM aseguradoras a, expedientes e
WHERE a.id_aseguradora = e.id_aseguradora
GROUP BY a.nombre;

create view vista_total_estado as
select estado, count(*) as total
from expedientes
group by estado;
