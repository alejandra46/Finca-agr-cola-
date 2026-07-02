-- ============================================
-- PROYECTO SEMANAL: Jerarquías con CTEs Recursivas
-- Semana 13 — WITH RECURSIVE
-- PostgreSQL 16
-- Dominio: Hacienda / Finca Agrícola
-- ============================================
-- Jerarquía: estructura de mando del personal de la hacienda
--   Nivel 1: propietario
--   Nivel 2: capataces (reportan directamente al propietario)
--   Nivel 3: jornaleros (reportan a un capataz)

DROP TABLE IF EXISTS estructura_personal CASCADE;

CREATE TABLE estructura_personal (
    id        SERIAL PRIMARY KEY,
    name      TEXT   NOT NULL,
    cargo     TEXT   NOT NULL,
    parent_id INT    REFERENCES estructura_personal (id)
);

-- 200 personas: 1 propietario, 10 capataces, 189 jornaleros
-- (el id SERIAL sigue el orden del INSERT, por eso parent_id
-- se referencia por posición dentro de esta misma lista)
INSERT INTO estructura_personal (name, parent_id, cargo) VALUES
    ('Esteban Torres', NULL, 'propietario'),
    ('Ricardo Gomez', 1, 'capataz'),
    ('Hernan Gomez', 1, 'capataz'),
    ('Esteban Castro', 1, 'capataz'),
    ('Sofia Jimenez', 1, 'capataz'),
    ('Ines Vargas', 1, 'capataz'),
    ('Gustavo Salazar', 1, 'capataz'),
    ('Daniela Torres', 1, 'capataz'),
    ('Miguel Torres', 1, 'capataz'),
    ('Juan Pablo Vargas', 1, 'capataz'),
    ('Elena Vargas', 1, 'capataz'),
    ('Camila Vargas', 7, 'jornalero'),
    ('Andrea Perez', 2, 'jornalero'),
    ('Andrea Guzman', 6, 'jornalero'),
    ('Alberto Perez', 10, 'jornalero'),
    ('Esteban Diaz', 3, 'jornalero'),
    ('Nicolas Sanchez', 7, 'jornalero'),
    ('Daniela Gomez', 3, 'jornalero'),
    ('Manuela Rojas', 5, 'jornalero'),
    ('Valentina Vargas', 10, 'jornalero'),
    ('Rodrigo Gomez', 5, 'jornalero'),
    ('Santiago Jimenez', 4, 'jornalero'),
    ('Fernando Ramirez', 11, 'jornalero'),
    ('Alberto Reyes', 10, 'jornalero'),
    ('Maria Jose Gonzalez', 9, 'jornalero'),
    ('Rodrigo Martinez', 7, 'jornalero'),
    ('Paula Salazar', 8, 'jornalero'),
    ('Oscar Beltran', 3, 'jornalero'),
    ('Carolina Torres', 8, 'jornalero'),
    ('Sebastian Vargas', 9, 'jornalero'),
    ('Andres Rodriguez', 8, 'jornalero'),
    ('Gabriela Diaz', 10, 'jornalero'),
    ('Gabriela Ramirez', 6, 'jornalero'),
    ('Alejandro Jimenez', 7, 'jornalero'),
    ('Rosa Perez', 10, 'jornalero'),
    ('Nicolas Rojas', 7, 'jornalero'),
    ('Gloria Mendoza', 8, 'jornalero'),
    ('Gustavo Rojas', 8, 'jornalero'),
    ('Rosa Pena', 2, 'jornalero'),
    ('David Jimenez', 5, 'jornalero'),
    ('Manuela Beltran', 10, 'jornalero'),
    ('Julian Mendoza', 8, 'jornalero'),
    ('Gabriela Beltran', 2, 'jornalero'),
    ('Ines Guzman', 5, 'jornalero'),
    ('Felipe Rojas', 8, 'jornalero'),
    ('Andres Sanchez', 2, 'jornalero'),
    ('Valentina Gonzalez', 5, 'jornalero'),
    ('Fernando Cardenas', 9, 'jornalero'),
    ('Valentina Ramirez', 2, 'jornalero'),
    ('Julian Lopez', 4, 'jornalero'),
    ('Alejandro Rojas', 11, 'jornalero'),
    ('Gloria Gomez', 11, 'jornalero'),
    ('Manuela Lopez', 10, 'jornalero'),
    ('Esteban Salazar', 4, 'jornalero'),
    ('Esteban Morales', 5, 'jornalero'),
    ('Felipe Beltran', 2, 'jornalero'),
    ('Elena Guzman', 9, 'jornalero'),
    ('Alberto Castro', 9, 'jornalero'),
    ('Valentina Morales', 11, 'jornalero'),
    ('Rosa Guzman', 7, 'jornalero'),
    ('Rosa Nino', 5, 'jornalero'),
    ('Camila Reyes', 8, 'jornalero'),
    ('Alejandro Salazar', 9, 'jornalero'),
    ('Alejandro Pena', 6, 'jornalero'),
    ('Nicolas Reyes', 9, 'jornalero'),
    ('Marcela Gonzalez', 3, 'jornalero'),
    ('Laura Castro', 5, 'jornalero'),
    ('Santiago Rojas', 11, 'jornalero'),
    ('Diego Jimenez', 2, 'jornalero'),
    ('Miguel Beltran', 9, 'jornalero'),
    ('Manuela Cardenas', 7, 'jornalero'),
    ('Sofia Ortiz', 11, 'jornalero'),
    ('Natalia Vargas', 8, 'jornalero'),
    ('Carolina Diaz', 4, 'jornalero'),
    ('Gloria Ramirez', 6, 'jornalero'),
    ('Mateo Diaz', 11, 'jornalero'),
    ('Ines Lopez', 3, 'jornalero'),
    ('Isabella Salazar', 10, 'jornalero'),
    ('Sofia Hernandez', 3, 'jornalero'),
    ('Nicolas Lopez', 7, 'jornalero'),
    ('Sofia Diaz', 11, 'jornalero'),
    ('Fernando Guzman', 11, 'jornalero'),
    ('Julian Pena', 2, 'jornalero'),
    ('Paula Reyes', 9, 'jornalero'),
    ('Rodrigo Beltran', 10, 'jornalero'),
    ('Camila Martinez', 8, 'jornalero'),
    ('Ines Ortiz', 10, 'jornalero'),
    ('Laura Jimenez', 7, 'jornalero'),
    ('Esteban Perez', 5, 'jornalero'),
    ('Mateo Guzman', 3, 'jornalero'),
    ('Diego Morales', 10, 'jornalero'),
    ('Julian Vargas', 9, 'jornalero'),
    ('Ricardo Ramirez', 5, 'jornalero'),
    ('Ines Mendoza', 9, 'jornalero'),
    ('Gloria Ortiz', 4, 'jornalero'),
    ('Gabriela Suarez', 5, 'jornalero'),
    ('Gustavo Sanchez', 9, 'jornalero'),
    ('Laura Rojas', 4, 'jornalero'),
    ('Daniela Lopez', 6, 'jornalero'),
    ('David Gomez', 4, 'jornalero'),
    ('Ricardo Nino', 6, 'jornalero'),
    ('Julian Salazar', 7, 'jornalero'),
    ('Camila Cardenas', 10, 'jornalero'),
    ('Mateo Jimenez', 9, 'jornalero'),
    ('Rodrigo Lopez', 11, 'jornalero'),
    ('Paula Ortiz', 4, 'jornalero'),
    ('Miguel Reyes', 10, 'jornalero'),
    ('Julian Suarez', 5, 'jornalero'),
    ('Ines Salazar', 4, 'jornalero'),
    ('Julian Rodriguez', 8, 'jornalero'),
    ('Oscar Suarez', 7, 'jornalero'),
    ('Hernan Perez', 8, 'jornalero'),
    ('Miguel Rojas', 6, 'jornalero'),
    ('Andrea Salazar', 8, 'jornalero'),
    ('Sofia Sanchez', 5, 'jornalero'),
    ('Gloria Martinez', 6, 'jornalero'),
    ('Diego Hernandez', 5, 'jornalero'),
    ('Santiago Pena', 6, 'jornalero'),
    ('Hernan Guzman', 11, 'jornalero'),
    ('Natalia Ramirez', 2, 'jornalero'),
    ('Alberto Pena', 7, 'jornalero'),
    ('David Ortiz', 9, 'jornalero'),
    ('Nicolas Martinez', 10, 'jornalero'),
    ('Felipe Suarez', 5, 'jornalero'),
    ('Alberto Cardenas', 3, 'jornalero'),
    ('Gabriela Vargas', 5, 'jornalero'),
    ('Isabella Sanchez', 3, 'jornalero'),
    ('Natalia Reyes', 9, 'jornalero'),
    ('Oscar Perez', 4, 'jornalero'),
    ('Miguel Castro', 10, 'jornalero'),
    ('Sofia Castro', 10, 'jornalero'),
    ('Gabriela Jimenez', 8, 'jornalero'),
    ('Tatiana Pena', 7, 'jornalero'),
    ('Carolina Hernandez', 4, 'jornalero'),
    ('Paula Diaz', 2, 'jornalero'),
    ('Camila Suarez', 3, 'jornalero'),
    ('Paula Sanchez', 8, 'jornalero'),
    ('Miguel Suarez', 4, 'jornalero'),
    ('Natalia Pena', 8, 'jornalero'),
    ('Oscar Gomez', 8, 'jornalero'),
    ('Diego Diaz', 7, 'jornalero'),
    ('Isabella Morales', 9, 'jornalero'),
    ('Gabriela Martinez', 3, 'jornalero'),
    ('Manuela Martinez', 3, 'jornalero'),
    ('Luisa Perez', 8, 'jornalero'),
    ('Andrea Lopez', 3, 'jornalero'),
    ('Elena Rojas', 8, 'jornalero'),
    ('Sebastian Hernandez', 10, 'jornalero'),
    ('Luisa Mendoza', 2, 'jornalero'),
    ('Ricardo Reyes', 9, 'jornalero'),
    ('Sofia Lopez', 8, 'jornalero'),
    ('Luisa Pena', 8, 'jornalero'),
    ('Alberto Lopez', 9, 'jornalero'),
    ('Carolina Rojas', 7, 'jornalero'),
    ('Andres Guzman', 4, 'jornalero'),
    ('Santiago Rodriguez', 8, 'jornalero'),
    ('Gustavo Gonzalez', 9, 'jornalero'),
    ('Nicolas Suarez', 5, 'jornalero'),
    ('Paula Cardenas', 10, 'jornalero'),
    ('Laura Ortiz', 8, 'jornalero'),
    ('Esteban Cardenas', 5, 'jornalero'),
    ('Camila Ortiz', 8, 'jornalero'),
    ('Julian Diaz', 11, 'jornalero'),
    ('Oscar Cardenas', 10, 'jornalero'),
    ('David Guzman', 8, 'jornalero'),
    ('Maria Jose Rojas', 2, 'jornalero'),
    ('Maria Jose Sanchez', 10, 'jornalero'),
    ('Nicolas Perez', 8, 'jornalero'),
    ('Andres Suarez', 3, 'jornalero'),
    ('Oscar Ramirez', 6, 'jornalero'),
    ('Juan Pablo Perez', 11, 'jornalero'),
    ('Gabriela Gomez', 11, 'jornalero'),
    ('Ricardo Torres', 3, 'jornalero'),
    ('Juan Pablo Gonzalez', 6, 'jornalero'),
    ('Gabriela Guzman', 10, 'jornalero'),
    ('Valentina Beltran', 9, 'jornalero'),
    ('Julian Jimenez', 8, 'jornalero'),
    ('Nicolas Torres', 9, 'jornalero'),
    ('Gloria Perez', 8, 'jornalero'),
    ('Andrea Gomez', 2, 'jornalero'),
    ('Esteban Mendoza', 9, 'jornalero'),
    ('Andrea Jimenez', 3, 'jornalero'),
    ('Maria Jose Pena', 7, 'jornalero'),
    ('Ines Morales', 6, 'jornalero'),
    ('Gabriela Cardenas', 6, 'jornalero'),
    ('Tatiana Torres', 7, 'jornalero'),
    ('Sebastian Cardenas', 5, 'jornalero'),
    ('Manuela Morales', 3, 'jornalero'),
    ('Miguel Pena', 4, 'jornalero'),
    ('Rodrigo Reyes', 2, 'jornalero'),
    ('Santiago Cardenas', 4, 'jornalero'),
    ('Daniela Diaz', 3, 'jornalero'),
    ('Felipe Perez', 8, 'jornalero'),
    ('Valentina Ortiz', 2, 'jornalero'),
    ('Mateo Castro', 2, 'jornalero'),
    ('Rodrigo Salazar', 10, 'jornalero'),
    ('Marcela Nino', 3, 'jornalero'),
    ('Ricardo Perez', 6, 'jornalero'),
    ('Paula Guzman', 2, 'jornalero'),
    ('Camila Jimenez', 9, 'jornalero');

-- ============================================
-- CONSULTA 1: Árbol completo con depth y path
-- ============================================

WITH RECURSIVE arbol AS (
    SELECT
        id,
        name,
        parent_id,
        1        AS depth,
        name     AS path
    FROM estructura_personal
    WHERE parent_id IS NULL

    UNION ALL

    SELECT
        n.id,
        n.name,
        n.parent_id,
        a.depth + 1,
        a.path || ' > ' || n.name
    FROM estructura_personal n
    INNER JOIN arbol a ON n.parent_id = a.id
)
SELECT
    depth,
    REPEAT('  ', depth - 1) || name AS indented_name,
    path
FROM arbol
ORDER BY path;

-- ============================================
-- CONSULTA 2: Personas de un nivel específico
-- Filtra solo los capataces (nivel 2)
-- ============================================

WITH RECURSIVE arbol AS (
    SELECT id, name, parent_id, 1 AS depth, name AS path
    FROM estructura_personal
    WHERE parent_id IS NULL
    UNION ALL
    SELECT n.id, n.name, n.parent_id, a.depth + 1, a.path || ' > ' || n.name
    FROM estructura_personal n
    INNER JOIN arbol a ON n.parent_id = a.id
)
SELECT name, depth, path
FROM arbol
WHERE depth = 2
ORDER BY path;

-- ============================================
-- CONSULTA 3: Hojas del árbol (jornaleros sin subordinados)
-- ============================================

SELECT
    n.id,
    n.name
FROM estructura_personal n
WHERE NOT EXISTS (
    SELECT 1
    FROM estructura_personal child
    WHERE child.parent_id = n.id
)
ORDER BY n.name;
