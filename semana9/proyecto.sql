-- ============================================
-- PROYECTO SEMANAL: JOINs aplicados a tu dominio
-- Semana 09 — INNER JOIN y LEFT JOIN
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- reference_table -> trabajadores        (personal de la hacienda)
-- main_items      -> labores             (tareas asignadas a un trabajador)
-- child_records   -> insumos_utilizados  (insumos gastados en cada labor)

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS insumos_utilizados;
DROP TABLE IF EXISTS labores;
DROP TABLE IF EXISTS trabajadores;

-- Tabla de referencia: trabajadores de la hacienda
CREATE TABLE trabajadores (
    id             INTEGER PRIMARY KEY,
    name           TEXT    NOT NULL,
    cargo          TEXT    NOT NULL,
    fecha_ingreso  TEXT    NOT NULL,
    esta_activo    INTEGER NOT NULL DEFAULT 1
);

-- Tabla principal: labores agrícolas asignadas
CREATE TABLE labores (
    id             INTEGER PRIMARY KEY,
    descripcion    TEXT    NOT NULL,
    fecha          TEXT    NOT NULL,
    trabajador_id  INTEGER REFERENCES trabajadores (id)
);

-- Tabla hija: insumos gastados en cada labor
CREATE TABLE insumos_utilizados (
    id             INTEGER PRIMARY KEY,
    nombre_insumo  TEXT    NOT NULL,
    cantidad       REAL    NOT NULL,
    labor_id       INTEGER REFERENCES labores (id)
);

-- ============================================
-- DATOS DE PRUEBA
-- ============================================

INSERT INTO trabajadores (id, name, cargo, fecha_ingreso, esta_activo) VALUES
    (1, 'Elena Sanchez', 'jornalero', '2019-11-03', 1),
    (2, 'Diego Rodriguez', 'jornalero', '2020-09-14', 1),
    (3, 'Luisa Beltran', 'jornalero', '2019-08-17', 1),
    (4, 'Manuela Rodriguez', 'jornalero', '2020-02-18', 1),
    (5, 'Juan Pablo Sanchez', 'jornalero', '2020-08-12', 1),
    (6, 'Ines Mendoza', 'jornalero', '2024-11-28', 1),
    (7, 'Miguel Ortiz', 'jornalero', '2021-01-20', 1),
    (8, 'Camila Rojas', 'capataz', '2019-05-11', 1),
    (9, 'Andres Diaz', 'jornalero', '2024-02-18', 0),
    (10, 'Alberto Hernandez', 'jornalero', '2022-02-13', 1),
    (11, 'Gabriela Cardenas', 'capataz', '2019-02-10', 0),
    (12, 'Santiago Diaz', 'jornalero', '2021-04-18', 1),
    (13, 'Andrea Salazar', 'jornalero', '2020-05-04', 1),
    (14, 'David Guzman', 'jornalero', '2019-08-09', 1),
    (15, 'Hernan Gomez', 'jornalero', '2022-02-13', 1),
    (16, 'Sofia Gomez', 'veterinario', '2022-09-26', 1),
    (17, 'Alejandro Hernandez', 'jornalero', '2021-06-25', 1),
    (18, 'Felipe Vargas', 'jornalero', '2024-08-27', 1),
    (19, 'Luisa Gomez', 'jornalero', '2023-06-12', 1),
    (20, 'Sebastian Torres', 'operario_maquinaria', '2022-11-26', 1);

-- 80 labores; algunas no tienen insumos registrados (huérfanas)
INSERT INTO labores (id, descripcion, trabajador_id, fecha) VALUES
    (1, 'Limpieza de establo en Lote Buena Vista', 16, '2024-08-23'),
    (2, 'Riego en Lote El Naranjal', 12, '2024-11-04'),
    (3, 'Cosecha en Lote El Rincon', 1, '2024-01-10'),
    (4, 'Riego en Lote El Cedro', 9, '2024-11-03'),
    (5, 'Fumigacion en Lote La Vega', 3, '2024-10-16'),
    (6, 'Cosecha en Lote La Cascada', 2, '2025-02-11'),
    (7, 'Riego en Lote La Cabana', 1, '2024-09-04'),
    (8, 'Poda en Lote La Cascada', 1, '2024-09-04'),
    (9, 'Limpieza de establo en Lote El Rincon', 17, '2024-12-17'),
    (10, 'Vacunacion de ganado en Lote San Isidro', 17, '2024-09-09'),
    (11, 'Riego en Lote El Mango', 18, '2025-03-09'),
    (12, 'Control de plagas en Lote Buena Vista', 11, '2024-06-07'),
    (13, 'Mantenimiento de cercas en Lote El Cedro', 18, '2025-10-05'),
    (14, 'Deshierbe en Lote Las Brisas', 3, '2025-07-18'),
    (15, 'Riego en Lote La Loma', 5, '2024-05-19'),
    (16, 'Riego en Lote La Esperanza', 17, '2024-05-01'),
    (17, 'Cosecha en Lote Buena Vista', 8, '2024-10-11'),
    (18, 'Fumigacion en Lote El Cedro', 13, '2025-07-24'),
    (19, 'Riego en Lote La Loma', 14, '2024-01-13'),
    (20, 'Deshierbe en Lote La Vega', 5, '2025-11-20'),
    (21, 'Deshierbe en Lote La Loma', 1, '2024-07-04'),
    (22, 'Fumigacion en Lote El Cedro', 3, '2024-09-03'),
    (23, 'Control de plagas en Lote Las Brisas', 14, '2024-11-16'),
    (24, 'Siembra en Lote El Guayabo', 18, '2025-01-07'),
    (25, 'Cosecha en Lote San Isidro', 18, '2024-11-14'),
    (26, 'Riego en Lote Las Brisas', 15, '2025-06-26'),
    (27, 'Fertilizacion en Lote El Roble', 12, '2025-05-15'),
    (28, 'Riego en Lote El Roble', 10, '2025-07-12'),
    (29, 'Cosecha en Lote El Guayabo', 12, '2025-10-22'),
    (30, 'Cosecha en Lote La Cabana', 16, '2025-10-17'),
    (31, 'Cosecha en Lote Las Brisas', 8, '2025-10-28'),
    (32, 'Control de plagas en Lote Las Brisas', 18, '2025-05-15'),
    (33, 'Control de plagas en Lote Las Brisas', 6, '2025-03-18'),
    (34, 'Limpieza de establo en Lote La Vega', 1, '2024-11-15'),
    (35, 'Limpieza de establo en Lote El Cedro', 2, '2024-03-27'),
    (36, 'Vacunacion de ganado en Lote San Isidro', 12, '2024-07-22'),
    (37, 'Control de plagas en Lote La Vega', 3, '2025-06-04'),
    (38, 'Riego en Lote El Guayabo', 5, '2024-08-21'),
    (39, 'Deshierbe en Lote El Mango', 20, '2025-07-02'),
    (40, 'Control de plagas en Lote San Isidro', 20, '2024-04-23'),
    (41, 'Vacunacion de ganado en Lote El Guayabo', 5, '2025-05-10'),
    (42, 'Poda en Lote El Mango', 12, '2025-10-06'),
    (43, 'Siembra en Lote San Isidro', 9, '2024-02-26'),
    (44, 'Poda en Lote La Esperanza', 11, '2024-01-20'),
    (45, 'Deshierbe en Lote La Cascada', 12, '2025-01-20'),
    (46, 'Cosecha en Lote La Loma', 1, '2024-06-16'),
    (47, 'Deshierbe en Lote Buena Vista', 20, '2025-08-16'),
    (48, 'Fertilizacion en Lote El Roble', 2, '2025-08-11'),
    (49, 'Fertilizacion en Lote El Cedro', 14, '2025-02-26'),
    (50, 'Siembra en Lote La Vega', 16, '2024-10-19'),
    (51, 'Fumigacion en Lote El Trebol', 6, '2025-06-12'),
    (52, 'Fertilizacion en Lote El Cedro', 1, '2025-06-06'),
    (53, 'Arado en Lote Las Brisas', 20, '2024-09-22'),
    (54, 'Fumigacion en Lote El Trebol', 15, '2025-06-07'),
    (55, 'Limpieza de establo en Lote El Rincon', 1, '2024-01-27'),
    (56, 'Riego en Lote El Roble', 18, '2024-06-09'),
    (57, 'Arado en Lote Buena Vista', 20, '2025-04-26'),
    (58, 'Siembra en Lote El Rincon', 17, '2025-07-08'),
    (59, 'Control de plagas en Lote Alto Verde', 13, '2024-12-16'),
    (60, 'Siembra en Lote La Cabana', 7, '2025-05-25'),
    (61, 'Mantenimiento de cercas en Lote El Rincon', 1, '2024-01-23'),
    (62, 'Deshierbe en Lote La Vega', 19, '2024-11-21'),
    (63, 'Riego en Lote El Mango', 1, '2025-09-05'),
    (64, 'Arado en Lote El Roble', 8, '2025-02-23'),
    (65, 'Siembra en Lote Alto Verde', 11, '2025-08-22'),
    (66, 'Poda en Lote El Roble', 9, '2025-10-19'),
    (67, 'Fertilizacion en Lote El Roble', 5, '2024-06-02'),
    (68, 'Control de plagas en Lote Alto Verde', 20, '2025-03-25'),
    (69, 'Fumigacion en Lote Alto Verde', 11, '2025-04-02'),
    (70, 'Limpieza de establo en Lote El Roble', 11, '2024-06-10'),
    (71, 'Poda en Lote El Trebol', 12, '2025-03-25'),
    (72, 'Control de plagas en Lote El Cedro', 12, '2025-11-06'),
    (73, 'Fumigacion en Lote La Esperanza', 14, '2025-05-05'),
    (74, 'Poda en Lote La Cabana', 17, '2024-12-25'),
    (75, 'Mantenimiento de cercas en Lote La Vega', 2, '2024-11-03'),
    (76, 'Poda en Lote Las Brisas', 12, '2025-10-28'),
    (77, 'Deshierbe en Lote El Roble', 12, '2025-02-03'),
    (78, 'Mantenimiento de cercas en Lote La Cascada', 17, '2024-04-14'),
    (79, 'Fertilizacion en Lote La Loma', 16, '2024-10-03'),
    (80, 'Deshierbe en Lote El Mango', 4, '2025-12-25');

-- 131 registros de insumos utilizados, distribuidos en 60 de las 80 labores
INSERT INTO insumos_utilizados (id, labor_id, nombre_insumo, cantidad) VALUES
    (1, 56, 'Fertilizante NPK', 34.94), (2, 56, 'Semilla de maiz', 29.85),
    (3, 56, 'Fertilizante NPK', 19.54), (4, 38, 'Sal mineralizada', 7.70),
    (5, 15, 'Herbicida', 37.96), (6, 15, 'Semilla de maiz', 12.00),
    (7, 15, 'Fertilizante NPK', 5.24), (8, 75, 'Vacuna', 3.16),
    (9, 75, 'Sal mineralizada', 19.32), (10, 20, 'Herbicida', 29.70),
    (11, 20, 'Agua de riego (m3)', 30.10), (12, 20, 'Agua de riego (m3)', 39.37),
    (13, 50, 'Fertilizante NPK', 11.81), (14, 50, 'Fungicida', 10.58),
    (15, 63, 'Alimento concentrado', 25.95), (16, 35, 'Sal mineralizada', 47.73),
    (17, 35, 'Vacuna', 6.01), (18, 42, 'Fertilizante NPK', 22.23),
    (19, 42, 'Herbicida', 11.18), (20, 42, 'Sal mineralizada', 17.19),
    (21, 74, 'Vacuna', 39.71), (22, 74, 'Fungicida', 15.25),
    (23, 77, 'Sal mineralizada', 39.55), (24, 77, 'Agua de riego (m3)', 22.17),
    (25, 77, 'Sal mineralizada', 46.23), (26, 53, 'Herbicida', 23.82),
    (27, 53, 'Herbicida', 18.78), (28, 53, 'Fertilizante NPK', 18.79),
    (29, 60, 'Alimento concentrado', 37.75), (30, 60, 'Fertilizante NPK', 3.33),
    (31, 9, 'Sal mineralizada', 44.89), (32, 9, 'Herbicida', 37.35),
    (33, 9, 'Fungicida', 19.58), (34, 65, 'Herbicida', 28.58),
    (35, 65, 'Alimento concentrado', 13.68), (36, 78, 'Agua de riego (m3)', 19.87),
    (37, 78, 'Fertilizante NPK', 48.94), (38, 78, 'Agua de riego (m3)', 49.14),
    (39, 39, 'Fertilizante NPK', 14.04), (40, 39, 'Sal mineralizada', 28.14),
    (41, 25, 'Fungicida', 41.50), (42, 25, 'Sal mineralizada', 20.40),
    (43, 25, 'Vacuna', 39.57), (44, 44, 'Sal mineralizada', 31.14),
    (45, 44, 'Fungicida', 37.72), (46, 7, 'Fungicida', 35.81),
    (47, 7, 'Semilla de maiz', 8.94), (48, 46, 'Herbicida', 2.68),
    (49, 23, 'Vacuna', 25.59), (50, 23, 'Agua de riego (m3)', 49.73),
    (51, 23, 'Sal mineralizada', 37.52), (52, 40, 'Semilla de maiz', 46.15),
    (53, 40, 'Herbicida', 2.40), (54, 40, 'Fungicida', 27.89),
    (55, 61, 'Vacuna', 34.25), (56, 43, 'Semilla de maiz', 18.17),
    (57, 43, 'Fertilizante NPK', 44.15), (58, 43, 'Fungicida', 35.07),
    (59, 2, 'Fungicida', 6.69), (60, 27, 'Sal mineralizada', 28.80),
    (61, 27, 'Sal mineralizada', 2.87), (62, 36, 'Alimento concentrado', 48.75),
    (63, 31, 'Fertilizante NPK', 5.34), (64, 73, 'Fungicida', 19.01),
    (65, 73, 'Fungicida', 6.62), (66, 62, 'Sal mineralizada', 22.79),
    (67, 62, 'Fertilizante NPK', 13.59), (68, 62, 'Semilla de maiz', 26.81),
    (69, 76, 'Semilla de maiz', 25.55), (70, 76, 'Vacuna', 26.26),
    (71, 68, 'Semilla de maiz', 14.17), (72, 68, 'Fertilizante NPK', 4.81),
    (73, 49, 'Fertilizante NPK', 44.28), (74, 28, 'Vacuna', 27.17),
    (75, 28, 'Alimento concentrado', 39.74), (76, 28, 'Alimento concentrado', 5.91),
    (77, 71, 'Semilla de maiz', 2.15), (78, 71, 'Herbicida', 45.71),
    (79, 71, 'Agua de riego (m3)', 10.90), (80, 37, 'Agua de riego (m3)', 37.93),
    (81, 37, 'Vacuna', 12.86), (82, 11, 'Agua de riego (m3)', 43.74),
    (83, 11, 'Fungicida', 14.22), (84, 11, 'Fungicida', 3.77),
    (85, 1, 'Vacuna', 35.20), (86, 21, 'Fertilizante NPK', 39.01),
    (87, 21, 'Fertilizante NPK', 6.56), (88, 21, 'Alimento concentrado', 41.65),
    (89, 64, 'Vacuna', 25.12), (90, 64, 'Semilla de maiz', 1.56),
    (91, 3, 'Semilla de maiz', 6.43), (92, 3, 'Alimento concentrado', 31.19),
    (93, 3, 'Alimento concentrado', 18.47), (94, 17, 'Agua de riego (m3)', 12.77),
    (95, 17, 'Semilla de maiz', 21.19), (96, 66, 'Fertilizante NPK', 12.25),
    (97, 66, 'Fungicida', 48.51), (98, 66, 'Agua de riego (m3)', 30.43),
    (99, 57, 'Agua de riego (m3)', 38.85), (100, 48, 'Alimento concentrado', 48.20),
    (101, 48, 'Sal mineralizada', 21.17), (102, 48, 'Sal mineralizada', 47.10),
    (103, 24, 'Sal mineralizada', 14.18), (104, 6, 'Vacuna', 16.32),
    (105, 59, 'Vacuna', 19.78), (106, 59, 'Herbicida', 1.94),
    (107, 32, 'Agua de riego (m3)', 41.09), (108, 52, 'Sal mineralizada', 20.07),
    (109, 52, 'Semilla de maiz', 33.48), (110, 52, 'Fungicida', 15.68),
    (111, 14, 'Alimento concentrado', 5.48), (112, 14, 'Semilla de maiz', 31.58),
    (113, 10, 'Herbicida', 12.55), (114, 10, 'Vacuna', 4.28),
    (115, 10, 'Alimento concentrado', 45.96), (116, 47, 'Fertilizante NPK', 1.77),
    (117, 47, 'Alimento concentrado', 23.76), (118, 80, 'Vacuna', 19.92),
    (119, 80, 'Semilla de maiz', 49.55), (120, 16, 'Agua de riego (m3)', 26.64),
    (121, 16, 'Semilla de maiz', 16.90), (122, 72, 'Fungicida', 31.61),
    (123, 72, 'Semilla de maiz', 28.46), (124, 72, 'Agua de riego (m3)', 47.59),
    (125, 26, 'Vacuna', 34.92), (126, 45, 'Sal mineralizada', 9.38),
    (127, 45, 'Sal mineralizada', 27.21), (128, 45, 'Herbicida', 7.30),
    (129, 12, 'Fungicida', 21.29), (130, 12, 'Alimento concentrado', 15.26),
    (131, 12, 'Herbicida', 47.81);

-- ============================================
-- CONSULTA 1: INNER JOIN principal
-- Une labores con los insumos que sí se registraron
-- ============================================

SELECT
    l.descripcion   AS labor,
    iu.nombre_insumo,
    iu.cantidad
FROM labores  l
INNER JOIN insumos_utilizados iu ON iu.labor_id = l.id;

-- ============================================
-- CONSULTA 2: JOIN con tres tablas
-- Encadena labores + insumos_utilizados + trabajadores
-- ============================================

SELECT
    l.descripcion   AS labor,
    t.name          AS trabajador,
    iu.nombre_insumo
FROM labores  l
INNER JOIN trabajadores t       ON l.trabajador_id = t.id
INNER JOIN insumos_utilizados iu ON iu.labor_id     = l.id;

-- ============================================
-- CONSULTA 3: LEFT JOIN — todas las labores
-- Incluye las que no usaron ningún insumo
-- ============================================

SELECT
    l.descripcion       AS labor,
    iu.nombre_insumo    AS insumo
FROM labores  l
LEFT JOIN insumos_utilizados iu ON iu.labor_id = l.id;

-- ============================================
-- CONSULTA 4: Detectar huérfanos (labores sin insumos)
-- ============================================

SELECT
    l.descripcion AS labor_sin_insumos
FROM labores  l
LEFT JOIN insumos_utilizados iu ON iu.labor_id = l.id
WHERE iu.id IS NULL;

-- ============================================
-- CONSULTA 5: Reporte agregado con LEFT JOIN + COUNT
-- Cantidad de insumos usados por labor (incluye 0)
-- ============================================

SELECT
    l.descripcion    AS labor,
    COUNT(iu.id)     AS total_insumos
FROM labores  l
LEFT JOIN insumos_utilizados iu ON iu.labor_id = l.id
GROUP BY l.id, l.descripcion
ORDER BY total_insumos DESC;
