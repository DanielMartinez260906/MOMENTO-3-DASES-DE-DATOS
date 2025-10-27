CREATE DATABASE momento3db;
USE momento3db;

CREATE TABLE ASIGNATURAS (
    ID INT PRIMARY KEY IDENTITY(1,1),
    NOMBRE NVARCHAR(100) NOT NULL,
    CREDITOS INT NOT NULL CHECK (CREDITOS BETWEEN 1 AND 10),
    NIVEL NVARCHAR(20) DEFAULT 'Básico'
);

CREATE TABLE NOTAS (
    ID INT PRIMARY KEY IDENTITY(1,1),
    VALOR INT NOT NULL CHECK (VALOR BETWEEN 0 AND 5),
    PERIODO NVARCHAR(10) NOT NULL DEFAULT '2025-1'
);

CREATE TABLE PROFESORES (
    ID INT PRIMARY KEY IDENTITY(1,1),
    NOMBRE NVARCHAR(100) NOT NULL,
    CEDULA NVARCHAR(20) UNIQUE NOT NULL,
    TITULO NVARCHAR(100) DEFAULT 'Licenciado',
    ASIGNATURA_ID INT,
    FOREIGN KEY (ASIGNATURA_ID) REFERENCES ASIGNATURAS(ID)
);

CREATE TABLE ESTUDIANTES (
    ID INT PRIMARY KEY IDENTITY(1,1),
    NOMBRE NVARCHAR(100) NOT NULL,
    CORREO NVARCHAR(100) UNIQUE NOT NULL,
    TELEFONO NVARCHAR(15) DEFAULT '0000000000',
    EDAD INT CHECK (EDAD >= 15),
    DIRECCION NVARCHAR(200) NULL,
    NOTA_ID INT,
    ASIGNATURA_ID INT,
    FOREIGN KEY (NOTA_ID) REFERENCES NOTAS(ID),
    FOREIGN KEY (ASIGNATURA_ID) REFERENCES ASIGNATURAS(ID)
);

INSERT INTO ASIGNATURAS (NOMBRE, CREDITOS, NIVEL) VALUES
('Matemáticas', 4, 'Básico'),
('Programación', 5, 'Avanzado'),
('Bases de Datos', 4, 'Intermedio'),
('Inglés', 3, 'Básico'),
('Física', 4, 'Avanzado');

INSERT INTO NOTAS (VALOR, PERIODO) VALUES
(5, '2025-1'),
(4, '2025-1'),
(3, '2025-1'),
(2, '2025-1'),
(1, '2025-1'),
(5, '2025-2'),
(4, '2025-2'),
(3, '2025-2'),
(2, '2025-2'),
(1, '2025-2');

INSERT INTO PROFESORES (NOMBRE, CEDULA, TITULO, ASIGNATURA_ID) VALUES
('Juan Pérez', '12345', 'Ingeniero', 1),
('Ana Gómez', '67890', 'Doctora', 2),
('Carlos Ruiz', '11223', 'Magíster', 3),
('Laura Torres', '33445', 'Licenciada', 4);

INSERT INTO ESTUDIANTES (NOMBRE, CORREO, TELEFONO, EDAD, DIRECCION, NOTA_ID, ASIGNATURA_ID) VALUES
('Pedro López', 'pedro@mail.com', '300111222', 18, 'Calle 1 #1-11', 1, 1),
('María Díaz', 'maria@mail.com', '301222333', 19, 'Calle 2 #2-22', 2, 2),
('Andrés Ríos', 'andres@mail.com', '302333444', 20, 'Calle 3 #3-33', 3, 3),
('Sofía Castro', 'sofia@mail.com', '303444555', 21, 'Calle 4 #4-44', 4, 4),
('Camilo Mejía', 'camilo@mail.com', '304555666', 22, 'Calle 5 #5-55', 5, 1),
('Daniela Ortiz', 'daniela@mail.com', '305666777', 19, 'Carrera 6 #66-06', 6, 2),
('Felipe Mora', 'felipe@mail.com', '306777888', 20, 'Carrera 7 #77-07', 7, 3),
('Luisa Herrera', 'luisa@mail.com', '307888999', 18, 'Carrera 8 #88-08', 8, 4),
('Sebastián León', 'sebastian@mail.com', '308999000', 23, 'Carrera 9 #99-09', 9, 1),
('Juliana Rojas', 'juliana@mail.com', '309000111', 17, 'Carrera 10 #100-10', 10, 2);

ALTER TABLE ESTUDIANTES ADD GENERO NVARCHAR(10) DEFAULT 'No especificado';


UPDATE ESTUDIANTES SET GENERO = 'Masculino' WHERE ID IN (1,3,5,7,9);


UPDATE ASIGNATURAS SET CREDITOS = 5 WHERE NOMBRE = 'Bases de Datos';


UPDATE PROFESORES SET TITULO = 'Doctorado' WHERE NOMBRE = 'Ana Gómez';

SELECT 
    E.NOMBRE AS Estudiante,
    A.NOMBRE AS Asignatura,
    N.VALOR AS Nota,
    P.NOMBRE AS Profesor,
    (N.VALOR * A.CREDITOS) AS Ponderado
FROM ESTUDIANTES E
INNER JOIN ASIGNATURAS A ON E.ASIGNATURA_ID = A.ID
INNER JOIN NOTAS N ON E.NOTA_ID = N.ID
INNER JOIN PROFESORES P ON A.ID = P.ASIGNATURA_ID;

CREATE PROCEDURE MostrarEstudiantesSobresalientes
AS
BEGIN
    SELECT E.NOMBRE, N.VALOR, A.NOMBRE AS ASIGNATURA
    FROM ESTUDIANTES E
    INNER JOIN NOTAS N ON E.NOTA_ID = N.ID
    INNER JOIN ASIGNATURAS A ON E.ASIGNATURA_ID = A.ID
    WHERE N.VALOR >= 4;
END;
GO


CREATE PROCEDURE InsertarEstudiante
    @Nombre NVARCHAR(100),
    @Correo NVARCHAR(100),
    @Telefono NVARCHAR(15),
    @Edad INT,
    @Direccion NVARCHAR(200),
    @Nota_ID INT,
    @Asignatura_ID INT
AS
BEGIN
    INSERT INTO ESTUDIANTES (NOMBRE, CORREO, TELEFONO, EDAD, DIRECCION, NOTA_ID, ASIGNATURA_ID)
    VALUES (@Nombre, @Correo, @Telefono, @Edad, @Direccion, @Nota_ID, @Asignatura_ID);
END;
GO

CREATE PROCEDURE ActualizarNotaEstudiante
    @EstudianteID INT,
    @NuevaNotaID INT
AS
BEGIN
    UPDATE ESTUDIANTES SET NOTA_ID = @NuevaNotaID WHERE ID = @EstudianteID;
END;
GO

CREATE PROCEDURE EliminarEstudiantePorCorreo
    @Correo NVARCHAR(100)
AS
BEGIN
    DELETE FROM ESTUDIANTES WHERE CORREO = @Correo;
END;
GO