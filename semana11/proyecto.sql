-- ============================================
-- PROYECTO SEMANAL: Subqueries en tu dominio
-- Semana 11 — Subqueries (escalar, IN, EXISTS, FROM)
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- main_items    -> parcelas            (lotes de tierra, value = área en hectáreas, category = tipo de suelo)
-- child_records -> cosechas_registro   (kilos cosechados en cada lote)

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS cosechas_registro;
DROP TABLE IF EXISTS parcelas;

CREATE TABLE parcelas (
    id       INTEGER PRIMARY KEY,
    name     TEXT    NOT NULL,
    value    REAL    NOT NULL CHECK (value > 0),  -- área en hectáreas
    category TEXT    NOT NULL                      -- tipo de suelo
);

CREATE TABLE cosechas_registro (
    id       INTEGER PRIMARY KEY,
    item_id  INTEGER NOT NULL REFERENCES parcelas (id),
    quantity REAL    NOT NULL DEFAULT 1  -- kg cosechados en ese registro
);

-- ============================================
-- DATOS DE PRUEBA
-- ============================================

-- 80 parcelas de la hacienda
INSERT INTO parcelas (id, name, value, category) VALUES
    (1, 'Lote El Roble #1', 18.14, 'arcilloso'),
    (2, 'Lote El Rincon #2', 2.46, 'franco_arcilloso'),
    (3, 'Lote El Rincon #3', 13.66, 'arcilloso'),
    (4, 'Lote La Vega #4', 14.69, 'franco_arcilloso'),
    (5, 'Lote La Vega #5', 12.97, 'arcilloso'),
    (6, 'Lote La Vega #6', 10.14, 'franco_arcilloso'),
    (7, 'Lote El Guayabo #7', 21.67, 'franco_arcilloso'),
    (8, 'Lote El Rincon #8', 7.40, 'arcilloso'),
    (9, 'Lote El Cedro #9', 21.12, 'limoso'),
    (10, 'Lote El Guayabo #10', 13.95, 'limoso'),
    (11, 'Lote El Naranjal #11', 6.25, 'franco'),
    (12, 'Lote Buena Vista #12', 7.85, 'franco'),
    (13, 'Lote La Esperanza #13', 21.64, 'franco'),
    (14, 'Lote El Cedro #14', 8.11, 'arenoso'),
    (15, 'Lote Alto Verde #15', 7.39, 'franco'),
    (16, 'Lote El Naranjal #16', 24.37, 'arenoso'),
    (17, 'Lote El Trebol #17', 23.83, 'limoso'),
    (18, 'Lote San Isidro #18', 15.97, 'arcilloso'),
    (19, 'Lote El Rincon #19', 20.89, 'arcilloso'),
    (20, 'Lote San Isidro #20', 21.95, 'franco_arcilloso'),
    (21, 'Lote El Trebol #21', 12.95, 'franco'),
    (22, 'Lote Buena Vista #22', 24.68, 'franco_arcilloso'),
    (23, 'Lote El Mango #23', 24.86, 'franco_arcilloso'),
    (24, 'Lote La Loma #24', 5.09, 'arcilloso'),
    (25, 'Lote Las Brisas #25', 2.02, 'arenoso'),
    (26, 'Lote La Vega #26', 15.44, 'franco_arcilloso'),
    (27, 'Lote El Cedro #27', 15.90, 'limoso'),
    (28, 'Lote La Esperanza #28', 2.72, 'limoso'),
    (29, 'Lote La Loma #29', 13.09, 'franco'),
    (30, 'Lote La Cascada #30', 19.24, 'franco'),
    (31, 'Lote El Cedro #31', 15.77, 'arcilloso'),
    (32, 'Lote El Cedro #32', 15.21, 'franco_arcilloso'),
    (33, 'Lote Alto Verde #33', 2.03, 'franco'),
    (34, 'Lote Las Brisas #34', 10.97, 'arcilloso'),
    (35, 'Lote El Cedro #35', 11.74, 'arcilloso'),
    (36, 'Lote La Loma #36', 6.45, 'limoso'),
    (37, 'Lote La Cascada #37', 17.92, 'arenoso'),
    (38, 'Lote El Guayabo #38', 9.19, 'arcilloso'),
    (39, 'Lote El Guayabo #39', 5.80, 'arcilloso'),
    (40, 'Lote San Isidro #40', 2.37, 'arenoso'),
    (41, 'Lote El Guayabo #41', 10.42, 'arcilloso'),
    (42, 'Lote El Trebol #42', 5.18, 'arcilloso'),
    (43, 'Lote El Rincon #43', 7.77, 'arcilloso'),
    (44, 'Lote La Loma #44', 23.92, 'arcilloso'),
    (45, 'Lote La Cascada #45', 24.51, 'arcilloso'),
    (46, 'Lote El Cedro #46', 2.96, 'arenoso'),
    (47, 'Lote La Cascada #47', 7.02, 'franco'),
    (48, 'Lote La Loma #48', 14.32, 'franco'),
    (49, 'Lote El Trebol #49', 17.63, 'arcilloso'),
    (50, 'Lote El Rincon #50', 24.45, 'franco_arcilloso'),
    (51, 'Lote Buena Vista #51', 11.82, 'limoso'),
    (52, 'Lote Alto Verde #52', 22.40, 'arenoso'),
    (53, 'Lote El Naranjal #53', 22.35, 'limoso'),
    (54, 'Lote Las Brisas #54', 24.47, 'arcilloso'),
    (55, 'Lote El Cedro #55', 23.48, 'franco_arcilloso'),
    (56, 'Lote La Vega #56', 20.14, 'limoso'),
    (57, 'Lote El Roble #57', 5.24, 'franco'),
    (58, 'Lote Alto Verde #58', 3.57, 'franco_arcilloso'),
    (59, 'Lote Buena Vista #59', 13.79, 'franco'),
    (60, 'Lote La Cascada #60', 8.19, 'limoso'),
    (61, 'Lote El Trebol #61', 13.80, 'franco_arcilloso'),
    (62, 'Lote El Rincon #62', 23.14, 'arenoso'),
    (63, 'Lote El Naranjal #63', 9.10, 'franco'),
    (64, 'Lote San Isidro #64', 12.33, 'franco_arcilloso'),
    (65, 'Lote La Esperanza #65', 4.92, 'arcilloso'),
    (66, 'Lote Buena Vista #66', 6.63, 'franco'),
    (67, 'Lote La Vega #67', 19.87, 'arenoso'),
    (68, 'Lote El Trebol #68', 13.02, 'franco'),
    (69, 'Lote El Guayabo #69', 10.42, 'limoso'),
    (70, 'Lote Las Brisas #70', 24.95, 'franco_arcilloso'),
    (71, 'Lote Las Brisas #71', 9.36, 'limoso'),
    (72, 'Lote San Isidro #72', 6.62, 'arenoso'),
    (73, 'Lote Alto Verde #73', 15.29, 'franco'),
    (74, 'Lote La Loma #74', 1.93, 'franco_arcilloso'),
    (75, 'Lote La Cascada #75', 15.05, 'franco_arcilloso'),
    (76, 'Lote La Cascada #76', 22.66, 'franco_arcilloso'),
    (77, 'Lote El Naranjal #77', 13.10, 'arcilloso'),
    (78, 'Lote La Cabana #78', 23.61, 'arenoso'),
    (79, 'Lote El Roble #79', 14.57, 'franco_arcilloso'),
    (80, 'Lote El Trebol #80', 22.27, 'limoso');

-- 160 registros de cosecha repartidos en 66 de las 80 parcelas
-- (14 parcelas en descanso, sin ningún registro)
INSERT INTO cosechas_registro (id, item_id, quantity) VALUES
    (1, 46, 1316.18), (2, 46, 941.14), (3, 46, 2047.12), (4, 46, 731.77),
    (5, 53, 1281.68), (6, 53, 1140.82), (7, 53, 496.65), (8, 53, 871.00),
    (9, 47, 110.42), (10, 47, 1392.21), (11, 47, 1339.64), (12, 28, 802.34),
    (13, 28, 2112.50), (14, 23, 627.28), (15, 21, 1112.08), (16, 19, 1116.13),
    (17, 19, 1261.07), (18, 19, 1938.97), (19, 19, 851.30), (20, 72, 172.68),
    (21, 20, 972.19), (22, 51, 792.47), (23, 51, 158.06), (24, 73, 1073.14),
    (25, 73, 1504.55), (26, 73, 1844.65), (27, 29, 923.07), (28, 29, 811.95),
    (29, 29, 667.29), (30, 29, 1296.87), (31, 38, 1974.08), (32, 38, 1696.37),
    (33, 38, 1897.56), (34, 38, 1927.06), (35, 16, 1253.60), (36, 71, 711.58),
    (37, 35, 131.11), (38, 35, 2137.55), (39, 35, 2025.50), (40, 35, 268.55),
    (41, 77, 1732.85), (42, 13, 2064.12), (43, 13, 1992.09), (44, 13, 1039.84),
    (45, 13, 88.58), (46, 55, 570.25), (47, 55, 458.16), (48, 55, 2178.31),
    (49, 70, 1827.23), (50, 70, 1688.73), (51, 70, 559.51), (52, 70, 1055.73),
    (53, 4, 1026.41), (54, 4, 881.71), (55, 61, 52.87), (56, 61, 2153.74),
    (57, 61, 1530.40), (58, 60, 819.78), (59, 60, 1223.83), (60, 34, 984.15),
    (61, 34, 2149.24), (62, 34, 451.26), (63, 34, 1518.44), (64, 40, 566.54),
    (65, 56, 1122.89), (66, 56, 292.77), (67, 24, 431.40), (68, 24, 647.88),
    (69, 24, 1777.45), (70, 24, 885.46), (71, 39, 2081.20), (72, 39, 1734.21),
    (73, 39, 1667.52), (74, 39, 119.15), (75, 2, 1864.73), (76, 2, 538.96),
    (77, 2, 101.05), (78, 2, 1872.51), (79, 41, 430.67), (80, 41, 839.99),
    (81, 41, 1288.74), (82, 41, 265.60), (83, 64, 518.46), (84, 64, 1776.50),
    (85, 64, 2002.45), (86, 64, 157.32), (87, 14, 1435.73), (88, 14, 460.95),
    (89, 14, 923.15), (90, 78, 385.32), (91, 63, 2027.44), (92, 6, 1029.62),
    (93, 52, 810.59), (94, 5, 1454.16), (95, 5, 1724.67), (96, 43, 1801.00),
    (97, 74, 1211.09), (98, 27, 313.79), (99, 27, 1562.92), (100, 27, 1697.76),
    (101, 27, 388.66), (102, 10, 1643.13), (103, 10, 1359.58), (104, 7, 1806.90),
    (105, 36, 820.96), (106, 37, 306.63), (107, 37, 2144.49), (108, 37, 1388.28),
    (109, 37, 1628.84), (110, 69, 2066.15), (111, 69, 1895.20), (112, 69, 1161.48),
    (113, 69, 1113.18), (114, 67, 130.68), (115, 22, 610.08), (116, 22, 306.35),
    (117, 22, 1841.50), (118, 30, 670.48), (119, 30, 559.45), (120, 30, 2098.74),
    (121, 33, 1674.36), (122, 80, 1328.25), (123, 44, 532.23), (124, 45, 1534.68),
    (125, 45, 570.56), (126, 45, 723.14), (127, 1, 742.91), (128, 1, 95.38),
    (129, 1, 1865.56), (130, 65, 1030.54), (131, 54, 101.56), (132, 54, 895.26),
    (133, 54, 222.68), (134, 62, 2046.72), (135, 62, 691.50), (136, 62, 256.65),
    (137, 12, 1930.47), (138, 12, 2094.11), (139, 18, 1108.97), (140, 18, 1134.98),
    (141, 18, 1560.33), (142, 18, 637.47), (143, 25, 193.57), (144, 25, 857.85),
    (145, 76, 1460.34), (146, 76, 1230.90), (147, 9, 193.14), (148, 9, 1027.66),
    (149, 9, 884.03), (150, 57, 1436.87), (151, 57, 669.07), (152, 57, 1760.35),
    (153, 32, 2191.58), (154, 32, 383.90), (155, 48, 1757.15), (156, 48, 611.83),
    (157, 15, 430.94), (158, 11, 1067.75), (159, 11, 1128.19), (160, 11, 344.80);

-- ============================================
-- CONSULTA 1: Subquery escalar en WHERE
-- Parcelas cuya área supera el promedio de su tipo de suelo
-- ============================================

SELECT
    name,
    value,
    category
FROM parcelas m
WHERE value > (
    SELECT AVG(m2.value)
    FROM parcelas m2
    WHERE m2.category = m.category
)
ORDER BY category, value DESC;

-- ============================================
-- CONSULTA 2: Subquery escalar en SELECT
-- Muestra el área promedio global junto a cada parcela
-- ============================================

SELECT
    name,
    value,
    ROUND((SELECT AVG(value) FROM parcelas), 2) AS overall_avg
FROM parcelas
ORDER BY value DESC;

-- ============================================
-- CONSULTA 3: NOT EXISTS — parcelas sin cosecha registrada
-- ============================================

SELECT
    name AS parcela_sin_actividad
FROM parcelas m
WHERE NOT EXISTS (
    SELECT 1
    FROM cosechas_registro cr
    WHERE cr.item_id = m.id
);

-- ============================================
-- CONSULTA 4: Tabla derivada en FROM
-- Tipos de suelo con más de 1500 kg cosechados en total
-- ============================================

SELECT
    cat_stats.category,
    cat_stats.total_records
FROM (
    SELECT
        mi.category,
        COALESCE(SUM(cr.quantity), 0) AS total_records
    FROM parcelas  mi
    LEFT JOIN cosechas_registro cr ON cr.item_id = mi.id
    GROUP BY mi.category
) AS cat_stats
WHERE cat_stats.total_records > 1500
ORDER BY cat_stats.total_records DESC;
