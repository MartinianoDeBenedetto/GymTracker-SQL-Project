#Inserción Grupos Musculares

INSERT INTO Grupos_Musculares (id_grupo, nombre_grupo) VALUES 
(NULL, 'Pecho'),
(NULL, 'Espalda'),
(NULL, 'Piernas'),
(NULL, 'Hombros'),
(NULL, 'Bíceps'),
(NULL, 'Tríceps');

#Inserción Ejercicios

INSERT INTO Ejercicios (id_ejercicio, id_grupo, nombre_ejercicio, es_compuesto) VALUES 
#PECHO : 1
(NULL, 1, 'Press Plano', 1),
(NULL, 1, 'Press Inclinado', 1),
(NULL, 1, 'Aperturas', 0),
(NULL, 1, 'Press Mancuernas', 1),
(NULL, 1, 'Pecho Hammer', 1),

#ESPALDA: 2
(NULL, 2, 'Remo Barra Inclinada', 1),
(NULL, 2, 'Dorsal Ancho', 1),
(NULL, 2, 'Remo Sentado', 1),
(NULL, 2, 'Face Pulls', 0),

#PIERNAS: 3
(NULL, 3, 'Peso Muerto', 1),
(NULL, 3, 'Prensa', 1),
(NULL, 3, 'Curl Femoral', 0),
(NULL, 3, 'Hip Thrust', 1),
(NULL, 3, 'Cuadricera', 0),
(NULL, 3, 'Gemelos en barra', 0),

#HOMBROS: 4
(NULL, 4, 'Press Militar Mancuernas', 1),
(NULL, 4, 'Vuelos Laterales', 0),
(NULL, 4, 'Vuelos Frontales', 0),

#BICEPS: 5
(NULL, 5, 'Biceps Martillo', 0),
(NULL, 5, 'Biceps Polea Baja', 0),
(NULL, 5, 'Biceps Dos Manos', 0),
(NULL, 5, 'Biceps Barra Romana', 0),

#TRICEPS: 6
(NULL, 6, 'Triceps Sobre Cabeza', 0),
(NULL, 6, 'Triceps Polea', 0);

#Inserción Rutinas

INSERT INTO Rutinas (id_rutina, nombre_rutina, descripcion) VALUES 
(NULL, 'Push Day (Empuje)', 'Enfoque en Pecho, Hombro frontal/lateral y Tríceps'),
(NULL, 'Pull Day (Tracción)', 'Enfoque en Espalda, Bíceps y Deltoide posterior'),
(NULL, 'Día de Piernas (Tren Inferior)', 'Enfoque completo en Piernas y Glúteos'),
(NULL, 'Brazos & Hombros Focus', 'Día de hipertrofia específica para Brazos y Hombros');

#Inserción Rutina Ejercicios

INSERT INTO Rutina_Ejercicios (id_rutina, id_ejercicio, orden, series_sugeridas, reps_sugeridas) VALUES 
#Rutina 1: Push (Pecho/Hombro/Tríceps)
(1, 1, 1, 4, 6),   -- Press Plano
(1, 2, 2, 3, 10),  -- Press Inclinado
(1, 16, 3, 3, 10), -- Press Militar Mancuernas
(1, 17, 4, 3, 15), -- Vuelos Laterales
(1, 24, 5, 4, 12), -- Triceps Polea
(1, 3, 6, 3, 12),  -- Aperturas (Aislamiento final)

#Rutina 2: Pull (Espalda/Bíceps)
(2, 6, 1, 4, 8),   -- Remo Barra Inclinada
(2, 7, 2, 3, 10),  -- Dorsal Ancho
(2, 8, 3, 3, 12),  -- Remo Sentado
(2, 9, 4, 3, 15),  -- Face Pulls
(2, 19, 5, 3, 12), -- Biceps Martillo
(2, 21, 6, 3, 10), -- Biceps Dos Manos

#Rutina 3: Día de Piernas
(3, 10, 1, 3, 5),  -- Peso Muerto (Compuesto pesado)
(3, 11, 2, 4, 10), -- Prensa
(3, 13, 3, 3, 8),  -- Hip Thrust
(3, 14, 4, 3, 12), -- Cuadricera
(3, 12, 5, 3, 12), -- Curl Femoral
(3, 15, 6, 4, 15), -- Gemelos en barra

#Rutina 4: Brazos/Hombros 
(4, 4, 1, 3, 10),  -- Press Mancuernas (Pecho)
(4, 5, 2, 3, 12),  -- Pecho Hammer
(4, 18, 3, 3, 15), -- Vuelos Frontales
(4, 22, 4, 3, 10), -- Biceps Barra Romana
(4, 20, 5, 3, 12), -- Biceps Polea Baja
(4, 23, 6, 3, 12); -- Triceps Sobre Cabeza


#Inserción Sesiones

INSERT INTO Sesiones (id_sesion, id_rutina, fecha, duracion_minutos) VALUES 
(NULL, 1, '2026-04-01', 75), -- Push el 1 de abril
(NULL, 2, '2026-04-03', 70), -- Pull el 3 de abril
(NULL, 3, '2026-04-05', 85), -- Piernas el 5 de abril
(NULL, 4, '2026-04-06', 60); -- Brazos el 6 de abril

#Inserción Registros Series

-- SESIÓN 1: PUSH DAY (6 Ejercicios realizados)
INSERT INTO Registros_Series (id_registro, id_sesion, id_ejercicio, numero_serie, peso_kg, reps, rpe) VALUES 
(NULL, 1, 1, 1, 60.00, 10, 7), (NULL, 1, 1, 2, 65.00, 8, 8),   -- Press Plano
(NULL, 1, 2, 1, 50.00, 10, 8), (NULL, 1, 2, 2, 50.00, 10, 9),  -- Press Inclinado
(NULL, 1, 16, 1, 18.00, 12, 7), (NULL, 1, 16, 2, 18.00, 10, 8), -- Press Militar Mancuernas
(NULL, 1, 17, 1, 7.50, 15, 7), (NULL, 1, 17, 2, 7.50, 15, 8),  -- Vuelos Laterales
(NULL, 1, 24, 1, 20.00, 12, 7), (NULL, 1, 24, 2, 22.50, 10, 8), -- Triceps Polea
(NULL, 1, 3, 1, 10.00, 15, 6), (NULL, 1, 3, 2, 10.00, 15, 7);   -- Aperturas

-- SESIÓN 2: PULL DAY (6 Ejercicios realizados)
INSERT INTO Registros_Series (id_registro, id_sesion, id_ejercicio, numero_serie, peso_kg, reps, rpe) VALUES 
(NULL, 2, 6, 1, 45.00, 10, 7), (NULL, 2, 6, 2, 50.00, 8, 8),   -- Remo Barra Inclinada
(NULL, 2, 7, 1, 55.00, 10, 7), (NULL, 2, 7, 2, 60.00, 8, 9),   -- Dorsal Ancho
(NULL, 2, 8, 1, 40.00, 12, 7), (NULL, 2, 8, 2, 45.00, 10, 8),  -- Remo Sentado
(NULL, 2, 9, 1, 15.00, 15, 8), (NULL, 2, 9, 2, 15.00, 15, 8),  -- Face Pulls
(NULL, 2, 19, 1, 12.50, 12, 7), (NULL, 2, 19, 2, 15.00, 10, 9), -- Biceps Martillo
(NULL, 2, 21, 1, 25.00, 10, 7), (NULL, 2, 21, 2, 25.00, 10, 8); -- Biceps Dos Manos

-- SESIÓN 3: LEG DAY (6 Ejercicios realizados)
INSERT INTO Registros_Series (id_registro, id_sesion, id_ejercicio, numero_serie, peso_kg, reps, rpe) VALUES 
(NULL, 3, 10, 1, 90.00, 5, 7), (NULL, 3, 10, 2, 100.00, 5, 8),  -- Peso Muerto
(NULL, 3, 11, 1, 120.00, 10, 7), (NULL, 3, 11, 2, 140.00, 10, 8), -- Prensa
(NULL, 3, 13, 1, 80.00, 10, 7), (NULL, 3, 13, 2, 100.00, 8, 9),  -- Hip Thrust
(NULL, 3, 14, 1, 45.00, 12, 8), (NULL, 3, 14, 2, 45.00, 12, 8),  -- Cuadricera
(NULL, 3, 12, 1, 35.00, 12, 7), (NULL, 3, 12, 2, 40.00, 10, 9),  -- Curl Femoral
(NULL, 3, 15, 1, 50.00, 15, 7), (NULL, 3, 15, 2, 50.00, 15, 7);  -- Gemelos en barra

-- SESIÓN 4: ARM & SHOULDER FOCUS (6 Ejercicios realizados)
INSERT INTO Registros_Series (id_registro, id_sesion, id_ejercicio, numero_serie, peso_kg, reps, rpe) VALUES 
(NULL, 4, 4, 1, 22.00, 10, 7), (NULL, 4, 4, 2, 22.00, 10, 8),   -- Press Mancuernas
(NULL, 4, 5, 1, 40.00, 12, 7), (NULL, 4, 5, 2, 45.00, 10, 8),   -- Pecho Hammer
(NULL, 4, 18, 1, 7.50, 12, 7), (NULL, 4, 18, 2, 7.50, 12, 8),   -- Vuelos Frontales
(NULL, 4, 22, 1, 25.00, 10, 7), (NULL, 4, 22, 2, 27.50, 8, 9),  -- Biceps Barra Romana
(NULL, 4, 20, 1, 15.00, 12, 7), (NULL, 4, 20, 2, 15.00, 12, 8),  -- Biceps Polea Baja
(NULL, 4, 23, 1, 17.50, 12, 7), (NULL, 4, 23, 2, 20.00, 10, 9);  -- Triceps Sobre Cabeza
