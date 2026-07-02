-- ============================================
-- PROYECTO SEMANAL: CTEs y CASE WHEN en tu dominio
-- Semana 12 — Common Table Expressions + Condicionales
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- items        -> lotes_venta  (price = precio del lote, category = agricola/pecuario)
-- transactions -> ventas       (ventas parciales de cada lote a distintos compradores)

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS lotes_venta;

CREATE TABLE lotes_venta (
    id       INTEGER PRIMARY KEY,
    name     TEXT    NOT NULL,
    price    REAL    NOT NULL CHECK (price > 0),
    category TEXT    NOT NULL  -- agricola / pecuario
);

CREATE TABLE ventas (
    id       INTEGER PRIMARY KEY,
    item_id  INTEGER NOT NULL REFERENCES lotes_venta (id),
    quantity REAL    NOT NULL DEFAULT 1,
    tx_date  TEXT    NOT NULL
);

-- ============================================
-- DATOS DE PRUEBA
-- ============================================

-- 80 lotes de venta en 10 productos distintos (agrícolas y pecuarios)
INSERT INTO lotes_venta (id, name, price, category) VALUES
    (1, 'Platano verde - lote 001', 20.03, 'agricola'),
    (2, 'Maiz en grano - lote 002', 59.29, 'agricola'),
    (3, 'Maiz en grano - lote 003', 39.93, 'agricola'),
    (4, 'Platano verde - lote 004', 12.55, 'agricola'),
    (5, 'Cerdo en pie - lote 005', 472.30, 'pecuario'),
    (6, 'Yuca fresca - lote 006', 26.58, 'agricola'),
    (7, 'Yuca fresca - lote 007', 24.31, 'agricola'),
    (8, 'Platano verde - lote 008', 19.09, 'agricola'),
    (9, 'Cordero - lote 009', 387.11, 'pecuario'),
    (10, 'Cafe pergamino - lote 010', 402.85, 'agricola'),
    (11, 'Yuca fresca - lote 011', 28.51, 'agricola'),
    (12, 'Novillo cebado - lote 012', 1364.55, 'pecuario'),
    (13, 'Frijol seco - lote 013', 103.63, 'agricola'),
    (14, 'Aguacate hass - lote 014', 48.52, 'agricola'),
    (15, 'Yuca fresca - lote 015', 23.30, 'agricola'),
    (16, 'Cafe pergamino - lote 016', 347.30, 'agricola'),
    (17, 'Litro de leche - lote 017', 0.82, 'pecuario'),
    (18, 'Frijol seco - lote 018', 112.86, 'agricola'),
    (19, 'Cerdo en pie - lote 019', 578.11, 'pecuario'),
    (20, 'Yuca fresca - lote 020', 22.53, 'agricola'),
    (21, 'Cafe pergamino - lote 021', 380.14, 'agricola'),
    (22, 'Novillo cebado - lote 022', 929.77, 'pecuario'),
    (23, 'Novillo cebado - lote 023', 1072.34, 'pecuario'),
    (24, 'Platano verde - lote 024', 12.73, 'agricola'),
    (25, 'Litro de leche - lote 025', 0.97, 'pecuario'),
    (26, 'Frijol seco - lote 026', 137.48, 'agricola'),
    (27, 'Platano verde - lote 027', 15.98, 'agricola'),
    (28, 'Litro de leche - lote 028', 1.29, 'pecuario'),
    (29, 'Yuca fresca - lote 029', 26.12, 'agricola'),
    (30, 'Aguacate hass - lote 030', 42.79, 'agricola'),
    (31, 'Frijol seco - lote 031', 107.10, 'agricola'),
    (32, 'Yuca fresca - lote 032', 22.01, 'agricola'),
    (33, 'Litro de leche - lote 033', 1.35, 'pecuario'),
    (34, 'Maiz en grano - lote 034', 42.96, 'agricola'),
    (35, 'Yuca fresca - lote 035', 27.90, 'agricola'),
    (36, 'Frijol seco - lote 036', 138.86, 'agricola'),
    (37, 'Cordero - lote 037', 330.64, 'pecuario'),
    (38, 'Maiz en grano - lote 038', 57.02, 'agricola'),
    (39, 'Cafe pergamino - lote 039', 339.21, 'agricola'),
    (40, 'Cerdo en pie - lote 040', 509.14, 'pecuario'),
    (41, 'Cafe pergamino - lote 041', 285.30, 'agricola'),
    (42, 'Frijol seco - lote 042', 135.48, 'agricola'),
    (43, 'Yuca fresca - lote 043', 29.56, 'agricola'),
    (44, 'Frijol seco - lote 044', 98.51, 'agricola'),
    (45, 'Cafe pergamino - lote 045', 288.68, 'agricola'),
    (46, 'Maiz en grano - lote 046', 59.54, 'agricola'),
    (47, 'Novillo cebado - lote 047', 926.17, 'pecuario'),
    (48, 'Cordero - lote 048', 317.43, 'pecuario'),
    (49, 'Cafe pergamino - lote 049', 388.66, 'agricola'),
    (50, 'Cafe pergamino - lote 050', 319.05, 'agricola'),
    (51, 'Frijol seco - lote 051', 103.63, 'agricola'),
    (52, 'Aguacate hass - lote 052', 59.97, 'agricola'),
    (53, 'Aguacate hass - lote 053', 40.75, 'agricola'),
    (54, 'Maiz en grano - lote 054', 57.57, 'agricola'),
    (55, 'Litro de leche - lote 055', 1.11, 'pecuario'),
    (56, 'Platano verde - lote 056', 16.36, 'agricola'),
    (57, 'Litro de leche - lote 057', 0.85, 'pecuario'),
    (58, 'Platano verde - lote 058', 18.00, 'agricola'),
    (59, 'Yuca fresca - lote 059', 19.69, 'agricola'),
    (60, 'Maiz en grano - lote 060', 53.96, 'agricola'),
    (61, 'Aguacate hass - lote 061', 74.27, 'agricola'),
    (62, 'Maiz en grano - lote 062', 49.15, 'agricola'),
    (63, 'Novillo cebado - lote 063', 1569.54, 'pecuario'),
    (64, 'Cerdo en pie - lote 064', 500.93, 'pecuario'),
    (65, 'Yuca fresca - lote 065', 30.81, 'agricola'),
    (66, 'Cafe pergamino - lote 066', 350.04, 'agricola'),
    (67, 'Novillo cebado - lote 067', 1571.17, 'pecuario'),
    (68, 'Litro de leche - lote 068', 1.27, 'pecuario'),
    (69, 'Litro de leche - lote 069', 1.03, 'pecuario'),
    (70, 'Cordero - lote 070', 334.82, 'pecuario'),
    (71, 'Litro de leche - lote 071', 1.20, 'pecuario'),
    (72, 'Aguacate hass - lote 072', 41.04, 'agricola'),
    (73, 'Maiz en grano - lote 073', 40.99, 'agricola'),
    (74, 'Yuca fresca - lote 074', 28.14, 'agricola'),
    (75, 'Novillo cebado - lote 075', 1215.46, 'pecuario'),
    (76, 'Cafe pergamino - lote 076', 336.53, 'agricola'),
    (77, 'Aguacate hass - lote 077', 70.06, 'agricola'),
    (78, 'Cordero - lote 078', 387.81, 'pecuario'),
    (79, 'Platano verde - lote 079', 13.83, 'agricola'),
    (80, 'Frijol seco - lote 080', 136.51, 'agricola');

-- 151 ventas parciales distribuidas en 2024-2025
INSERT INTO ventas (id, item_id, quantity, tx_date) VALUES
    (1, 1, 8.18, '2024-07-15'), (2, 2, 17.13, '2024-02-10'), (3, 3, 8.61, '2025-12-05'),
    (4, 3, 24.41, '2024-12-11'), (5, 4, 34.30, '2025-10-19'), (6, 4, 2.17, '2025-06-19'),
    (7, 5, 34.43, '2024-10-12'), (8, 6, 9.25, '2025-10-25'), (9, 7, 36.84, '2025-08-14'),
    (10, 8, 34.70, '2024-01-15'), (11, 9, 28.75, '2024-10-27'), (12, 9, 14.37, '2025-11-19'),
    (13, 10, 13.16, '2025-03-15'), (14, 10, 39.08, '2025-03-07'), (15, 11, 35.14, '2025-12-05'),
    (16, 12, 28.33, '2024-02-23'), (17, 13, 11.65, '2025-08-02'), (18, 13, 5.32, '2024-11-12'),
    (19, 13, 6.63, '2025-09-06'), (20, 14, 35.23, '2024-08-18'), (21, 14, 27.30, '2025-07-23'),
    (22, 15, 30.09, '2024-12-21'), (23, 16, 2.26, '2024-03-21'), (24, 17, 14.97, '2025-06-08'),
    (25, 17, 26.27, '2024-11-08'), (26, 18, 26.58, '2024-10-07'), (27, 18, 10.56, '2025-04-07'),
    (28, 19, 23.90, '2024-03-17'), (29, 19, 11.78, '2025-12-09'), (30, 20, 34.97, '2024-12-16'),
    (31, 20, 21.92, '2024-11-23'), (32, 20, 22.86, '2025-08-26'), (33, 21, 7.32, '2025-10-24'),
    (34, 22, 34.03, '2024-10-27'), (35, 22, 26.34, '2025-02-15'), (36, 22, 4.75, '2025-12-25'),
    (37, 23, 24.00, '2025-05-16'), (38, 23, 24.42, '2024-05-09'), (39, 24, 5.16, '2024-03-21'),
    (40, 25, 6.43, '2025-10-22'), (41, 25, 17.37, '2024-04-04'), (42, 25, 28.34, '2025-03-21'),
    (43, 26, 39.09, '2025-06-24'), (44, 26, 33.14, '2025-05-06'), (45, 26, 13.60, '2024-04-12'),
    (46, 27, 8.28, '2024-12-14'), (47, 27, 36.75, '2024-07-14'), (48, 27, 7.02, '2025-02-22'),
    (49, 28, 37.92, '2025-04-16'), (50, 28, 20.83, '2024-03-25'), (51, 29, 13.67, '2025-11-28'),
    (52, 29, 28.06, '2024-08-12'), (53, 29, 27.68, '2025-10-17'), (54, 30, 37.55, '2025-03-16'),
    (55, 31, 3.05, '2024-04-23'), (56, 31, 30.96, '2025-04-09'), (57, 31, 28.40, '2025-09-19'),
    (58, 32, 13.89, '2025-08-06'), (59, 32, 34.06, '2025-01-26'), (60, 32, 30.72, '2025-10-21'),
    (61, 33, 16.18, '2024-09-22'), (62, 33, 27.35, '2025-05-28'), (63, 33, 38.96, '2024-09-20'),
    (64, 34, 7.40, '2025-11-03'), (65, 35, 17.51, '2024-03-01'), (66, 36, 19.38, '2024-01-21'),
    (67, 36, 22.65, '2024-04-10'), (68, 36, 8.51, '2025-07-25'), (69, 37, 11.08, '2024-08-02'),
    (70, 37, 17.34, '2025-02-19'), (71, 38, 8.28, '2024-01-15'), (72, 39, 37.66, '2024-08-22'),
    (73, 39, 14.76, '2024-04-22'), (74, 39, 29.41, '2025-02-23'), (75, 40, 31.91, '2024-09-21'),
    (76, 40, 19.05, '2024-09-24'), (77, 41, 1.59, '2024-02-22'), (78, 42, 7.34, '2025-06-11'),
    (79, 42, 33.99, '2024-07-01'), (80, 43, 21.59, '2025-05-25'), (81, 43, 6.90, '2024-02-01'),
    (82, 44, 31.07, '2024-12-11'), (83, 44, 28.74, '2025-05-04'), (84, 44, 9.31, '2024-09-06'),
    (85, 45, 32.27, '2024-07-15'), (86, 46, 34.64, '2024-01-11'), (87, 46, 12.40, '2025-12-05'),
    (88, 46, 22.91, '2025-07-02'), (89, 47, 10.06, '2024-12-11'), (90, 47, 30.10, '2025-10-12'),
    (91, 48, 31.67, '2024-05-12'), (92, 48, 35.90, '2025-08-18'), (93, 48, 35.64, '2025-04-09'),
    (94, 49, 20.95, '2025-11-14'), (95, 49, 8.53, '2024-07-22'), (96, 50, 27.92, '2024-12-08'),
    (97, 50, 15.22, '2025-11-04'), (98, 50, 31.76, '2025-07-25'), (99, 51, 25.84, '2024-03-15'),
    (100, 51, 34.98, '2024-07-06'), (101, 52, 20.05, '2025-06-27'), (102, 52, 11.41, '2025-01-08'),
    (103, 53, 27.44, '2025-01-13'), (104, 53, 38.86, '2024-10-12'), (105, 53, 9.18, '2025-06-06'),
    (106, 54, 18.89, '2025-09-12'), (107, 55, 22.59, '2024-02-12'), (108, 55, 34.64, '2025-10-02'),
    (109, 56, 29.39, '2024-07-13'), (110, 56, 33.83, '2024-05-03'), (111, 57, 17.21, '2024-06-11'),
    (112, 58, 39.80, '2024-11-06'), (113, 58, 38.47, '2025-06-01'), (114, 58, 36.65, '2025-05-15'),
    (115, 59, 18.86, '2024-08-24'), (116, 59, 2.70, '2025-09-17'), (117, 59, 14.25, '2024-02-02'),
    (118, 60, 23.51, '2025-10-28'), (119, 60, 12.64, '2024-08-03'), (120, 61, 10.52, '2025-03-16'),
    (121, 62, 2.85, '2024-04-05'), (122, 63, 12.66, '2024-06-18'), (123, 64, 13.17, '2025-05-19'),
    (124, 65, 19.12, '2024-04-24'), (125, 65, 31.18, '2025-04-01'), (126, 66, 32.78, '2025-09-04'),
    (127, 67, 34.37, '2024-10-11'), (128, 67, 15.59, '2025-07-07'), (129, 67, 26.92, '2024-09-18'),
    (130, 68, 18.67, '2025-11-24'), (131, 68, 24.96, '2025-12-06'), (132, 69, 30.13, '2025-04-21'),
    (133, 70, 27.78, '2025-04-28'), (134, 71, 24.92, '2024-01-26'), (135, 71, 25.75, '2024-08-05'),
    (136, 72, 37.13, '2024-09-01'), (137, 73, 19.72, '2025-08-07'), (138, 74, 13.08, '2025-12-03'),
    (139, 74, 19.32, '2025-04-10'), (140, 74, 2.83, '2025-07-09'), (141, 75, 14.79, '2025-12-26'),
    (142, 76, 27.33, '2025-02-26'), (143, 76, 38.51, '2025-02-21'), (144, 76, 5.06, '2024-09-25'),
    (145, 77, 16.67, '2025-05-10'), (146, 77, 18.20, '2025-04-09'), (147, 78, 8.36, '2025-09-15'),
    (148, 78, 38.38, '2025-08-01'), (149, 79, 12.07, '2025-01-24'), (150, 79, 25.17, '2025-04-16'),
    (151, 80, 10.82, '2025-07-02');

-- ============================================
-- CONSULTA 1: CTE simple + CASE WHEN de clasificación
-- Clasifica cada lote según su precio en 3 bandas
-- ============================================

WITH lotes_con_actividad AS (
    SELECT
        i.id,
        i.name,
        i.price,
        i.category,
        COUNT(t.id) AS total_transactions
    FROM lotes_venta i
    LEFT JOIN ventas t ON t.item_id = i.id
    GROUP BY i.id, i.name, i.price, i.category
)
SELECT
    name,
    price,
    total_transactions,
    CASE
        WHEN price >= 200 THEN 'Premium'
        WHEN price >= 50  THEN 'Estándar'
        ELSE                   'Económico'
    END AS price_band
FROM lotes_con_actividad
ORDER BY price DESC;

-- ============================================
-- CONSULTA 2: Dos CTEs encadenados
-- Primer CTE: total vendido por tipo de producto
-- Segundo CTE: tipos por encima del promedio
-- ============================================

WITH ventas_por_categoria AS (
    SELECT
        i.category,
        SUM(t.quantity) AS total_vendido
    FROM lotes_venta i
    INNER JOIN ventas t ON t.item_id = i.id
    GROUP BY i.category
),
categorias_top AS (
    SELECT category
    FROM ventas_por_categoria
    WHERE total_vendido > (SELECT AVG(total_vendido) FROM ventas_por_categoria)
)
SELECT
    vc.category,
    vc.total_vendido
FROM ventas_por_categoria vc
WHERE vc.category IN (SELECT category FROM categorias_top)
ORDER BY vc.total_vendido DESC;

-- ============================================
-- CONSULTA 3: CTE + COUNT condicional por banda
-- Por tipo de producto, cuántos lotes hay en cada banda de precio
-- ============================================

WITH clasificados AS (
    SELECT
        name,
        category,
        price,
        CASE
            WHEN price >= 200 THEN 'Premium'
            WHEN price >= 50  THEN 'Estándar'
            ELSE                   'Económico'
        END AS price_band
    FROM lotes_venta
)
SELECT
    category,
    COUNT(CASE WHEN price_band = 'Premium'   THEN 1 END) AS premium_count,
    COUNT(CASE WHEN price_band = 'Estándar'  THEN 1 END) AS estandar_count,
    COUNT(CASE WHEN price_band = 'Económico' THEN 1 END) AS economico_count
FROM clasificados
GROUP BY category
ORDER BY category;
