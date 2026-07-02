-- ============================================
-- PROYECTO INTEGRADOR: Etapa 0 — Capstone
-- Semana 08 — DDL + DML + SELECT completo
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- Cadena de relaciones: proveedores -> insumos -> compras

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS compras;
DROP TABLE IF EXISTS insumos;
DROP TABLE IF EXISTS proveedores;

-- ============================================
-- PARTE 1: ESQUEMA (DDL)
-- ============================================

-- Tabla de referencia: proveedores que abastecen la hacienda
CREATE TABLE proveedores (
    id   INTEGER PRIMARY KEY,
    name TEXT    NOT NULL UNIQUE
);

-- Tabla secundaria: catálogo de insumos, cada uno de un proveedor
CREATE TABLE insumos (
    id             INTEGER PRIMARY KEY,
    name           TEXT    NOT NULL,
    unidad_medida  TEXT    NOT NULL DEFAULT 'unidad',
    precio_unitario REAL   NOT NULL CHECK (precio_unitario > 0),
    proveedor_id   INTEGER NOT NULL
        REFERENCES proveedores (id) ON DELETE RESTRICT
);

-- Tabla principal: órdenes de compra de insumos
CREATE TABLE compras (
    id              INTEGER PRIMARY KEY,
    numero_orden    TEXT    UNIQUE,          -- código único de la orden
    fecha_entrega   TEXT,                    -- NULL si aún no ha llegado
    cantidad        INTEGER NOT NULL CHECK (cantidad > 0),
    esta_pagado     INTEGER NOT NULL DEFAULT 0,
    fecha_pedido    TEXT    NOT NULL,
    insumo_id       INTEGER NOT NULL
        REFERENCES insumos (id) ON DELETE RESTRICT
);

-- ============================================
-- PARTE 2: DATOS (DML)
-- ============================================

INSERT INTO proveedores (id, name) VALUES
    (1, 'Agroinsumos del Valle'),
    (2, 'Distribuidora Rural Andina'),
    (3, 'Cooperativa Agropecuaria Sur'),
    (4, 'Insumos y Semillas El Campo'),
    (5, 'Veterinaria y Agro San Marcos'),
    (6, 'Ferreteria Agricola Central');

INSERT INTO insumos (id, name, proveedor_id, unidad_medida, precio_unitario) VALUES
    (1, 'Semilla de maiz certificada', 1, 'kg', 3.20),
    (2, 'Fertilizante NPK 15-15-15', 2, 'saco', 45.50),
    (3, 'Alimento concentrado bovino', 5, 'saco', 38.00),
    (4, 'Vacuna aftosa', 5, 'dosis', 2.10),
    (5, 'Semilla de frijol', 1, 'kg', 4.75),
    (6, 'Herbicida glifosato', 3, 'litro', 12.30),
    (7, 'Fungicida cobre', 4, 'litro', 9.80),
    (8, 'Alambre de puas', 6, 'rollo', 55.00),
    (9, 'Sal mineralizada para ganado', 5, 'saco', 22.40),
    (10, 'Semilla de tomate hibrido', 4, 'sobre', 6.90);

-- 30 órdenes de compra, 9 sin fecha_entrega (pedidos aún en tránsito)
INSERT INTO compras (id, numero_orden, insumo_id, cantidad, fecha_pedido, fecha_entrega, esta_pagado) VALUES
    (1, 'OC-00001', 8, 156, '2024-08-15', NULL, 0),
    (2, 'OC-00002', 1, 131, '2024-10-07', NULL, 1),
    (3, 'OC-00003', 3, 146, '2025-07-06', '2025-07-12', 0),
    (4, 'OC-00004', 1, 48, '2024-08-19', '2024-09-06', 1),
    (5, 'OC-00005', 1, 181, '2024-12-08', '2024-12-11', 1),
    (6, 'OC-00006', 9, 169, '2024-10-09', '2024-10-22', 0),
    (7, 'OC-00007', 6, 77, '2025-01-21', '2025-02-01', 0),
    (8, 'OC-00008', 7, 189, '2025-10-14', '2025-10-15', 1),
    (9, 'OC-00009', 9, 81, '2025-06-22', NULL, 0),
    (10, 'OC-00010', 9, 119, '2025-02-17', '2025-02-18', 0),
    (11, 'OC-00011', 6, 78, '2025-09-17', '2025-09-21', 1),
    (12, 'OC-00012', 5, 119, '2024-02-13', '2024-02-14', 1),
    (13, 'OC-00013', 8, 20, '2025-01-16', '2025-02-03', 1),
    (14, 'OC-00014', 10, 76, '2024-06-21', '2024-06-28', 0),
    (15, 'OC-00015', 6, 84, '2024-02-17', '2024-02-27', 1),
    (16, 'OC-00016', 7, 5, '2025-03-23', NULL, 0),
    (17, 'OC-00017', 8, 50, '2025-02-13', '2025-02-27', 0),
    (18, 'OC-00018', 9, 15, '2025-06-23', '2025-07-10', 0),
    (19, 'OC-00019', 7, 141, '2024-11-24', NULL, 1),
    (20, 'OC-00020', 3, 56, '2024-02-06', '2024-02-07', 1),
    (21, 'OC-00021', 8, 150, '2025-03-13', '2025-03-19', 1),
    (22, 'OC-00022', 9, 27, '2024-01-18', NULL, 1),
    (23, 'OC-00023', 8, 169, '2025-01-22', '2025-01-26', 1),
    (24, 'OC-00024', 2, 88, '2025-01-19', NULL, 1),
    (25, 'OC-00025', 2, 172, '2025-03-25', '2025-04-03', 0),
    (26, 'OC-00026', 3, 191, '2025-11-27', '2025-12-04', 1),
    (27, 'OC-00027', 2, 60, '2025-03-03', '2025-03-14', 1),
    (28, 'OC-00028', 8, 21, '2025-12-23', '2025-12-26', 0),
    (29, 'OC-00029', 10, 14, '2025-08-11', NULL, 1),
    (30, 'OC-00030', 3, 175, '2025-05-25', NULL, 1);

-- ============================================
-- PARTE 3: REPORTES (SELECT)
-- ============================================

-- REPORTE 1: Totales globales
SELECT
    COUNT(*)          AS total_compras,
    SUM(cantidad)     AS unidades_totales,
    AVG(cantidad)     AS unidades_promedio
FROM compras;

-- REPORTE 2: Totales por insumo (GROUP BY)
SELECT
    insumo_id,
    COUNT(*)      AS total_ordenes,
    AVG(cantidad) AS cantidad_promedio
FROM   compras
GROUP BY insumo_id
ORDER BY total_ordenes DESC;

-- REPORTE 3: Insumos con más de 2 órdenes (HAVING)
SELECT
    insumo_id,
    COUNT(*) AS total_ordenes
FROM   compras
GROUP BY insumo_id
HAVING COUNT(*) > 2;

-- REPORTE 4: Órdenes pendientes de entrega (NULL + COALESCE)
SELECT
    numero_orden,
    COALESCE(fecha_entrega, 'Pendiente de entrega') AS estado_entrega
FROM   compras
WHERE  fecha_entrega IS NULL;

-- REPORTE 5: Búsqueda combinada
SELECT
    numero_orden,
    cantidad
FROM   compras
WHERE  cantidad BETWEEN 50 AND 150
  AND  esta_pagado = 1
ORDER BY cantidad DESC
LIMIT 5;
