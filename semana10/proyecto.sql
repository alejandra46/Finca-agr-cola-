-- ============================================
-- PROYECTO SEMANAL: SELF JOIN en tu dominio
-- Semana 10 — CROSS JOIN y SELF JOIN
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- Jerarquía: taxonomía de cultivos sembrados en la hacienda
--   Nivel 1 (raíz) -> grupo de cultivo  (ej. Cereales, Hortalizas)
--   Nivel 2        -> cultivo concreto  (ej. Maiz, Tomate)
--   Nivel 3 (hoja) -> variedad sembrada (ej. Maiz Serrano, Tomate Cherry)

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS categorias_cultivo;

CREATE TABLE categorias_cultivo (
    id        INTEGER PRIMARY KEY,
    name      TEXT    NOT NULL UNIQUE,
    parent_id INTEGER REFERENCES categorias_cultivo (id)  -- auto-referencial
);

-- 80 categorías: 6 raíces, 15 de nivel 2, 59 hojas de nivel 3
INSERT INTO categorias_cultivo (id, name, parent_id) VALUES
    (1, 'Cereales', NULL),
    (2, 'Leguminosas', NULL),
    (3, 'Tuberculos', NULL),
    (4, 'Hortalizas', NULL),
    (5, 'Frutales', NULL),
    (6, 'Cultivos Industriales', NULL),
    (7, 'Maiz', 1),
    (8, 'Arroz', 1),
    (9, 'Sorgo', 1),
    (10, 'Frijol', 2),
    (11, 'Arveja', 2),
    (12, 'Papa', 3),
    (13, 'Yuca', 3),
    (14, 'Tomate', 4),
    (15, 'Cebolla', 4),
    (16, 'Zanahoria', 4),
    (17, 'Aguacate', 5),
    (18, 'Citricos', 5),
    (19, 'Platano', 5),
    (20, 'Cafe', 6),
    (21, 'Cana de Azucar', 6),
    (22, 'Sorgo Organico', 9),
    (23, 'Tomate Semilla certificada', 14),
    (24, 'Citricos Gigante', 18),
    (25, 'Citricos Amarillo', 18),
    (26, 'Yuca Tardio', 13),
    (27, 'Citricos Alto rendimiento', 18),
    (28, 'Cana de Azucar Blanco', 21),
    (29, 'Frijol Exportacion', 10),
    (30, 'Maiz Serrano', 7),
    (31, 'Platano Resistente a sequia', 19),
    (32, 'Cafe Variedad local', 20),
    (33, 'Cebolla Tradicional', 15),
    (34, 'Tomate Enano', 14),
    (35, 'Citricos Riñon', 18),
    (36, 'Platano Costeño', 19),
    (37, 'Platano Criollo', 19),
    (38, 'Frijol Consumo local', 10),
    (39, 'Cebolla Mejorado', 15),
    (40, 'Sorgo Precoz', 9),
    (41, 'Cana de Azucar Injerto', 21),
    (42, 'Citricos Morado', 18),
    (43, 'Citricos Cherry', 18),
    (44, 'Arroz De invierno', 8),
    (45, 'Arveja Hibrido', 11),
    (46, 'Sorgo Doble proposito', 9),
    (47, 'Arveja Temprano', 11),
    (48, 'Arroz De verano', 8),
    (49, 'Maiz Andino', 7),
    (50, 'Papa Organico 2', 12),
    (51, 'Cafe Semilla certificada 2', 20),
    (52, 'Maiz Gigante 2', 7),
    (53, 'Aguacate Amarillo 2', 17),
    (54, 'Cafe Tardio 2', 20),
    (55, 'Arveja Alto rendimiento 2', 11),
    (56, 'Arveja Blanco 2', 11),
    (57, 'Cebolla Exportacion 2', 15),
    (58, 'Platano Serrano 2', 19),
    (59, 'Platano Resistente a sequia 2', 19),
    (60, 'Cebolla Variedad local 2', 15),
    (61, 'Arroz Tradicional 2', 8),
    (62, 'Frijol Enano 2', 10),
    (63, 'Cana de Azucar Riñon 2', 21),
    (64, 'Arveja Costeño 2', 11),
    (65, 'Yuca Criollo 2', 13),
    (66, 'Papa Consumo local 2', 12),
    (67, 'Aguacate Mejorado 2', 17),
    (68, 'Frijol Precoz 2', 10),
    (69, 'Frijol Injerto 2', 10),
    (70, 'Papa Morado 2', 12),
    (71, 'Zanahoria Cherry 2', 16),
    (72, 'Tomate De invierno 2', 14),
    (73, 'Cana de Azucar Hibrido 2', 21),
    (74, 'Cafe Doble proposito 2', 20),
    (75, 'Arroz Temprano 2', 8),
    (76, 'Arveja De verano 2', 11),
    (77, 'Yuca Andino 2', 13),
    (78, 'Tomate Organico 3', 14),
    (79, 'Papa Semilla certificada 3', 12),
    (80, 'Tomate Gigante 3', 14);

-- ============================================
-- CONSULTA 1: SELF JOIN básico (INNER JOIN)
-- Muestra la categoría y su categoría padre. Excluye raíces.
-- ============================================

SELECT
    child.name  AS categoria,
    parent.name AS categoria_padre
FROM categorias_cultivo child
INNER JOIN categorias_cultivo parent ON child.parent_id = parent.id;

-- ============================================
-- CONSULTA 2: Incluir la raíz con LEFT JOIN
-- Usa COALESCE para etiquetar la raíz
-- ============================================

SELECT
    child.name                          AS categoria,
    COALESCE(parent.name, 'Grupo raíz') AS categoria_padre
FROM categorias_cultivo child
LEFT JOIN categorias_cultivo parent ON child.parent_id = parent.id
ORDER BY categoria_padre, categoria;

-- ============================================
-- CONSULTA 3: Contar hijos por padre
-- ============================================

SELECT
    parent.name       AS categoria_padre,
    COUNT(child.id)   AS total_subcategorias
FROM categorias_cultivo parent
LEFT JOIN categorias_cultivo child ON child.parent_id = parent.id
GROUP BY parent.id, parent.name
HAVING COUNT(child.id) > 0
ORDER BY total_subcategorias DESC;

-- ============================================
-- CONSULTA 4: Tres niveles jerárquicos
-- variedad → cultivo → grupo de cultivo
-- ============================================

SELECT
    child.name       AS variedad,
    parent.name      AS cultivo,
    grandparent.name AS grupo_cultivo
FROM categorias_cultivo child
LEFT JOIN categorias_cultivo parent      ON child.parent_id  = parent.id
LEFT JOIN categorias_cultivo grandparent ON parent.parent_id = grandparent.id
ORDER BY grupo_cultivo, cultivo, variedad;
