-- 1. Crear base de datos
CREATE DATABASE EmpresaSQL;
GO

-- 2. Seleccionar base de datos
USE EmpresaSQL;
GO

-- 3. Crear tabla TDepartamento
CREATE TABLE TDepartamento (
    nDepartamentoID INT IDENTITY(1,1) PRIMARY KEY,
    cNombreDepartamento VARCHAR(100) NOT NULL UNIQUE
);
GO

-- 4. Crear tabla TCargo
CREATE TABLE TCargo (
    nCargoID INT IDENTITY(1,1) PRIMARY KEY,
    cNombreCargo VARCHAR(100) NOT NULL UNIQUE
);
GO

-- 5. Crear tabla TEmpleado
CREATE TABLE TEmpleado (
    nEmpleadoID INT IDENTITY(1,1) PRIMARY KEY,
    cNIF VARCHAR(20) UNIQUE,
    cNombre VARCHAR(50),
    cApellido VARCHAR(50),
    nDepartamentoID INT,
    nCargoID INT,
    dFechaContratacion DATE,
    nSalario DECIMAL(10,2)
);
GO

-- 6. CHECK salario mayor a 300
ALTER TABLE TEmpleado
ADD CONSTRAINT CK_TEmpleado_Salario
CHECK (nSalario > 300);
GO

-- 7. DEFAULT fecha contratación
ALTER TABLE TEmpleado
ADD CONSTRAINT DF_TEmpleado_FechaContratacion
DEFAULT GETDATE() FOR dFechaContratacion;
GO

-- 8. Llave foránea Departamento
ALTER TABLE TEmpleado
ADD CONSTRAINT FK_TEmpleado_Departamento
FOREIGN KEY (nDepartamentoID)
REFERENCES TDepartamento(nDepartamentoID);
GO

-- 9. Llave foránea Cargo
ALTER TABLE TEmpleado
ADD CONSTRAINT FK_TEmpleado_Cargo
FOREIGN KEY (nCargoID)
REFERENCES TCargo(nCargoID);
GO

-- 10,11,12,13,14 Crear TProyecto
CREATE TABLE TProyecto (
    nProyectoID INT IDENTITY(1,1) PRIMARY KEY,
    cNombreProyecto VARCHAR(100) NOT NULL,
    dFechaInicio DATE NOT NULL,
    dFechaFinalizacion DATE
);
GO

-- 15. Tabla intermedia muchos a muchos
CREATE TABLE TEmpleadoProyecto (
    nEmpleadoID INT,
    nProyectoID INT,
    PRIMARY KEY (nEmpleadoID, nProyectoID),

    CONSTRAINT FK_EmpleadoProyecto_Empleado
    FOREIGN KEY (nEmpleadoID)
    REFERENCES TEmpleado(nEmpleadoID),

    CONSTRAINT FK_EmpleadoProyecto_Proyecto
    FOREIGN KEY (nProyectoID)
    REFERENCES TProyecto(nProyectoID)
);
GO

-- 16. Agregar columna cEmail
ALTER TABLE TEmpleado
ADD cEmail VARCHAR(100);

-- 17. Agregar columna cTelefono
ALTER TABLE TEmpleado
ADD cTelefono VARCHAR(15);

-- 18. Modificar longitud de cNombre a 100 caracteres
ALTER TABLE TEmpleado
ALTER COLUMN cNombre VARCHAR(100);

-- 19. Modificar longitud de cApellido a 100 caracteres
ALTER TABLE TEmpleado
ALTER COLUMN cApellido VARCHAR(100);

-- 20. Agregar columna cDireccion
ALTER TABLE TEmpleado
ADD cDireccion VARCHAR(200);

-- 21. Agregar columna nEdad
ALTER TABLE TEmpleado
ADD nEdad INT;

-- 22. CHECK para edades entre 18 y 65 años
ALTER TABLE TEmpleado
ADD CONSTRAINT CK_TEmpleado_Edad
CHECK (nEdad BETWEEN 18 AND 65);

-- 23. UNIQUE al correo electrónico
ALTER TABLE TEmpleado
ADD CONSTRAINT UQ_TEmpleado_Email
UNIQUE (cEmail);

-- 24. Columna bActivo con valor por defecto 1
ALTER TABLE TEmpleado
ADD bActivo BIT
CONSTRAINT DF_TEmpleado_Activo DEFAULT 1;

-- 25. Eliminar columna cDireccion
ALTER TABLE TEmpleado
DROP COLUMN cDireccion;

-- 26. Cambiar tipo de dato de teléfono a VARCHAR(20)
ALTER TABLE TEmpleado
ALTER COLUMN cTelefono VARCHAR(20);

-- 27. Agregar columna cGenero
ALTER TABLE TEmpleado
ADD cGenero CHAR(1);

-- 28. CHECK para género M o F
ALTER TABLE TEmpleado
ADD CONSTRAINT CK_TEmpleado_Genero
CHECK (cGenero IN ('M','F'));

-- 29. Agregar columna dFechaNacimiento
ALTER TABLE TEmpleado
ADD dFechaNacimiento DATE;

-- 30. Crear tabla TSucursal
CREATE TABLE TSucursal (
    nSucursalID INT IDENTITY(1,1) PRIMARY KEY,
    cNombreSucursal VARCHAR(100) NOT NULL,
    cDireccion VARCHAR(200) NOT NULL,
    cTelefono VARCHAR(20),
    cCiudad VARCHAR(100),
    bActiva BIT DEFAULT 1
);

INSERT INTO TDepartamento (cNombreDepartamento)
VALUES
('Recursos Humanos'),
('Finanzas'),
('Tecnologia'),
('Ventas'),
('Marketing');

INSERT INTO TCargo (cNombreCargo)
VALUES
('Gerente'),
('Analista'),
('Programador'),
('Contador'),
('Asistente');

INSERT INTO TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID, nCargoID,
 dFechaContratacion, nSalario, cEmail, cTelefono,
 nEdad, cGenero, dFechaNacimiento, bActivo)
VALUES

('001A','Juan','Garcia',1,1,'2022-01-15',1200,
 'juan@empresa.com','8888-1111',35,'M','1991-05-10',1),

('002B','Maria','Lopez',2,4,'2021-03-10',950,
 'maria@empresa.com','8888-2222',40,'F','1986-08-15',1),

('003C','Carlos','Perez',3,3,'2023-02-20',800,
 'carlos@empresa.com','8888-3333',28,'M','1998-01-20',1),

('004D','Ana','Gomez',4,2,'2022-06-01',750,
 'ana@empresa.com','8888-4444',30,'F','1996-04-18',1),

('005E','Luis','Martinez',5,5,'2021-09-12',600,
 'luis@empresa.com','8888-5555',25,'M','2001-07-22',1),

('006F','Sofia','Rodriguez',1,2,'2020-11-11',900,
 'sofia@empresa.com','8888-6666',38,'F','1988-02-14',1),

('007G','Pedro','Gonzalez',2,4,'2023-05-01',700,
 'pedro@empresa.com','8888-7777',29,'M','1997-12-01',1),

('008H','Lucia','Ramirez',3,3,'2022-08-15',850,
 'lucia@empresa.com','8888-8888',32,'F','1994-09-09',1),

('009I','Miguel','Castro',4,2,'2021-04-05',1000,
 'miguel@empresa.com','8888-9999',41,'M','1985-03-25',1),

('010J','Elena','Morales',5,5,'2023-01-10',650,
 'elena@empresa.com','8888-0000',27,'F','1999-06-12',1);

 INSERT INTO TProyecto
(cNombreProyecto, dFechaInicio, dFechaFinalizacion)
VALUES
('Sistema ERP','2024-01-01','2024-12-31'),
('Portal Web','2024-02-15','2024-10-15'),
('App Movil','2024-03-01','2024-11-30');

INSERT INTO TEmpleadoProyecto
(nEmpleadoID, nProyectoID)
VALUES
(1,1),
(2,1),
(3,1),
(4,2),
(5,2),
(6,2),
(7,3),
(8,3),
(9,3),
(10,1);

INSERT INTO TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID,
 nCargoID, nSalario, nEdad, cGenero,
 dFechaNacimiento, cEmail)
VALUES
('011K','Roberto','Diaz',3,3,850,
 31,'M','1995-08-12','roberto@empresa.com');

 INSERT INTO TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID,
 nCargoID, dFechaContratacion, nSalario,
 cEmail, nEdad, cGenero, dFechaNacimiento)
VALUES
('012L','Patricia','Ruiz',2,2,'2024-01-15',
950,'patricia@empresa.com',
34,'F','1992-05-18');

INSERT INTO TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID,
 nCargoID, dFechaContratacion, nSalario,
 cEmail, nEdad, cGenero, dFechaNacimiento)
VALUES
('013M','Diego','Vega',1,5,'2024-02-01',
700,'diego@empresa.com',
26,'M','2000-02-10');

INSERT INTO TDepartamento (cNombreDepartamento)
VALUES
('Logistica'),
('Compras'),
('Auditoria');

INSERT INTO TEmpleado
(cNIF, cNombre, cApellido, nDepartamentoID,
 nCargoID, nSalario)
VALUES
('014N','Prueba','Error',1,1,-500);

UPDATE TEmpleado
SET nSalario = nSalario * 1.10;

UPDATE TEmpleado
SET nSalario = nSalario * 1.20
WHERE nDepartamentoID = 3;

UPDATE TEmpleado
SET cEmail = 'juan.garcia@empresa.com'
WHERE nEmpleadoID = 1;

UPDATE TEmpleado
SET nCargoID = 2
WHERE nEmpleadoID = 3;

UPDATE TEmpleado
SET nDepartamentoID = 4
WHERE nEmpleadoID IN (2,5);

UPDATE TEmpleado
SET bActivo = 0
WHERE nSalario < 500;

UPDATE TProyecto
SET dFechaFinalizacion = '2025-12-31'
WHERE nProyectoID = 1;

INSERT INTO TEmpleadoProyecto
(nEmpleadoID, nProyectoID)
VALUES
(4,3);

DELETE FROM TEmpleado
WHERE cNIF = '013M';

DELETE FROM TEmpleado
WHERE bActivo = 0;

DELETE FROM TEmpleadoProyecto
WHERE nProyectoID = 3;

DELETE FROM TProyecto
WHERE nProyectoID = 3;

DELETE FROM TEmpleadoProyecto
WHERE nEmpleadoID = 4;

DELETE FROM TDepartamento
WHERE nDepartamentoID = 6
AND NOT EXISTS (
    SELECT 1
    FROM TEmpleado
    WHERE TEmpleado.nDepartamentoID = TDepartamento.nDepartamentoID
);

SELECT *
FROM TEmpleado
ORDER BY cApellido ASC;

SELECT *
FROM TEmpleado
WHERE nSalario > 1000;

SELECT *
FROM TEmpleado
WHERE bActivo = 1;

SELECT *
FROM TEmpleado
WHERE YEAR(dFechaContratacion) = YEAR(GETDATE());

SELECT E.cNombre,
       E.cApellido,
       D.cNombreDepartamento
FROM TEmpleado E
INNER JOIN TDepartamento D
ON E.nDepartamentoID = D.nDepartamentoID;

SELECT E.cNombre,
       E.cApellido,
       C.cNombreCargo
FROM TEmpleado E
INNER JOIN TCargo C
ON E.nCargoID = C.nCargoID;

SELECT E.cNombre,
       E.cApellido,
       P.cNombreProyecto
FROM TEmpleado E
INNER JOIN TEmpleadoProyecto EP
ON E.nEmpleadoID = EP.nEmpleadoID
INNER JOIN TProyecto P
ON EP.nProyectoID = P.nProyectoID;

SELECT D.cNombreDepartamento,
       COUNT(E.nEmpleadoID) AS CantidadEmpleados
FROM TDepartamento D
LEFT JOIN TEmpleado E
ON D.nDepartamentoID = E.nDepartamentoID
GROUP BY D.cNombreDepartamento;

SELECT D.cNombreDepartamento,
       AVG(E.nSalario) AS SalarioPromedio
FROM TDepartamento D
INNER JOIN TEmpleado E
ON D.nDepartamentoID = E.nDepartamentoID
GROUP BY D.cNombreDepartamento;

SELECT D.cNombreDepartamento,
       MAX(E.nSalario) AS SalarioMaximo,
       MIN(E.nSalario) AS SalarioMinimo
FROM TDepartamento D
INNER JOIN TEmpleado E
ON D.nDepartamentoID = E.nDepartamentoID
GROUP BY D.cNombreDepartamento;

SELECT P.cNombreProyecto,
       COUNT(EP.nEmpleadoID) AS TotalEmpleados
FROM TProyecto P
INNER JOIN TEmpleadoProyecto EP
ON P.nProyectoID = EP.nProyectoID
GROUP BY P.cNombreProyecto
HAVING COUNT(EP.nEmpleadoID) > 2;

SELECT *
FROM TEmpleado
WHERE cApellido LIKE 'G%';

SELECT *
FROM TEmpleado
ORDER BY nSalario DESC;

SELECT TOP 3 *
FROM TEmpleado
ORDER BY nSalario DESC;

SELECT *
FROM TEmpleado
WHERE nEdad BETWEEN 25 AND 40;

SELECT COUNT(*) AS TotalActivos
FROM TEmpleado
WHERE bActivo = 1;

SELECT COUNT(*) AS TotalProyectos
FROM TProyecto;

ALTER TABLE TEmpleado
DROP CONSTRAINT CK_TEmpleado_Edad;

ALTER TABLE TEmpleado
DROP CONSTRAINT UQ_TEmpleado_Email;

ALTER TABLE TEmpleado
ADD CONSTRAINT CK_TEmpleado_Edad
CHECK (nEdad BETWEEN 18 AND 65);

ALTER TABLE TEmpleado
ADD CONSTRAINT UQ_TEmpleado_Email
UNIQUE (cEmail);

DROP TABLE TEmpleadoProyecto;

DROP TABLE TProyecto;

DROP TABLE TEmpleado;

DROP TABLE TCargo;

DROP TABLE TDepartamento;

DROP TABLE TSucursal;

USE master;
GO

DROP DATABASE EmpresaSQL;
GO

CREATE TABLE TCliente (
    nClienteID INT IDENTITY(1,1) PRIMARY KEY,
    cNIF VARCHAR(20) UNIQUE NOT NULL,
    cNombre VARCHAR(100) NOT NULL,
    cApellido VARCHAR(100) NOT NULL,
    cTelefono VARCHAR(20),
    cEmail VARCHAR(100) UNIQUE,
    cDireccion VARCHAR(200),
    dFechaRegistro DATE DEFAULT GETDATE(),
    bActivo BIT DEFAULT 1
);

CREATE TABLE TVenta (
    nVentaID INT IDENTITY(1,1) PRIMARY KEY,
    nClienteID INT NOT NULL,
    dFechaVenta DATE DEFAULT GETDATE(),
    nMonto DECIMAL(10,2) NOT NULL,
    cDescripcion VARCHAR(200),

    CONSTRAINT FK_TVenta_Cliente
    FOREIGN KEY (nClienteID)
    REFERENCES TCliente(nClienteID)
);

INSERT INTO TCliente
(cNIF,cNombre,cApellido,cTelefono,cEmail,cDireccion)
VALUES
('C001','Juan','Perez','88881111','juan@mail.com','Managua'),
('C002','Maria','Lopez','88882222','maria@mail.com','Leon'),
('C003','Carlos','Gomez','88883333','carlos@mail.com','Masaya'),
('C004','Ana','Ruiz','88884444','ana@mail.com','Granada'),
('C005','Luis','Martinez','88885555','luis@mail.com','Chinandega'),
('C006','Sofia','Diaz','88886666','sofia@mail.com','Rivas'),
('C007','Pedro','Torres','88887777','pedro@mail.com','Esteli'),
('C008','Lucia','Castro','88888888','lucia@mail.com','Jinotepe'),
('C009','Miguel','Vega','88889999','miguel@mail.com','Boaco'),
('C010','Elena','Morales','88880000','elena@mail.com','Matagalpa'),
('C011','Jorge','Silva','88881112','jorge@mail.com','Managua'),
('C012','Patricia','Mendez','88882223','patricia@mail.com','Leon'),
('C013','Diego','Reyes','88883334','diego@mail.com','Masaya'),
('C014','Gabriela','Navarro','88884445','gabriela@mail.com','Granada'),
('C015','Andres','Rojas','88885556','andres@mail.com','Rivas'),
('C016','Valeria','Campos','88886667','valeria@mail.com','Esteli'),
('C017','Roberto','Flores','88887778','roberto@mail.com','Boaco'),
('C018','Daniela','Hernandez','88888889','daniela@mail.com','Matagalpa'),
('C019','Fernando','Acosta','88889990','fernando@mail.com','Managua'),
('C020','Karen','Pineda','88880001','karen@mail.com','Leon');

INSERT INTO TVenta (nClienteID,nMonto,cDescripcion)
VALUES
(1,150,'Laptop'),
(2,75,'Mouse'),
(3,200,'Monitor'),
(4,50,'Teclado'),
(5,120,'Impresora'),
(6,80,'Memoria USB'),
(7,300,'Servidor'),
(8,90,'Disco Duro'),
(9,60,'Webcam'),
(10,110,'Router'),
(11,95,'Teclado'),
(12,180,'Monitor'),
(13,210,'Laptop'),
(14,70,'Mouse'),
(15,85,'Audifonos'),
(16,130,'Impresora'),
(17,220,'Monitor'),
(18,55,'Cable HDMI'),
(19,175,'Tablet'),
(20,140,'Router'),

(1,160,'Laptop'),
(2,90,'Mouse'),
(3,210,'Monitor'),
(4,65,'Teclado'),
(5,140,'Impresora'),
(6,95,'USB'),
(7,310,'Servidor'),
(8,100,'Disco Duro'),
(9,70,'Webcam'),
(10,120,'Router'),

(11,105,'Teclado'),
(12,190,'Monitor'),
(13,230,'Laptop'),
(14,85,'Mouse'),
(15,95,'Audifonos'),
(16,150,'Impresora'),
(17,240,'Monitor'),
(18,75,'HDMI'),
(19,190,'Tablet'),
(20,160,'Router'),

(1,180,'Laptop'),
(2,95,'Mouse'),
(3,250,'Monitor'),
(4,70,'Teclado'),
(5,160,'Impresora'),
(6,100,'USB'),
(7,350,'Servidor'),
(8,110,'Disco Duro'),
(9,80,'Webcam'),
(10,130,'Router');

UPDATE TVenta
SET nMonto = nMonto * 1.10
WHERE nMonto < 100;

DELETE FROM TCliente
WHERE nClienteID NOT IN (
    SELECT DISTINCT nClienteID
    FROM TVenta
);

SELECT TOP 5
    C.cNombre,
    C.cApellido,
    SUM(V.nMonto) AS TotalCompras
FROM TCliente C
INNER JOIN TVenta V
ON C.nClienteID = V.nClienteID
GROUP BY C.cNombre, C.cApellido
ORDER BY TotalCompras DESC;

SELECT
    MONTH(dFechaVenta) AS Mes,
    COUNT(*) AS CantidadVentas,
    SUM(nMonto) AS TotalVendido
FROM TVenta
GROUP BY MONTH(dFechaVenta)
ORDER BY Mes;

SELECT
    C.cNombre,
    C.cApellido,
    AVG(V.nMonto) AS PromedioVentas
FROM TCliente C
INNER JOIN TVenta V
ON C.nClienteID = V.nClienteID
GROUP BY C.cNombre, C.cApellido;

SELECT
    V.nVentaID,
    C.cNombre + ' ' + C.cApellido AS Cliente,
    V.dFechaVenta,
    V.cDescripcion,
    V.nMonto
FROM TVenta V
INNER JOIN TCliente C
ON V.nClienteID = C.nClienteID
INNER JOIN TSucursal S
ON S.nSucursalID = 1;



