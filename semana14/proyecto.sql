-- ============================================
-- PROYECTO SEMANAL: Ranking con Window Functions
-- Semana 14 — Window Functions (ROW_NUMBER, RANK, DENSE_RANK)
-- PostgreSQL 16
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- categories -> especies  (bovino, porcino, ovino, caprino, equino)
-- items      -> animales  (value = peso_kg, category_id = especie)

DROP TABLE IF EXISTS animales CASCADE;
DROP TABLE IF EXISTS especies CASCADE;

CREATE TABLE especies (
    id   SERIAL PRIMARY KEY,
    name TEXT   NOT NULL
);

CREATE TABLE animales (
    id          SERIAL         PRIMARY KEY,
    name        TEXT           NOT NULL,
    peso_kg     NUMERIC(10, 2) NOT NULL,
    especie_id  INT            REFERENCES especies (id),
    esta_activo BOOLEAN        NOT NULL DEFAULT TRUE
);

INSERT INTO especies (name) VALUES
    ('bovino'),
    ('porcino'),
    ('ovino'),
    ('caprino'),
    ('equino');

-- 205 animales (200 + 5 duplicados intencionales por nombre) con
-- múltiples empates de peso por especie, para RANK vs DENSE_RANK
INSERT INTO animales (name, peso_kg, especie_id, esta_activo) VALUES
    ('Colorado 001', 550, 1, TRUE), ('Dorado 002', 60, 3, TRUE), ('Sol 003', 280, 1, TRUE),
    ('Nube 004', 360, 1, TRUE), ('Luna 005', 300, 5, TRUE), ('Careto 006', 50, 3, FALSE),
    ('Vaquita 007', 500, 1, TRUE), ('Lunar 008', 360, 1, FALSE), ('Princesa 009', 380, 1, TRUE),
    ('Sol 010', 35, 4, TRUE), ('Campeon 011', 130, 2, TRUE), ('Overo 012', 180, 2, TRUE),
    ('Overo 013', 170, 2, TRUE), ('Vaquita 014', 180, 2, TRUE), ('Pecosa 015', 450, 5, TRUE),
    ('Rayo 016', 480, 1, TRUE), ('Overo 017', 500, 1, TRUE), ('Paloma 018', 35, 4, TRUE),
    ('Bonita 019', 180, 2, TRUE), ('Campeon 020', 310, 1, TRUE), ('Vaquita 021', 520, 1, TRUE),
    ('Alazan 022', 580, 1, TRUE), ('Perla 023', 50, 4, TRUE), ('Tormenta 024', 75, 2, TRUE),
    ('Rosillo 025', 650, 1, TRUE), ('Pinta 026', 30, 4, TRUE), ('Nube 027', 520, 1, TRUE),
    ('Alazan 028', 60, 2, TRUE), ('Toro 029', 150, 2, TRUE), ('Estrella 030', 620, 1, TRUE),
    ('Sol 031', 75, 2, FALSE), ('Relampago 032', 380, 1, TRUE), ('Rosillo 033', 600, 1, FALSE),
    ('Lucero 034', 120, 2, TRUE), ('Rosillo 035', 380, 1, TRUE), ('Chocolata 036', 180, 2, TRUE),
    ('Luna 037', 160, 2, FALSE), ('Vaquita 038', 180, 2, TRUE), ('Luna 039', 580, 1, TRUE),
    ('Toro 040', 400, 1, TRUE), ('Toro 041', 170, 2, TRUE), ('Gitano 042', 160, 2, TRUE),
    ('Alazan 043', 60, 2, TRUE), ('Ceniza 044', 450, 1, TRUE), ('Estrella 045', 170, 2, TRUE),
    ('Relampago 046', 580, 1, TRUE), ('Canela 047', 520, 1, TRUE), ('Torbellino 048', 310, 1, FALSE),
    ('Gitano 049', 30, 4, TRUE), ('Moro 050', 500, 1, TRUE), ('Careto 051', 75, 2, TRUE),
    ('Lunar 052', 620, 1, TRUE), ('Coco 053', 650, 1, TRUE), ('Campeon 054', 450, 1, TRUE),
    ('Princesa 055', 550, 1, TRUE), ('Chocolata 056', 420, 1, FALSE), ('Relampago 057', 130, 2, TRUE),
    ('Furia 058', 620, 1, TRUE), ('Bonita 059', 180, 2, TRUE), ('Furia 060', 280, 1, TRUE),
    ('Campeon 061', 600, 1, TRUE), ('Sol 062', 110, 2, FALSE), ('Careto 063', 150, 2, TRUE),
    ('Gitano 064', 45, 4, TRUE), ('Bonita 065', 110, 2, TRUE), ('Chocolata 066', 140, 2, TRUE),
    ('Rayo 067', 620, 1, FALSE), ('Estrella 068', 580, 1, FALSE), ('Estrella 069', 60, 3, TRUE),
    ('Rayo 070', 170, 2, TRUE), ('Paloma 071', 280, 1, TRUE), ('Lucero 072', 100, 2, TRUE),
    ('Estrella 073', 620, 1, TRUE), ('Nube 074', 50, 4, FALSE), ('Negrita 075', 480, 1, TRUE),
    ('Estrella 076', 160, 2, TRUE), ('Bonita 077', 550, 1, TRUE), ('Lucero 078', 50, 4, TRUE),
    ('Luna 079', 310, 1, TRUE), ('Manchas 080', 580, 1, TRUE), ('Campeon 081', 180, 2, TRUE),
    ('Relampago 082', 520, 1, TRUE), ('Ceniza 083', 110, 2, TRUE), ('Negrita 084', 650, 1, TRUE),
    ('Negrita 085', 280, 1, FALSE), ('Pecosa 086', 500, 1, TRUE), ('Tormenta 087', 60, 3, TRUE),
    ('Rosillo 088', 550, 1, TRUE), ('Bonita 089', 360, 1, TRUE), ('Paloma 090', 500, 1, TRUE),
    ('Trueno 091', 30, 4, TRUE), ('Chocolata 092', 40, 3, TRUE), ('Relampago 093', 50, 3, TRUE),
    ('Relampago 094', 65, 3, TRUE), ('Moro 095', 360, 1, TRUE), ('Careto 096', 75, 2, TRUE),
    ('Ceniza 097', 480, 1, FALSE), ('Sol 098', 55, 4, TRUE), ('Sol 099', 280, 1, TRUE),
    ('Colorado 100', 30, 4, FALSE), ('Relampago 101', 110, 2, TRUE), ('Moro 102', 310, 1, TRUE),
    ('Chocolata 103', 130, 2, TRUE), ('Luna 104', 220, 5, FALSE), ('Nube 105', 180, 2, TRUE),
    ('Luna 106', 65, 3, TRUE), ('Paloma 107', 60, 3, TRUE), ('Sol 108', 280, 1, FALSE),
    ('Sol 109', 40, 4, TRUE), ('Chocolata 110', 380, 1, TRUE), ('Canela 111', 400, 1, TRUE),
    ('Careto 112', 120, 2, TRUE), ('Relampago 113', 35, 4, TRUE), ('Ceniza 114', 60, 3, TRUE),
    ('Ceniza 115', 420, 1, TRUE), ('Rosillo 116', 620, 1, TRUE), ('Lunar 117', 45, 3, FALSE),
    ('Rosillo 118', 130, 2, TRUE), ('Sol 119', 100, 2, FALSE), ('Ceniza 120', 45, 3, TRUE),
    ('Campeon 121', 35, 3, TRUE), ('Tormenta 122', 340, 1, TRUE), ('Coco 123', 110, 2, TRUE),
    ('Alazan 124', 160, 2, TRUE), ('Overo 125', 340, 5, FALSE), ('Rosillo 126', 130, 2, TRUE),
    ('Sol 127', 45, 3, TRUE), ('Furia 128', 310, 1, TRUE), ('Moro 129', 65, 3, TRUE),
    ('Tormenta 130', 520, 1, TRUE), ('Estrella 131', 450, 1, FALSE), ('Torbellino 132', 35, 3, TRUE),
    ('Princesa 133', 450, 5, TRUE), ('Overo 134', 160, 2, TRUE), ('Toro 135', 130, 2, TRUE),
    ('Perla 136', 300, 5, FALSE), ('Rosillo 137', 480, 1, TRUE), ('Furia 138', 580, 1, TRUE),
    ('Ceniza 139', 520, 1, TRUE), ('Negrita 140', 520, 1, TRUE), ('Careto 141', 520, 1, TRUE),
    ('Rosillo 142', 75, 2, TRUE), ('Lunar 143', 50, 3, TRUE), ('Canela 144', 50, 4, TRUE),
    ('Tormenta 145', 110, 2, TRUE), ('Pinta 146', 520, 1, TRUE), ('Rosillo 147', 520, 1, TRUE),
    ('Vaquita 148', 500, 1, TRUE), ('Pecosa 149', 60, 2, TRUE), ('Rosillo 150', 75, 2, FALSE),
    ('Moro 151', 110, 2, TRUE), ('Vaquita 152', 130, 2, TRUE), ('Toro 153', 280, 1, TRUE),
    ('Chocolata 154', 120, 2, TRUE), ('Tormenta 155', 150, 2, FALSE), ('Bonita 156', 360, 1, FALSE),
    ('Toro 157', 280, 1, TRUE), ('Colorado 158', 35, 4, TRUE), ('Bonita 159', 65, 3, TRUE),
    ('Colorado 160', 220, 5, TRUE), ('Toro 161', 360, 1, TRUE), ('Perla 162', 65, 3, TRUE),
    ('Moro 163', 60, 3, TRUE), ('Pecosa 164', 280, 1, TRUE), ('Bonita 165', 35, 4, FALSE),
    ('Overo 166', 90, 2, TRUE), ('Relampago 167', 140, 2, TRUE), ('Canela 168', 380, 1, TRUE),
    ('Chocolata 169', 130, 2, TRUE), ('Luna 170', 310, 1, FALSE), ('Sol 171', 35, 3, TRUE),
    ('Estrella 172', 450, 1, TRUE), ('Rosillo 173', 500, 1, TRUE), ('Tormenta 174', 520, 1, TRUE),
    ('Colorado 175', 35, 4, FALSE), ('Luna 176', 600, 1, TRUE), ('Bonita 177', 90, 2, TRUE),
    ('Princesa 178', 220, 5, FALSE), ('Gitano 179', 40, 4, TRUE), ('Rosillo 180', 360, 1, FALSE),
    ('Moro 181', 100, 2, TRUE), ('Colorado 182', 40, 4, TRUE), ('Canela 183', 450, 1, TRUE),
    ('Pecosa 184', 360, 1, FALSE), ('Lucero 185', 450, 1, TRUE), ('Furia 186', 310, 1, TRUE),
    ('Tormenta 187', 120, 2, TRUE), ('Nube 188', 340, 1, TRUE), ('Rayo 189', 600, 1, TRUE),
    ('Rosillo 190', 120, 2, TRUE), ('Tormenta 191', 620, 1, FALSE), ('Furia 192', 35, 4, TRUE),
    ('Furia 193', 220, 5, FALSE), ('Coco 194', 30, 3, TRUE), ('Lucero 195', 130, 2, TRUE),
    ('Gitano 196', 65, 3, TRUE), ('Overo 197', 50, 3, FALSE), ('Pecosa 198', 50, 3, FALSE),
    ('Chocolata 199', 600, 1, TRUE), ('Luna 200', 380, 1, TRUE),
    -- Duplicados intencionales por nombre (arete duplicado a corregir)
    -- para practicar la deduplicación con ROW_NUMBER
    ('Colorado 001', 560, 1, TRUE),
    ('Dorado 002', 65, 3, TRUE),
    ('Sol 003', 290, 1, TRUE),
    ('Nube 004', 365, 1, TRUE),
    ('Princesa 009', 385, 1, TRUE);

-- ============================================
-- CONSULTA 1: Eliminar duplicados con ROW_NUMBER()
-- Nos quedamos con el registro más reciente (mayor id) por nombre
-- ============================================

WITH deduplicados AS (
    SELECT
        id,
        name,
        peso_kg,
        especie_id,
        ROW_NUMBER() OVER (PARTITION BY name ORDER BY id DESC) AS rn
    FROM animales
)
SELECT
    id,
    name,
    peso_kg AS value,
    especie_id AS category_id
FROM deduplicados
WHERE rn = 1
ORDER BY id;

-- ============================================
-- CONSULTA 2: RANK y DENSE_RANK por especie
-- Clasifica los animales por peso dentro de cada especie
-- ============================================

SELECT
    name,
    peso_kg,
    especie_id,
    RANK()       OVER (PARTITION BY especie_id ORDER BY peso_kg DESC) AS rnk,
    DENSE_RANK() OVER (PARTITION BY especie_id ORDER BY peso_kg DESC) AS dense_rnk
FROM animales
ORDER BY especie_id, rnk;

-- ============================================
-- CONSULTA 3: Top-2 animales por especie (CTE + DENSE_RANK)
-- ============================================

WITH ranking_por_especie AS (
    SELECT
        name,
        peso_kg,
        especie_id,
        DENSE_RANK() OVER (
            PARTITION BY especie_id ORDER BY peso_kg DESC
        ) AS dense_rnk
    FROM animales
)
SELECT
    name,
    peso_kg,
    especie_id,
    dense_rnk
FROM ranking_por_especie
WHERE dense_rnk <= 2
ORDER BY especie_id, dense_rnk;
