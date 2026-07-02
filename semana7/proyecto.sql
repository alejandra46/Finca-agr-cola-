-- ============================================
-- PROYECTO SEMANAL: NULL y Constraints
-- Semana 07 — NOT NULL, UNIQUE, CHECK, FK
-- Dominio: Hacienda / Finca Agrícola
-- ============================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS animales;
DROP TABLE IF EXISTS especies;

-- ============================================
-- PARTE 1: ESQUEMA CON CONSTRAINTS
-- ============================================

CREATE TABLE especies (
    id   INTEGER PRIMARY KEY,
    name TEXT    NOT NULL UNIQUE
);

CREATE TABLE animales (
    id           INTEGER PRIMARY KEY,
    nombre       TEXT    NOT NULL,
    arete        TEXT    NOT NULL UNIQUE,  -- código único de identificación
    peso_kg      REAL    NOT NULL CHECK (peso_kg > 0),
    esta_activo  INTEGER NOT NULL DEFAULT 1,
    fecha_nacimiento TEXT NOT NULL,
    fecha_venta      TEXT,                 -- NULL mientras siga en la finca
    especie_id   INTEGER NOT NULL
        REFERENCES especies (id) ON DELETE RESTRICT
);

-- ============================================
-- PARTE 2: DATOS DE PRUEBA
-- ============================================

INSERT INTO especies (id, name) VALUES
    (1, 'bovino'),
    (2, 'porcino'),
    (3, 'ovino'),
    (4, 'caprino'),
    (5, 'equino');

-- 30 animales, 11 ya vendidos (fecha_venta) y 19 siguen en la finca (NULL)
INSERT INTO animales (id, nombre, arete, especie_id, peso_kg, fecha_nacimiento, fecha_venta) VALUES
    (1, 'Lucero', 'AR-2001', 1, 144.89, '2022-09-20', NULL),
    (2, 'Canela', 'AR-2002', 4, 404.26, '2021-10-06', NULL),
    (3, 'Trueno', 'AR-2003', 3, 422.85, '2023-03-20', NULL),
    (4, 'Estrella', 'AR-2004', 1, 478.72, '2024-04-03', NULL),
    (5, 'Manchas', 'AR-2005', 1, 252.57, '2024-12-22', NULL),
    (6, 'Toro', 'AR-2006', 1, 319.10, '2021-03-17', NULL),
    (7, 'Paloma', 'AR-2007', 4, 262.19, '2024-07-23', NULL),
    (8, 'Relampago', 'AR-2008', 1, 384.83, '2023-10-02', NULL),
    (9, 'Chocolata', 'AR-2009', 2, 332.37, '2022-03-19', NULL),
    (10, 'Luna', 'AR-2010', 1, 370.82, '2024-07-27', '2025-01-18'),
    (11, 'Rayo', 'AR-2011', 1, 534.73, '2023-12-07', NULL),
    (12, 'Perla', 'AR-2012', 2, 633.75, '2021-12-03', NULL),
    (13, 'Nube', 'AR-2013', 1, 261.89, '2022-03-16', NULL),
    (14, 'Coco', 'AR-2014', 2, 47.30, '2024-02-21', '2024-02-24'),
    (15, 'Pinta', 'AR-2015', 1, 129.15, '2023-07-16', '2024-04-13'),
    (16, 'Sol', 'AR-2016', 1, 107.07, '2021-05-27', NULL),
    (17, 'Bonita', 'AR-2017', 1, 290.35, '2023-07-23', '2025-09-18'),
    (18, 'Torbellino', 'AR-2018', 2, 333.15, '2023-08-08', '2025-11-28'),
    (19, 'Rosillo', 'AR-2019', 1, 136.28, '2024-05-13', '2024-12-17'),
    (20, 'Careto', 'AR-2020', 1, 368.48, '2022-04-13', '2025-06-19'),
    (21, 'Colorado', 'AR-2021', 3, 298.94, '2023-12-04', '2024-11-10'),
    (22, 'Negrita', 'AR-2022', 3, 72.00, '2022-08-01', NULL),
    (23, 'Overo', 'AR-2023', 2, 286.01, '2021-06-05', NULL),
    (24, 'Campeon', 'AR-2024', 2, 574.90, '2022-10-22', '2024-01-02'),
    (25, 'Princesa', 'AR-2025', 3, 269.00, '2024-10-01', '2025-05-11'),
    (26, 'Furia', 'AR-2026', 2, 280.64, '2022-03-16', NULL),
    (27, 'Ceniza', 'AR-2027', 2, 445.67, '2024-07-06', NULL),
    (28, 'Dorado', 'AR-2028', 1, 232.55, '2022-02-15', NULL),
    (29, 'Vaquita', 'AR-2029', 1, 400.73, '2023-07-04', '2024-02-27'),
    (30, 'Gitano', 'AR-2030', 1, 157.66, '2022-12-16', NULL);

-- ============================================
-- PARTE 3: CONSULTAS CON NULL
-- ============================================

-- Animales que aún no han sido vendidos (siguen en la finca)
SELECT id, nombre
FROM   animales
WHERE  fecha_venta IS NULL;

-- Todos los animales, usando COALESCE para reemplazar el NULL
SELECT
    nombre,
    COALESCE(fecha_venta, 'En la finca') AS estado_venta
FROM animales;
