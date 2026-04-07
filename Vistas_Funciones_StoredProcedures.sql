#1: VISTA DE RÉCORDS PERSONALES (PR)
CREATE OR REPLACE VIEW vw_records_personales AS
SELECT 
    e.nombre_ejercicio,
    MAX(rs.peso_kg) AS peso_maximo,
    MAX(rs.reps) AS reps_con_ese_peso
FROM Ejercicios e
JOIN Registros_Series rs ON e.id_ejercicio = rs.id_ejercicio
GROUP BY e.nombre_ejercicio;

#2: VISTA DE VOLUMEN TOTAL POR SESIÓN
CREATE OR REPLACE VIEW vw_volumen_por_sesion AS
SELECT 
    s.id_sesion,
    s.fecha,
    r.nombre_rutina,
    SUM(rs.peso_kg * rs.reps) AS tonelaje_total
FROM Sesiones s
JOIN Rutinas r ON s.id_rutina = r.id_rutina
JOIN Registros_Series rs ON s.id_sesion = rs.id_sesion
GROUP BY s.id_sesion, s.fecha, r.nombre_rutina;

#1: FUNCION PARA CUANTO PESO PUEDE LEVANTAR EL USUARIO (1 RM - Fórmula de Brzycki)
DELIMITER //
CREATE FUNCTION fn_estimar_1rm(peso DECIMAL(5,2), repeticiones INT) 
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    DECLARE rm_estimado DECIMAL(5,2);
    IF repeticiones = 1 THEN SET rm_estimado = peso;
    ELSE SET rm_estimado = peso / (1.0278 - (0.0278 * repeticiones));
    END IF;
    RETURN rm_estimado;
END //
DELIMITER ;

#2: FUNCION PARA CALCULAR VOLUMEN

DELIMITER //

CREATE FUNCTION fn_calcular_volumen(peso DECIMAL(5,2), repeticiones INT) 
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE volumen_total DECIMAL(10,2);
    -- Se multiplica la carga por la cantidad de veces que se movió
    SET volumen_total = peso * repeticiones;
    RETURN volumen_total;
END //

DELIMITER ;

#1: STORED PROCEDURE PARA INSERCIÓN VALIDADA
DELIMITER //
CREATE PROCEDURE sp_insertar_serie_segura(
    IN p_sesion INT, 
    IN p_ejercicio INT, 
    IN p_serie INT, 
    IN p_peso DECIMAL(5,2), 
    IN p_reps INT, 
    IN p_rpe TINYINT
)
BEGIN
    -- Validación de integridad para el RPE
    IF p_rpe BETWEEN 1 AND 10 THEN
        INSERT INTO Registros_Series (id_registro, id_sesion, id_ejercicio, numero_serie, peso_kg, reps, rpe)
        VALUES (NULL, p_sesion, p_ejercicio, p_serie, p_peso, p_reps, p_rpe);
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: El RPE debe estar entre 1 y 10';
    END IF;
END //
DELIMITER ;

#2: STORED PROCEDURE: PROGRESO DE CARGAS
DELIMITER //

CREATE PROCEDURE sp_reporte_progreso_ejercicio(IN p_id_ejercicio INT)
BEGIN
    -- Selecciono la evolución del ejercicio solicitado
    SELECT 
        s.fecha,
        e.nombre_ejercicio,
        MAX(rs.peso_kg) AS peso_maximo_sesion,
        MAX(rs.reps) AS reps_realizadas,
        -- Se usa la función que creé antes para ver la fuerza teórica
        fn_estimar_1rm(MAX(rs.peso_kg), MAX(rs.reps)) AS un_rm_estimado
    FROM Sesiones s
    JOIN Registros_Series rs ON s.id_sesion = rs.id_sesion
    JOIN Ejercicios e ON rs.id_ejercicio = e.id_ejercicio
    WHERE e.id_ejercicio = p_id_ejercicio
    GROUP BY s.fecha, e.nombre_ejercicio
    ORDER BY s.fecha ASC;
END //

DELIMITER ;


