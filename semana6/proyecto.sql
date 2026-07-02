-- ============================================
-- PROYECTO SEMANAL: Funciones de Agregación
-- Semana 06 — COUNT, SUM, AVG, GROUP BY, HAVING
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- cosechas: registro de cada recolección de cultivo en la hacienda

DROP TABLE IF EXISTS cosechas;

CREATE TABLE cosechas (
    id             INTEGER PRIMARY KEY,
    parcela        TEXT    NOT NULL,
    cultivo        TEXT    NOT NULL,
    cantidad_kg    REAL    NOT NULL CHECK (cantidad_kg > 0),
    fecha_cosecha  TEXT    NOT NULL
);

INSERT INTO cosechas (id, parcela, cultivo, cantidad_kg, fecha_cosecha) VALUES
    (1, 'Cosecha Lote El Trebol', 'cacao', 2052.92, '2023-10-04'),
    (2, 'Cosecha Lote La Cabana', 'cafe', 1415.67, '2023-12-03'),
    (3, 'Cosecha Lote El Roble', 'yuca', 2216.73, '2024-11-12'),
    (4, 'Cosecha Lote La Esperanza', 'cafe', 3107.87, '2023-03-24'),
    (5, 'Cosecha Lote Las Brisas', 'maiz', 1813.99, '2025-03-15'),
    (6, 'Cosecha Lote El Naranjal', 'cacao', 1643.61, '2024-09-27'),
    (7, 'Cosecha Lote El Guayabo', 'papa', 282.84, '2024-02-18'),
    (8, 'Cosecha Lote Las Brisas', 'frijol', 2516.72, '2025-01-19'),
    (9, 'Cosecha Lote El Mango', 'papa', 1451.66, '2025-02-16'),
    (10, 'Cosecha Lote El Trebol', 'cebolla', 1400.77, '2023-01-03'),
    (11, 'Cosecha Lote El Mango', 'maiz', 1756.02, '2025-09-18'),
    (12, 'Cosecha Lote La Loma', 'cafe', 2169.76, '2023-10-17'),
    (13, 'Cosecha Lote El Rincon', 'platano', 249.26, '2023-02-09'),
    (14, 'Cosecha Lote La Esperanza', 'tomate', 1509.56, '2025-04-26'),
    (15, 'Cosecha Lote El Guayabo', 'frijol', 1779.20, '2025-11-05'),
    (16, 'Cosecha Lote Buena Vista', 'yuca', 1444.80, '2025-01-24'),
    (17, 'Cosecha Lote La Cascada', 'cafe', 933.63, '2023-08-05'),
    (18, 'Cosecha Lote La Vega', 'maiz', 2625.44, '2024-12-12'),
    (19, 'Cosecha Lote La Esperanza', 'frijol', 933.05, '2025-10-13'),
    (20, 'Cosecha Lote El Rincon', 'cacao', 2141.31, '2024-12-13'),
    (21, 'Cosecha Lote La Cabana', 'frijol', 1647.07, '2024-08-14'),
    (22, 'Cosecha Lote Las Brisas', 'platano', 2809.24, '2023-09-04'),
    (23, 'Cosecha Lote San Isidro', 'cebolla', 2469.17, '2025-12-08'),
    (24, 'Cosecha Lote La Cabana', 'cafe', 359.89, '2023-12-03'),
    (25, 'Cosecha Lote La Loma', 'platano', 2509.70, '2025-05-02'),
    (26, 'Cosecha Lote Alto Verde', 'aguacate', 1364.16, '2024-01-20'),
    (27, 'Cosecha Lote Las Brisas', 'papa', 3009.58, '2025-08-16'),
    (28, 'Cosecha Lote San Isidro', 'aguacate', 1968.73, '2024-05-05'),
    (29, 'Cosecha Lote El Guayabo', 'cafe', 520.29, '2024-01-12'),
    (30, 'Cosecha Lote Buena Vista', 'cafe', 106.22, '2024-01-20');

-- ============================================
-- REPORTE 1: Totales globales
-- ============================================

SELECT
    COUNT(*)          AS total_cosechas,
    SUM(cantidad_kg)  AS kg_totales,
    AVG(cantidad_kg)  AS kg_promedio
FROM cosechas;

-- ============================================
-- REPORTE 2: Extremos
-- ============================================

SELECT
    MIN(cantidad_kg) AS cosecha_minima_kg,
    MAX(cantidad_kg) AS cosecha_maxima_kg
FROM cosechas;

-- ============================================
-- REPORTE 3: Subtotales por cultivo (GROUP BY)
-- ============================================

SELECT
    cultivo,
    COUNT(*)          AS total_cosechas,
    AVG(cantidad_kg)  AS kg_promedio
FROM   cosechas
GROUP BY cultivo
ORDER BY total_cosechas DESC;

-- ============================================
-- REPORTE 4: Filtro de grupos (HAVING)
-- ============================================

-- Solo cultivos con más de 2 cosechas registradas en el período
SELECT
    cultivo,
    COUNT(*) AS total_cosechas
FROM   cosechas
GROUP BY cultivo
HAVING COUNT(*) > 2;
