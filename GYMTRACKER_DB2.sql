CREATE SCHEMA `GymTracker_DB` DEFAULT CHARACTER SET utf8mb4;
USE GymTracker_DB;

-- 1. Catálogo de grupos
CREATE TABLE Grupos_Musculares (
    id_grupo INT PRIMARY KEY AUTO_INCREMENT,
    nombre_grupo VARCHAR(50) NOT NULL
);

-- 2. Catálogo de ejercicios
CREATE TABLE Ejercicios (
    id_ejercicio INT PRIMARY KEY AUTO_INCREMENT,
    id_grupo INT,
    nombre_ejercicio VARCHAR(100) NOT NULL,
    es_compuesto BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_grupo) REFERENCES Grupos_Musculares(id_grupo)
);

-- 3. Definición de rutinas
CREATE TABLE Rutinas (
    id_rutina INT PRIMARY KEY AUTO_INCREMENT,
    nombre_rutina VARCHAR(100) NOT NULL,
    descripcion TEXT
);

-- 4. Tabla puente (RELACIÓN RUTINA-EJERCICIO)
CREATE TABLE Rutina_Ejercicios (
    id_rutina INT, -- SIN auto_increment porque es una FK
    id_ejercicio INT,
    orden INT,
    series_sugeridas INT,
    reps_sugeridas INT,
    PRIMARY KEY (id_rutina, id_ejercicio),
    FOREIGN KEY (id_rutina) REFERENCES Rutinas(id_rutina),
    FOREIGN KEY (id_ejercicio) REFERENCES Ejercicios(id_ejercicio)
);

-- 5. Sesiones de entrenamiento
CREATE TABLE Sesiones (
    id_sesion INT PRIMARY KEY AUTO_INCREMENT,
    id_rutina INT NULL,
    fecha DATE DEFAULT (CURRENT_DATE),
    duracion_minutos INT,
    FOREIGN KEY (id_rutina) REFERENCES Rutinas(id_rutina)
);

-- 6. Registro de las series reales realizadas
CREATE TABLE Registros_Series (
    id_registro INT PRIMARY KEY AUTO_INCREMENT,
    id_sesion INT,
    id_ejercicio INT,
    numero_serie INT,
    peso_kg DECIMAL(5,2),
    reps INT,
    rpe INT,
    FOREIGN KEY (id_sesion) REFERENCES Sesiones(id_sesion),
    FOREIGN KEY (id_ejercicio) REFERENCES Ejercicios(id_ejercicio)
);

#Cambio rpe de INT a TINYINT para reducir el espacio que ocupa cada registro.
#Agrego una restricción tipo CHECK que rechaza cualquier valor que no esté entre 1 y 10.
ALTER TABLE Registros_Series 
MODIFY COLUMN rpe TINYINT,
ADD CONSTRAINT chk_rpe CHECK (rpe BETWEEN 1 AND 10);