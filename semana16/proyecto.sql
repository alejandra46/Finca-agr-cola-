-- ============================================
-- PROYECTO SEMANAL: Índices y Consultas Optimizadas
-- Semana 16 — Índices B-tree + Funciones integradas
-- PostgreSQL 16
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- categories -> productos   (bienes que comercializa la hacienda)
-- records    -> ventas      (ventas realizadas a distintos compradores)

DROP TABLE IF EXISTS ventas CASCADE;
DROP TABLE IF EXISTS productos CASCADE;

CREATE TABLE productos (
    id   SERIAL PRIMARY KEY,
    name TEXT   NOT NULL
);

CREATE TABLE ventas (
    id          SERIAL         PRIMARY KEY,
    name        TEXT           NOT NULL,   -- nombre del comprador
    description TEXT,
    producto_id INT            REFERENCES productos (id),
    price       NUMERIC(10, 2),
    created_at  DATE           NOT NULL DEFAULT CURRENT_DATE
);

INSERT INTO productos (name) VALUES
    ('Maiz'),
    ('Cafe'),
    ('Leche'),
    ('Ganado en pie'),
    ('Frijol'),
    ('Aguacate'),
    ('Platano'),
    ('Yuca');

-- 200 ventas registradas entre 2020 y 2025
INSERT INTO ventas (name, description, producto_id, price, created_at) VALUES
    ('Cooperativa Regional', 'Venta de leche al por mayor', 3, 3817.50, '2025-12-18'),
    ('Almacen Andina', 'Venta de ganado en pie al por mayor', 4, 636.04, '2024-08-09'),
    ('Central de Abastos Regional', 'Venta de maiz al por mayor', 1, 4216.93, '2021-04-09'),
    ('Almacen El Agricultor', 'Venta de platano al por mayor', 7, 4164.78, '2022-05-01'),
    ('Almacen Andina', 'Venta de leche al por mayor', 3, 593.40, '2025-01-02'),
    ('Almacen Nacional', 'Venta de yuca al por mayor', 8, 2832.00, '2020-08-19'),
    ('Mercado La Semilla', 'Venta de yuca al por mayor', 8, 662.61, '2025-01-24'),
    ('Distribuidora Nacional', 'Venta de aguacate al por mayor', 6, 4020.41, '2024-07-11'),
    ('Almacen La Cosecha', 'Venta de platano al por mayor', 7, 4108.01, '2021-04-01'),
    ('Almacen La Esperanza', 'Venta de maiz al por mayor', 1, 3253.29, '2025-09-23'),
    ('Central de Abastos El Progreso', 'Venta de aguacate al por mayor', 6, 2086.76, '2023-03-20'),
    ('Exportadora Andina', 'Venta de frijol al por mayor', 5, 303.70, '2023-04-09'),
    ('Central de Abastos San Jose', 'Venta de yuca al por mayor', 8, 4544.58, '2025-05-15'),
    ('Comercializadora La Union', 'Venta de yuca al por mayor', 8, 2084.69, '2025-10-03'),
    ('Exportadora El Agricultor', 'Venta de aguacate al por mayor', 6, 3007.72, '2023-12-14'),
    ('Supermercado San Jose', 'Venta de platano al por mayor', 7, 1244.45, '2024-11-28'),
    ('Distribuidora Del Norte', 'Venta de leche al por mayor', 3, 1215.40, '2020-08-26'),
    ('Distribuidora Del Valle', 'Venta de platano al por mayor', 7, 3804.21, '2020-05-06'),
    ('Almacen San Jose', 'Venta de frijol al por mayor', 5, 3126.28, '2020-12-07'),
    ('Central de Abastos La Union', 'Venta de leche al por mayor', 3, 4653.77, '2021-10-20'),
    ('Distribuidora Andina', 'Venta de ganado en pie al por mayor', 4, 5015.52, '2024-09-04'),
    ('Central de Abastos La Semilla', 'Venta de ganado en pie al por mayor', 4, 2557.21, '2020-07-13'),
    ('Distribuidora Regional', 'Venta de leche al por mayor', 3, 2710.99, '2024-07-15'),
    ('Comercializadora La Semilla', 'Venta de maiz al por mayor', 1, 2082.45, '2024-01-23'),
    ('Mercado El Progreso', 'Venta de platano al por mayor', 7, 661.95, '2020-07-22'),
    ('Cooperativa La Esperanza', 'Venta de frijol al por mayor', 5, 1059.42, '2020-01-05'),
    ('Comercializadora San Jose', 'Venta de frijol al por mayor', 5, 1025.63, '2020-11-25'),
    ('Cooperativa El Agricultor', 'Venta de aguacate al por mayor', 6, 375.05, '2023-10-04'),
    ('Mercado La Semilla', 'Venta de maiz al por mayor', 1, 2322.65, '2025-09-22'),
    ('Comercializadora El Progreso', 'Venta de leche al por mayor', 3, 155.09, '2021-07-24'),
    ('Distribuidora El Agricultor', 'Venta de frijol al por mayor', 5, 4394.25, '2020-08-13'),
    ('Supermercado Del Valle', 'Venta de cafe al por mayor', 2, 4592.10, '2021-12-04'),
    ('Mercado Regional', 'Venta de leche al por mayor', 3, 2664.76, '2024-10-03'),
    ('Central de Abastos La Esperanza', 'Venta de ganado en pie al por mayor', 4, 4397.93, '2024-11-28'),
    ('Distribuidora San Jose', 'Venta de ganado en pie al por mayor', 4, 860.30, '2023-06-10'),
    ('Almacen Nacional', 'Venta de maiz al por mayor', 1, 2191.38, '2022-09-03'),
    ('Almacen Del Valle', 'Venta de maiz al por mayor', 1, 838.92, '2021-05-17'),
    ('Cooperativa San Jose', 'Venta de ganado en pie al por mayor', 4, 731.42, '2021-01-17'),
    ('Distribuidora La Cosecha', 'Venta de leche al por mayor', 3, 2789.41, '2021-03-23'),
    ('Cooperativa Regional', 'Venta de leche al por mayor', 3, 1874.64, '2022-10-08'),
    ('Almacen Andina', 'Venta de aguacate al por mayor', 6, 3816.58, '2024-01-02'),
    ('Exportadora La Semilla', 'Venta de leche al por mayor', 3, 140.10, '2021-03-09'),
    ('Cooperativa Del Valle', 'Venta de aguacate al por mayor', 6, 1128.45, '2023-06-02'),
    ('Comercializadora La Union', 'Venta de frijol al por mayor', 5, 1313.70, '2023-03-14'),
    ('Exportadora La Union', 'Venta de frijol al por mayor', 5, 1138.15, '2021-04-09'),
    ('Mercado Andina', 'Venta de frijol al por mayor', 5, 624.44, '2022-04-05'),
    ('Almacen La Union', 'Venta de yuca al por mayor', 8, 324.39, '2024-02-17'),
    ('Almacen La Union', 'Venta de maiz al por mayor', 1, 2684.66, '2023-10-24'),
    ('Almacen Del Norte', 'Venta de yuca al por mayor', 8, 5156.26, '2020-10-24'),
    ('Supermercado El Agricultor', 'Venta de aguacate al por mayor', 6, 3728.71, '2025-11-21'),
    ('Central de Abastos El Progreso', 'Venta de yuca al por mayor', 8, 1756.21, '2022-06-07'),
    ('Almacen La Esperanza', 'Venta de platano al por mayor', 7, 513.27, '2025-07-15'),
    ('Distribuidora El Progreso', 'Venta de leche al por mayor', 3, 4453.42, '2020-11-12'),
    ('Comercializadora El Progreso', 'Venta de yuca al por mayor', 8, 928.66, '2021-03-11'),
    ('Supermercado La Esperanza', 'Venta de yuca al por mayor', 8, 291.00, '2020-03-21'),
    ('Central de Abastos El Agricultor', 'Venta de leche al por mayor', 3, 3311.02, '2021-03-09'),
    ('Almacen El Progreso', 'Venta de aguacate al por mayor', 6, 4130.80, '2023-01-22'),
    ('Comercializadora La Semilla', 'Venta de maiz al por mayor', 1, 2620.41, '2023-04-21'),
    ('Mercado Regional', 'Venta de platano al por mayor', 7, 5040.16, '2020-10-26'),
    ('Almacen La Cosecha', 'Venta de yuca al por mayor', 8, 3197.41, '2025-11-06'),
    ('Comercializadora Nacional', 'Venta de leche al por mayor', 3, 1356.94, '2021-10-06'),
    ('Comercializadora Regional', 'Venta de platano al por mayor', 7, 4320.26, '2024-11-13'),
    ('Cooperativa La Semilla', 'Venta de platano al por mayor', 7, 768.48, '2021-04-16'),
    ('Comercializadora La Semilla', 'Venta de cafe al por mayor', 2, 4508.03, '2023-08-11'),
    ('Central de Abastos Del Norte', 'Venta de maiz al por mayor', 1, 1648.95, '2024-11-09'),
    ('Almacen El Agricultor', 'Venta de leche al por mayor', 3, 4358.87, '2021-04-06'),
    ('Distribuidora El Progreso', 'Venta de maiz al por mayor', 1, 389.98, '2024-07-23'),
    ('Mercado La Union', 'Venta de ganado en pie al por mayor', 4, 5089.72, '2024-12-01'),
    ('Cooperativa Del Valle', 'Venta de cafe al por mayor', 2, 3027.57, '2020-09-09'),
    ('Exportadora La Semilla', 'Venta de yuca al por mayor', 8, 2041.43, '2021-09-13'),
    ('Almacen Del Norte', 'Venta de platano al por mayor', 7, 1023.86, '2020-01-10'),
    ('Exportadora El Progreso', 'Venta de leche al por mayor', 3, 5067.59, '2020-01-07'),
    ('Distribuidora La Union', 'Venta de ganado en pie al por mayor', 4, 1535.21, '2021-04-24'),
    ('Mercado San Jose', 'Venta de ganado en pie al por mayor', 4, 5144.23, '2024-12-13'),
    ('Cooperativa El Agricultor', 'Venta de frijol al por mayor', 5, 5073.17, '2023-08-01'),
    ('Exportadora Regional', 'Venta de leche al por mayor', 3, 1975.25, '2024-11-24'),
    ('Exportadora San Jose', 'Venta de platano al por mayor', 7, 4709.97, '2022-06-23'),
    ('Almacen El Agricultor', 'Venta de aguacate al por mayor', 6, 382.36, '2025-07-15'),
    ('Distribuidora Regional', 'Venta de maiz al por mayor', 1, 2708.90, '2025-02-14'),
    ('Almacen Regional', 'Venta de yuca al por mayor', 8, 1611.41, '2025-06-05'),
    ('Almacen La Semilla', 'Venta de maiz al por mayor', 1, 3460.34, '2020-08-12'),
    ('Central de Abastos Del Valle', 'Venta de frijol al por mayor', 5, 1275.96, '2021-07-16'),
    ('Central de Abastos San Jose', 'Venta de leche al por mayor', 3, 3973.32, '2022-03-02'),
    ('Comercializadora La Semilla', 'Venta de platano al por mayor', 7, 1439.85, '2024-10-14'),
    ('Distribuidora San Jose', 'Venta de platano al por mayor', 7, 2307.85, '2022-04-12'),
    ('Almacen El Agricultor', 'Venta de platano al por mayor', 7, 1734.50, '2024-12-21'),
    ('Distribuidora Andina', 'Venta de cafe al por mayor', 2, 2690.79, '2023-08-15'),
    ('Exportadora Del Valle', 'Venta de leche al por mayor', 3, 242.71, '2020-04-16'),
    ('Distribuidora El Agricultor', 'Venta de leche al por mayor', 3, 1695.04, '2022-09-04'),
    ('Distribuidora El Agricultor', 'Venta de leche al por mayor', 3, 4979.66, '2024-11-11'),
    ('Supermercado El Progreso', 'Venta de leche al por mayor', 3, 4751.20, '2020-05-15'),
    ('Almacen La Union', 'Venta de frijol al por mayor', 5, 882.44, '2020-10-23'),
    ('Central de Abastos El Progreso', 'Venta de yuca al por mayor', 8, 1069.63, '2022-12-04'),
    ('Distribuidora San Jose', 'Venta de platano al por mayor', 7, 3581.56, '2021-12-01'),
    ('Distribuidora Andina', 'Venta de ganado en pie al por mayor', 4, 2975.67, '2022-07-14'),
    ('Exportadora La Semilla', 'Venta de ganado en pie al por mayor', 4, 352.59, '2023-04-12'),
    ('Cooperativa San Jose', 'Venta de leche al por mayor', 3, 4307.20, '2022-04-19'),
    ('Comercializadora El Agricultor', 'Venta de maiz al por mayor', 1, 5004.01, '2024-09-02'),
    ('Comercializadora Del Norte', 'Venta de maiz al por mayor', 1, 4060.23, '2023-10-11'),
    ('Almacen Andina', 'Venta de yuca al por mayor', 8, 533.84, '2021-11-18'),
    ('Almacen Nacional', 'Venta de aguacate al por mayor', 6, 1884.76, '2022-05-09'),
    ('Comercializadora La Semilla', 'Venta de leche al por mayor', 3, 2247.95, '2021-10-03'),
    ('Exportadora La Semilla', 'Venta de ganado en pie al por mayor', 4, 3125.94, '2024-02-10'),
    ('Supermercado La Union', 'Venta de ganado en pie al por mayor', 4, 3387.79, '2022-12-25'),
    ('Comercializadora Nacional', 'Venta de ganado en pie al por mayor', 4, 304.09, '2021-08-20'),
    ('Exportadora La Semilla', 'Venta de cafe al por mayor', 2, 2890.67, '2021-01-11'),
    ('Exportadora El Progreso', 'Venta de frijol al por mayor', 5, 3375.27, '2024-02-13'),
    ('Mercado San Jose', 'Venta de ganado en pie al por mayor', 4, 2386.61, '2022-03-23'),
    ('Cooperativa Del Norte', 'Venta de ganado en pie al por mayor', 4, 1248.33, '2021-02-04'),
    ('Almacen Del Valle', 'Venta de maiz al por mayor', 1, 717.29, '2025-02-17'),
    ('Exportadora Nacional', 'Venta de frijol al por mayor', 5, 4668.93, '2023-09-19'),
    ('Almacen Del Norte', 'Venta de frijol al por mayor', 5, 4762.79, '2022-10-09'),
    ('Distribuidora La Semilla', 'Venta de leche al por mayor', 3, 2531.57, '2023-06-16'),
    ('Cooperativa Del Valle', 'Venta de cafe al por mayor', 2, 1894.51, '2020-03-04'),
    ('Central de Abastos Del Valle', 'Venta de leche al por mayor', 3, 408.98, '2025-05-24'),
    ('Cooperativa La Cosecha', 'Venta de ganado en pie al por mayor', 4, 2029.91, '2020-01-02'),
    ('Central de Abastos La Union', 'Venta de yuca al por mayor', 8, 4513.51, '2022-08-11'),
    ('Mercado Regional', 'Venta de frijol al por mayor', 5, 2477.00, '2025-08-26'),
    ('Mercado Andina', 'Venta de yuca al por mayor', 8, 4237.52, '2025-05-24'),
    ('Supermercado El Progreso', 'Venta de maiz al por mayor', 1, 2137.52, '2020-11-04'),
    ('Central de Abastos Del Valle', 'Venta de aguacate al por mayor', 6, 610.91, '2023-06-17'),
    ('Cooperativa La Union', 'Venta de ganado en pie al por mayor', 4, 3670.73, '2021-10-16'),
    ('Distribuidora Del Valle', 'Venta de aguacate al por mayor', 6, 1527.15, '2020-11-19'),
    ('Exportadora La Semilla', 'Venta de aguacate al por mayor', 6, 5145.67, '2025-05-19'),
    ('Supermercado Del Valle', 'Venta de platano al por mayor', 7, 2114.08, '2021-12-04'),
    ('Almacen Del Norte', 'Venta de platano al por mayor', 7, 3356.63, '2025-12-21'),
    ('Almacen El Progreso', 'Venta de maiz al por mayor', 1, 1109.82, '2025-07-23'),
    ('Almacen Del Norte', 'Venta de aguacate al por mayor', 6, 2051.08, '2021-09-25'),
    ('Distribuidora La Union', 'Venta de aguacate al por mayor', 6, 3892.97, '2025-05-11'),
    ('Exportadora El Agricultor', 'Venta de aguacate al por mayor', 6, 2350.41, '2023-11-01'),
    ('Mercado Nacional', 'Venta de aguacate al por mayor', 6, 1334.67, '2020-02-10'),
    ('Supermercado Del Valle', 'Venta de aguacate al por mayor', 6, 4532.47, '2023-01-09'),
    ('Mercado Del Valle', 'Venta de frijol al por mayor', 5, 4428.82, '2022-10-08'),
    ('Central de Abastos El Agricultor', 'Venta de aguacate al por mayor', 6, 4214.21, '2025-10-04'),
    ('Central de Abastos La Semilla', 'Venta de ganado en pie al por mayor', 4, 613.50, '2023-06-27'),
    ('Distribuidora La Semilla', 'Venta de aguacate al por mayor', 6, 3299.56, '2024-04-11'),
    ('Distribuidora San Jose', 'Venta de ganado en pie al por mayor', 4, 3560.72, '2023-04-06'),
    ('Comercializadora San Jose', 'Venta de yuca al por mayor', 8, 3042.43, '2021-12-09'),
    ('Comercializadora El Agricultor', 'Venta de maiz al por mayor', 1, 5144.84, '2020-09-21'),
    ('Cooperativa La Union', 'Venta de yuca al por mayor', 8, 1525.97, '2021-10-16'),
    ('Supermercado San Jose', 'Venta de maiz al por mayor', 1, 2292.55, '2024-10-26'),
    ('Central de Abastos El Progreso', 'Venta de platano al por mayor', 7, 443.78, '2025-12-17'),
    ('Exportadora Regional', 'Venta de frijol al por mayor', 5, 3799.68, '2020-08-27'),
    ('Comercializadora San Jose', 'Venta de frijol al por mayor', 5, 752.24, '2025-05-18'),
    ('Supermercado El Agricultor', 'Venta de aguacate al por mayor', 6, 991.00, '2025-07-18'),
    ('Exportadora Andina', 'Venta de leche al por mayor', 3, 2586.23, '2021-06-16'),
    ('Supermercado El Agricultor', 'Venta de aguacate al por mayor', 6, 4943.37, '2022-01-08'),
    ('Distribuidora Regional', 'Venta de yuca al por mayor', 8, 2596.26, '2021-11-16'),
    ('Exportadora San Jose', 'Venta de cafe al por mayor', 2, 4301.89, '2021-07-11'),
    ('Exportadora El Progreso', 'Venta de frijol al por mayor', 5, 2945.83, '2025-01-18'),
    ('Comercializadora La Esperanza', 'Venta de cafe al por mayor', 2, 176.23, '2020-05-22'),
    ('Almacen Del Valle', 'Venta de yuca al por mayor', 8, 1938.21, '2022-08-13'),
    ('Almacen Andina', 'Venta de aguacate al por mayor', 6, 592.14, '2022-03-27'),
    ('Mercado Del Valle', 'Venta de maiz al por mayor', 1, 1019.69, '2023-09-02'),
    ('Central de Abastos San Jose', 'Venta de platano al por mayor', 7, 2553.66, '2022-05-09'),
    ('Cooperativa La Esperanza', 'Venta de yuca al por mayor', 8, 1216.18, '2025-10-28'),
    ('Mercado Del Norte', 'Venta de aguacate al por mayor', 6, 3617.73, '2025-11-01'),
    ('Distribuidora Regional', 'Venta de maiz al por mayor', 1, 578.59, '2022-12-02'),
    ('Cooperativa Regional', 'Venta de yuca al por mayor', 8, 2433.22, '2022-06-24'),
    ('Supermercado La Union', 'Venta de aguacate al por mayor', 6, 2251.28, '2021-04-04'),
    ('Comercializadora Del Valle', 'Venta de frijol al por mayor', 5, 466.64, '2022-04-07'),
    ('Almacen La Cosecha', 'Venta de aguacate al por mayor', 6, 4085.17, '2020-08-15'),
    ('Mercado La Union', 'Venta de leche al por mayor', 3, 4120.19, '2025-10-21'),
    ('Mercado Regional', 'Venta de maiz al por mayor', 1, 1331.58, '2021-05-13'),
    ('Central de Abastos Del Norte', 'Venta de ganado en pie al por mayor', 4, 5106.40, '2020-07-15'),
    ('Supermercado Regional', 'Venta de cafe al por mayor', 2, 3580.85, '2022-02-08'),
    ('Distribuidora San Jose', 'Venta de cafe al por mayor', 2, 576.92, '2022-04-09'),
    ('Supermercado El Agricultor', 'Venta de ganado en pie al por mayor', 4, 156.57, '2023-04-17'),
    ('Mercado Del Valle', 'Venta de yuca al por mayor', 8, 5196.30, '2024-02-04'),
    ('Mercado El Agricultor', 'Venta de cafe al por mayor', 2, 481.41, '2024-07-07'),
    ('Comercializadora Del Norte', 'Venta de cafe al por mayor', 2, 1978.52, '2021-10-23'),
    ('Almacen Andina', 'Venta de frijol al por mayor', 5, 814.93, '2022-01-17'),
    ('Comercializadora La Cosecha', 'Venta de frijol al por mayor', 5, 5077.61, '2024-06-12'),
    ('Almacen La Semilla', 'Venta de platano al por mayor', 7, 4725.65, '2025-04-18'),
    ('Almacen Regional', 'Venta de maiz al por mayor', 1, 248.76, '2022-08-25'),
    ('Cooperativa Nacional', 'Venta de aguacate al por mayor', 6, 3344.31, '2020-10-21'),
    ('Central de Abastos San Jose', 'Venta de platano al por mayor', 7, 1751.08, '2023-07-13'),
    ('Distribuidora La Union', 'Venta de yuca al por mayor', 8, 1657.30, '2023-04-07'),
    ('Mercado La Union', 'Venta de yuca al por mayor', 8, 147.08, '2021-05-07'),
    ('Supermercado La Cosecha', 'Venta de yuca al por mayor', 8, 1998.14, '2020-04-15'),
    ('Supermercado Regional', 'Venta de frijol al por mayor', 5, 1980.87, '2022-03-28'),
    ('Exportadora Andina', 'Venta de maiz al por mayor', 1, 4274.55, '2020-04-06'),
    ('Supermercado La Semilla', 'Venta de ganado en pie al por mayor', 4, 3927.78, '2023-06-21'),
    ('Central de Abastos La Cosecha', 'Venta de frijol al por mayor', 5, 2698.82, '2025-10-26'),
    ('Mercado Regional', 'Venta de platano al por mayor', 7, 3397.13, '2024-07-16'),
    ('Mercado El Agricultor', 'Venta de maiz al por mayor', 1, 724.83, '2023-07-27'),
    ('Distribuidora Del Valle', 'Venta de frijol al por mayor', 5, 2029.72, '2022-05-07'),
    ('Central de Abastos Andina', 'Venta de platano al por mayor', 7, 586.64, '2021-07-27'),
    ('Central de Abastos Del Norte', 'Venta de ganado en pie al por mayor', 4, 3326.11, '2023-06-25'),
    ('Almacen Del Norte', 'Venta de aguacate al por mayor', 6, 1429.55, '2023-12-26'),
    ('Mercado La Cosecha', 'Venta de yuca al por mayor', 8, 2711.01, '2020-11-09'),
    ('Mercado El Progreso', 'Venta de ganado en pie al por mayor', 4, 1410.71, '2024-06-26'),
    ('Cooperativa El Progreso', 'Venta de frijol al por mayor', 5, 1340.67, '2023-01-11'),
    ('Cooperativa Del Norte', 'Venta de ganado en pie al por mayor', 4, 4148.37, '2023-03-14'),
    ('Supermercado Del Norte', 'Venta de frijol al por mayor', 5, 5035.76, '2024-05-23'),
    ('Distribuidora El Agricultor', 'Venta de maiz al por mayor', 1, 2048.06, '2023-11-05'),
    ('Cooperativa San Jose', 'Venta de leche al por mayor', 3, 3306.31, '2021-12-25'),
    ('Exportadora Andina', 'Venta de yuca al por mayor', 8, 4420.27, '2022-06-20'),
    ('Distribuidora Del Norte', 'Venta de frijol al por mayor', 5, 1581.28, '2024-03-23'),
    ('Mercado Del Norte', 'Venta de platano al por mayor', 7, 134.91, '2025-04-19');

-- ============================================
-- CONSULTA 1: Crear un índice y verificar con EXPLAIN
-- ============================================

-- Antes del índice: PostgreSQL recorre toda la tabla (Seq Scan)
EXPLAIN SELECT * FROM ventas WHERE producto_id = 3;

CREATE INDEX idx_ventas_producto_id ON ventas (producto_id);

-- Después del índice: debería aparecer Index Scan / Bitmap Index Scan
EXPLAIN SELECT * FROM ventas WHERE producto_id = 3;

-- ============================================
-- CONSULTA 2: Reporte con funciones de texto y fecha
-- ============================================

SELECT
    UPPER(name)                                     AS name_upper,
    TO_CHAR(created_at, 'DD/MM/YYYY')                AS created_fmt,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, created_at)) AS years_old
FROM ventas
ORDER BY created_at;

-- ============================================
-- CONSULTA 3: Reporte numérico con descuento
-- ============================================

-- Descuento por pronto pago del 15% ofrecido a compradores frecuentes
SELECT
    name,
    price,
    ROUND(price * 0.85, 2)          AS discounted_price,
    ROUND(price - price * 0.85, 2)  AS savings
FROM ventas
ORDER BY price DESC;
