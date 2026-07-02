-- ============================================
-- PROYECTO SEMANAL: Transacciones y ACID
-- Semana 17 — Control de integridad de datos
-- Motor: PostgreSQL 16
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- entities -> insumos             (inventario de insumos de la hacienda)
-- items    -> movimientos_insumo  (entradas y salidas de bodega)
-- Invariante de negocio: el stock de un insumo NUNCA puede quedar
-- negativo (CHECK quantity >= 0). Una salida que supere el stock
-- disponible debe revertirse.

DROP TABLE IF EXISTS transactions_log;
DROP TABLE IF EXISTS movimientos_insumo;
DROP TABLE IF EXISTS insumos;

-- Entidad principal: inventario de insumos (por lote)
CREATE TABLE insumos (
    id          SERIAL          PRIMARY KEY,
    name        TEXT            NOT NULL,
    quantity    NUMERIC(12, 2)  NOT NULL DEFAULT 0
                                CHECK (quantity >= 0),
    is_active   BOOLEAN         NOT NULL DEFAULT TRUE
);

-- Entidad secundaria: movimientos de entrada/salida de bodega
CREATE TABLE movimientos_insumo (
    id           SERIAL         PRIMARY KEY,
    insumo_id    INT            NOT NULL REFERENCES insumos (id),
    description  TEXT           NOT NULL,
    amount       NUMERIC(12, 2) NOT NULL,  -- positivo = entrada, negativo = salida
    created_at   TIMESTAMP      NOT NULL DEFAULT NOW()
);

-- Log de auditoría
CREATE TABLE transactions_log (
    id          SERIAL    PRIMARY KEY,
    action      TEXT      NOT NULL,
    detail      TEXT,
    executed_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- 200 insumos en inventario (semillas, fertilizantes, alimento animal,
-- medicamentos veterinarios, herramientas, combustible y repuestos)
INSERT INTO insumos (name, quantity) VALUES
    ('Melaza - Lote 2022-02 #1', 76.40), ('Sal mineralizada - Lote 2023-03 #2', 331.69),
    ('Semilla de maiz - Lote 2024-04 #3', 72.97), ('Antiparasitario - Lote 2025-05 #4', 437.35),
    ('Sal mineralizada - Lote 2021-06 #5', 425.25), ('Pala - Lote 2022-07 #6', 437.33),
    ('Concentrado bovino - Lote 2023-08 #7', 73.09), ('Melaza - Lote 2024-09 #8', 291.62),
    ('Alambre de puas - Lote 2025-10 #9', 146.86), ('Azadon - Lote 2021-11 #10', 49.59),
    ('Machete - Lote 2022-12 #11', 409.20), ('Correa de tractor - Lote 2023-01 #12', 286.97),
    ('Urea - Lote 2024-02 #13', 188.59), ('Pala - Lote 2025-03 #14', 87.39),
    ('Fosfato triple - Lote 2021-04 #15', 44.62), ('Antibiotico veterinario - Lote 2022-05 #16', 78.42),
    ('Semilla de arroz - Lote 2023-06 #17', 323.35), ('Bujia - Lote 2024-07 #18', 71.89),
    ('Manguera de riego - Lote 2025-08 #19', 480.96), ('Concentrado porcino - Lote 2021-09 #20', 367.80),
    ('Correa de tractor - Lote 2022-10 #21', 26.99), ('Semilla de frijol - Lote 2023-11 #22', 477.63),
    ('Urea - Lote 2024-12 #23', 76.35), ('Cal agricola - Lote 2025-01 #24', 280.98),
    ('Semilla de maiz - Lote 2021-02 #25', 329.23), ('Correa de tractor - Lote 2022-03 #26', 464.83),
    ('Concentrado bovino - Lote 2023-04 #27', 452.25), ('Bujia - Lote 2024-05 #28', 187.92),
    ('Melaza - Lote 2025-06 #29', 175.42), ('Vitaminas inyectables - Lote 2021-07 #30', 142.87),
    ('Melaza - Lote 2022-08 #31', 245.85), ('Semilla de frijol - Lote 2023-09 #32', 317.66),
    ('Concentrado porcino - Lote 2024-10 #33', 307.58), ('Semilla de arroz - Lote 2025-11 #34', 51.90),
    ('Cal agricola - Lote 2021-12 #35', 177.62), ('Antibiotico veterinario - Lote 2022-01 #36', 247.07),
    ('Pala - Lote 2023-02 #37', 113.39), ('Bateria - Lote 2024-03 #38', 123.15),
    ('Fertilizante organico - Lote 2025-04 #39', 101.76), ('Vacuna aftosa - Lote 2021-05 #40', 496.36),
    ('Urea - Lote 2022-06 #41', 437.78), ('Pala - Lote 2023-07 #42', 85.42),
    ('Fosfato triple - Lote 2024-08 #43', 139.76), ('Heno - Lote 2025-09 #44', 389.98),
    ('Filtro de aceite - Lote 2021-10 #45', 368.88), ('Antibiotico veterinario - Lote 2022-11 #46', 358.97),
    ('Alambre de puas - Lote 2023-12 #47', 209.38), ('Bujia - Lote 2024-01 #48', 266.95),
    ('Heno - Lote 2025-02 #49', 292.11), ('Semilla de cebolla - Lote 2021-03 #50', 275.20),
    ('Machete - Lote 2022-04 #51', 414.63), ('Semilla de arroz - Lote 2023-05 #52', 420.33),
    ('Alambre de puas - Lote 2024-06 #53', 32.84), ('Manguera de riego - Lote 2025-07 #54', 342.73),
    ('Melaza - Lote 2021-08 #55', 286.92), ('Azadon - Lote 2022-09 #56', 59.66),
    ('Gasolina - Lote 2023-10 #57', 255.65), ('Aceite de motor - Lote 2024-11 #58', 151.26),
    ('Bujia - Lote 2025-12 #59', 116.02), ('Semilla de frijol - Lote 2021-01 #60', 396.90),
    ('Urea - Lote 2022-02 #61', 312.96), ('Pala - Lote 2023-03 #62', 257.25),
    ('Bateria - Lote 2024-04 #63', 112.43), ('Antiparasitario - Lote 2025-05 #64', 153.17),
    ('Semilla de maiz - Lote 2021-06 #65', 411.12), ('Sal mineralizada - Lote 2022-07 #66', 214.72),
    ('Vitaminas inyectables - Lote 2023-08 #67', 37.86), ('Bateria - Lote 2024-09 #68', 22.19),
    ('Bujia - Lote 2025-10 #69', 315.05), ('Semilla de frijol - Lote 2021-11 #70', 425.39),
    ('Aceite de motor - Lote 2022-12 #71', 316.55), ('Sal mineralizada - Lote 2023-01 #72', 10.96),
    ('Fosfato triple - Lote 2024-02 #73', 159.17), ('Semilla de frijol - Lote 2025-03 #74', 466.77),
    ('Manguera de riego - Lote 2021-04 #75', 284.16), ('Fertilizante NPK 15-15-15 - Lote 2022-05 #76', 189.79),
    ('Heno - Lote 2023-06 #77', 473.91), ('Semilla de cebolla - Lote 2024-07 #78', 337.47),
    ('Heno - Lote 2025-08 #79', 201.03), ('Diesel - Lote 2021-09 #80', 435.21),
    ('Correa de tractor - Lote 2022-10 #81', 490.94), ('Semilla de frijol - Lote 2023-11 #82', 416.57),
    ('Sal mineralizada - Lote 2024-12 #83', 1.05), ('Melaza - Lote 2025-01 #84', 434.42),
    ('Urea - Lote 2021-02 #85', 381.85), ('Diesel - Lote 2022-03 #86', 413.51),
    ('Concentrado porcino - Lote 2023-04 #87', 419.08), ('Sal mineralizada - Lote 2024-05 #88', 72.45),
    ('Diesel - Lote 2025-06 #89', 349.85), ('Machete - Lote 2021-07 #90', 278.06),
    ('Semilla de tomate - Lote 2022-08 #91', 268.99), ('Cal agricola - Lote 2023-09 #92', 163.98),
    ('Manguera de riego - Lote 2024-10 #93', 27.87), ('Diesel - Lote 2025-11 #94', 298.17),
    ('Antibiotico veterinario - Lote 2021-12 #95', 441.27), ('Azadon - Lote 2022-01 #96', 170.20),
    ('Fertilizante NPK 15-15-15 - Lote 2023-02 #97', 0.01), ('Aceite de motor - Lote 2024-03 #98', 123.48),
    ('Fertilizante NPK 15-15-15 - Lote 2025-04 #99', 241.43), ('Bateria - Lote 2021-05 #100', 100.11),
    ('Semilla de maiz - Lote 2022-06 #101', 23.14), ('Aceite de motor - Lote 2023-07 #102', 426.20),
    ('Semilla de cebolla - Lote 2024-08 #103', 83.91), ('Melaza - Lote 2025-09 #104', 478.13),
    ('Manguera de riego - Lote 2021-10 #105', 495.41), ('Aceite de motor - Lote 2022-11 #106', 203.21),
    ('Antibiotico veterinario - Lote 2023-12 #107', 176.23), ('Heno - Lote 2024-01 #108', 292.88),
    ('Antiparasitario - Lote 2025-02 #109', 62.46), ('Diesel - Lote 2021-03 #110', 368.35),
    ('Manguera de riego - Lote 2022-04 #111', 106.26), ('Cal agricola - Lote 2023-05 #112', 177.92),
    ('Filtro de aceite - Lote 2024-06 #113', 156.94), ('Azadon - Lote 2025-07 #114', 297.41),
    ('Cal agricola - Lote 2021-08 #115', 75.51), ('Concentrado porcino - Lote 2022-09 #116', 334.60),
    ('Concentrado porcino - Lote 2023-10 #117', 482.29), ('Fertilizante organico - Lote 2024-11 #118', 267.46),
    ('Fertilizante NPK 15-15-15 - Lote 2025-12 #119', 9.31), ('Concentrado bovino - Lote 2021-01 #120', 399.15),
    ('Gasolina - Lote 2022-02 #121', 359.36), ('Azadon - Lote 2023-03 #122', 457.05),
    ('Melaza - Lote 2024-04 #123', 493.67), ('Gasolina - Lote 2025-05 #124', 443.00),
    ('Cal agricola - Lote 2021-06 #125', 103.85), ('Fosfato triple - Lote 2022-07 #126', 484.88),
    ('Diesel - Lote 2023-08 #127', 191.20), ('Bateria - Lote 2024-09 #128', 86.10),
    ('Filtro de aceite - Lote 2025-10 #129', 444.19), ('Cal agricola - Lote 2021-11 #130', 0.95),
    ('Concentrado porcino - Lote 2022-12 #131', 390.82), ('Antiparasitario - Lote 2023-01 #132', 275.70),
    ('Fertilizante NPK 15-15-15 - Lote 2024-02 #133', 23.35), ('Manguera de riego - Lote 2025-03 #134', 121.90),
    ('Antiparasitario - Lote 2021-04 #135', 405.26), ('Correa de tractor - Lote 2022-05 #136', 327.58),
    ('Machete - Lote 2023-06 #137', 263.61), ('Vitaminas inyectables - Lote 2024-07 #138', 226.96),
    ('Sal mineralizada - Lote 2025-08 #139', 484.23), ('Vacuna aftosa - Lote 2021-09 #140', 12.58),
    ('Gasolina - Lote 2022-10 #141', 313.36), ('Semilla de frijol - Lote 2023-11 #142', 215.20),
    ('Vacuna aftosa - Lote 2024-12 #143', 83.80), ('Alambre de puas - Lote 2025-01 #144', 143.33),
    ('Diesel - Lote 2021-02 #145', 352.42), ('Antibiotico veterinario - Lote 2022-03 #146', 484.12),
    ('Semilla de arroz - Lote 2023-04 #147', 450.07), ('Semilla de maiz - Lote 2024-05 #148', 96.15),
    ('Antiparasitario - Lote 2025-06 #149', 289.56), ('Concentrado porcino - Lote 2021-07 #150', 489.53),
    ('Correa de tractor - Lote 2022-08 #151', 499.05), ('Urea - Lote 2023-09 #152', 269.57),
    ('Filtro de aceite - Lote 2024-10 #153', 93.77), ('Machete - Lote 2025-11 #154', 399.74),
    ('Melaza - Lote 2021-12 #155', 280.12), ('Alambre de puas - Lote 2022-01 #156', 208.41),
    ('Semilla de maiz - Lote 2023-02 #157', 321.66), ('Fosfato triple - Lote 2024-03 #158', 245.61),
    ('Bateria - Lote 2025-04 #159', 334.74), ('Semilla de frijol - Lote 2021-05 #160', 69.46),
    ('Manguera de riego - Lote 2022-06 #161', 41.92), ('Cal agricola - Lote 2023-07 #162', 152.01),
    ('Machete - Lote 2024-08 #163', 36.80), ('Semilla de maiz - Lote 2025-09 #164', 436.06),
    ('Antibiotico veterinario - Lote 2021-10 #165', 153.99), ('Fertilizante organico - Lote 2022-11 #166', 7.23),
    ('Azadon - Lote 2023-12 #167', 185.97), ('Antibiotico veterinario - Lote 2024-01 #168', 326.41),
    ('Bujia - Lote 2025-02 #169', 344.03), ('Antiparasitario - Lote 2021-03 #170', 148.66),
    ('Semilla de cebolla - Lote 2022-04 #171', 78.57), ('Antibiotico veterinario - Lote 2023-05 #172', 469.41),
    ('Semilla de tomate - Lote 2024-06 #173', 88.49), ('Melaza - Lote 2025-07 #174', 89.63),
    ('Aceite de motor - Lote 2021-08 #175', 217.15), ('Semilla de cebolla - Lote 2022-09 #176', 52.62),
    ('Gasolina - Lote 2023-10 #177', 338.15), ('Semilla de arroz - Lote 2024-11 #178', 249.35),
    ('Machete - Lote 2025-12 #179', 24.92), ('Bateria - Lote 2021-01 #180', 334.42),
    ('Vacuna aftosa - Lote 2022-02 #181', 203.68), ('Semilla de frijol - Lote 2023-03 #182', 117.36),
    ('Bateria - Lote 2024-04 #183', 404.61), ('Fertilizante organico - Lote 2025-05 #184', 304.63),
    ('Heno - Lote 2021-06 #185', 23.72), ('Vitaminas inyectables - Lote 2022-07 #186', 36.36),
    ('Correa de tractor - Lote 2023-08 #187', 55.96), ('Vacuna aftosa - Lote 2024-09 #188', 134.79),
    ('Fertilizante organico - Lote 2025-10 #189', 130.93), ('Vitaminas inyectables - Lote 2021-11 #190', 387.85),
    ('Bateria - Lote 2022-12 #191', 172.17), ('Sal mineralizada - Lote 2023-01 #192', 223.00),
    ('Gasolina - Lote 2024-02 #193', 183.38), ('Semilla de tomate - Lote 2025-03 #194', 463.50),
    ('Semilla de cebolla - Lote 2021-04 #195', 360.12), ('Pala - Lote 2022-05 #196', 315.35),
    ('Bateria - Lote 2023-06 #197', 142.26), ('Bateria - Lote 2024-07 #198', 336.57),
    ('Aceite de motor - Lote 2025-08 #199', 369.38), ('Manguera de riego - Lote 2021-09 #200', 277.43);

INSERT INTO movimientos_insumo (insumo_id, description, amount) VALUES
    (1, 'Salida inicial para siembra', -20.00),
    (2, 'Entrada por compra a proveedor', 50.00);

-- ============================================================
-- REQUISITO 1: Transacción exitosa (modifica ambas tablas)
-- ============================================================
-- Llega un pedido de "Melaza - Lote 2022-02 #1" (id 1): entra
-- stock nuevo y se registra el movimiento de bodega.

BEGIN;
    UPDATE insumos
    SET    quantity = quantity + 100
    WHERE  id = 1;

    INSERT INTO movimientos_insumo (insumo_id, description, amount)
    VALUES (1, 'Entrada por compra a Agroinsumos del Valle', 100.00);

    INSERT INTO transactions_log (action, detail)
    VALUES ('COMMIT', 'Entrada de 100 unidades al insumo #1');
COMMIT;

-- Verificación: el stock del insumo #1 debe reflejar la entrada
SELECT id, name, quantity FROM insumos WHERE id = 1;

-- ============================================================
-- REQUISITO 2: Rollback explícito por regla de negocio
-- ============================================================
-- Se intenta despachar 999999 unidades de "Sal mineralizada #2"
-- (solo hay 381.69 disponibles tras el movimiento inicial).
-- El CHECK (quantity >= 0) rechaza el UPDATE porque el stock
-- no puede quedar negativo: se revierte con ROLLBACK.

BEGIN;
    -- Esta actualización viola el invariante de negocio (stock >= 0)
    -- y PostgreSQL la rechaza automáticamente por el CHECK constraint.
    UPDATE insumos
    SET    quantity = quantity - 999999
    WHERE  id = 2;
ROLLBACK;

-- Verificación: el stock del insumo #2 no debe haber cambiado
SELECT id, name, quantity FROM insumos WHERE id = 2;

-- ============================================================
-- REQUISITO 3: SAVEPOINT con rollback parcial
-- ============================================================
-- Se despachan insumos para dos labores en la misma transacción:
--   1. Salida válida de "Semilla de maiz #3" (se conserva)
--   2. Salida inválida de "Antiparasitario #4" que excede el stock
--      (se revierte solo esa parte con ROLLBACK TO SAVEPOINT)

BEGIN;
    -- Primera operación: salida válida, se conservará
    UPDATE insumos
    SET    quantity = quantity - 20
    WHERE  id = 3;

    INSERT INTO movimientos_insumo (insumo_id, description, amount)
    VALUES (3, 'Salida para siembra de maiz - Lote El Roble', -20.00);

    SAVEPOINT sp1;

    -- Segunda operación: excede el stock disponible, se revertirá
    UPDATE insumos
    SET    quantity = quantity - 999999
    WHERE  id = 4;

    ROLLBACK TO SAVEPOINT sp1;
COMMIT;

-- ============================================================
-- REQUISITO 4: Verificación final del estado completo
-- ============================================================

SELECT id, name, quantity, is_active
FROM   insumos
WHERE  id IN (1, 2, 3, 4)
ORDER BY id;

SELECT id, insumo_id, description, amount, created_at
FROM   movimientos_insumo
ORDER BY id;
