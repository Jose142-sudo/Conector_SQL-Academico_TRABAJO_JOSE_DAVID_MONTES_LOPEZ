CREATE DATABASE Sistema_Academico;
USE Sistema_Academico;

-- Tabla de estudiantes
CREATE TABLE Estudiantes (
    id_estudiante INT PRIMARY KEY 
AUTO_iNCREMENT,
	nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    documento VARCHAR(20) UNIQUE NOT NULL,
    fecha_nacimiento DATE 
);

-- Tabla de profesores
CREATE TABLE Profesores (
    id_profesor INT PRIMARY KEY
AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100)
);

-- Tabla de cursos
CREATE TABLE Curso (
    id_curso INT PRIMARY KEY AUTO_INCREMENT,
    nombre_curso VARCHAR(100) NOT NULL,
    creditos INT NOT NULL,
    id_profesor INT,
    FOREIGN KEY (id_profesor) REFERENCES
Profesores(id_profesor)
);

-- Tabla de matriculas
CREATE TABLE Matriculas (
    id_matricula INT PRIMARY KEY
AUTO_INCREMENT,
	id_estudiante INT,
    id_curso INT,
    fecha DATE,
    FOREIGN KEY (id_estudiantes) REFERENCES
Estudiantes(id_estudiantes),
    FOREIGN KEY (id_curso) REFERENCES
Cursos(id_curso)
);

-- Tabla de notas
CREATE TABLE Notas (
    id_nota INT PRIMARY KEY AUTO_INCREMENT,
    id_matricula INT,
    nota DECIMAL (3,1),
    FOREIGN KEY (id_matricula) REFERENCES
Matriculas(id_matricula)
);

INSERT INTO Estudiantes (nombre, apellido,
documento, fecha_nacimiento)
VALUES
('Juan', 'Pérez', '1001', '2000-05-10'),
('Maria', 'Gómez', '1002', '1999-11-22'),
('José', 'Montes', '1003', '2001-03-15');

INSERT INTO Profesores (nombre, apellido,
especialidad)
VALUES
('Carlos', 'Ramirez', 'Matemáticas'),
('Laura', 'Martinez', 'Historia'),
('David', 'Suárez', 'Progamación');

INSERT INTO Curso (nombre_curso, creditos, 
id_profesor)
VALUES
(1, 1, '2025-01-10'), -- Juan en Álgebra
(2, 2, '2025-01-12'), -- Maria en Historia Universal
(3,3, '2025-01-15'), -- José en Bases de Datos
(1, 3, '2025-01-20'); -- Juan también en Bases de Datos

INSERT INTO Notas (id_matricula, nota)
VALUES
(1, 4.5), -- Juan en Álgebra
(2, 3.8), -- María en Historia
(3, 4.9), -- José en DB
(4, 4.2); -- Juan en DB

SELECT * FROM Estudiantes;

SELECT c.nombre_curso, c.créditos, p.nombre AS
nombre_profesor, p.apellido AS
apellido_profesor
FROM Curso c
JOIN Profesores p ON c.id_profesor =
p.id_profesor;

SELECT e.nombre, e.apellido, c.nombre_curso,
m.fecha
FROM Marticulas m
JOIN Estudiantes e ON m.id_estudiante =
e.id_estudiante
JOIN Curso c On m.id_curso = c.id_curso;

SELECT e.nombre, e.apellido, c.nombre_curso,
n.nota
FROM Notas n 
JOIN Matriculas m ON n.id_matricula =
m.id_matricula
JOIN Estudiantes e ON m.id_estudainte =
e. id_estudiante 
JOIN Curso C ON m.id_curso = c.id_curso;

SELECT e.nombre, e.apellido, AVG(n.nota) AS
Promedio
FROM Notas n
JOIN Matriculas m ON n.id_matricula =
m.id_matricula
JOIN Estudiantes e ON m.id_estudiante =
e.id_estudiante
GROUP BY e.nombre, e.apellido;