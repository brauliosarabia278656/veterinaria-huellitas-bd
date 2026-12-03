
USE veterinaria_huellitas;

-- =========================================
-- R1. Consultas del ultimo mes
-- INNER JOIN
-- =========================================
SELECT
    c.id_consulta,
    c.fecha_hora,
    m.nombre AS mascota,
    m.especie,
    CONCAT(d.nombre, ' ', d.apellidos) AS dueno,
    v.nombre_completo AS veterinario,
    c.motivo
FROM consultas c
INNER JOIN mascotas m
    ON c.id_mascota = m.id_mascota
INNER JOIN duenos d
    ON m.id_dueno = d.id_dueno
INNER JOIN veterinarios v
    ON c.id_veterinario = v.id_veterinario
WHERE c.fecha_hora >= CURDATE() - INTERVAL 1 MONTH
  AND c.fecha_hora < CURDATE()
ORDER BY c.fecha_hora DESC;


-- =========================================
-- R2. Ultima consulta por mascota
-- LEFT JOIN
-- =========================================
SELECT
    m.id_mascota,
    m.nombre AS mascota,
    m.especie,
    COALESCE(
        DATE_FORMAT(c.fecha_hora, '%d/%m/%Y'),
        'Sin consulta'
    ) AS ultima_consulta,
    COALESCE(v.nombre_completo, 'Sin veterinario') AS veterinario,
    COALESCE(c.motivo, 'Sin consulta') AS motivo
FROM mascotas m
LEFT JOIN consultas c
    ON c.id_mascota = m.id_mascota
    AND c.fecha_hora = (
        SELECT MAX(c2.fecha_hora)
        FROM consultas c2
        WHERE c2.id_mascota = m.id_mascota
    )
LEFT JOIN veterinarios v
    ON c.id_veterinario = v.id_veterinario
ORDER BY m.nombre;


-- =========================================
-- R3. Edad de mascotas y nombre del dueno
-- Funciones de fecha y cadenas
-- =========================================
SELECT
    m.nombre AS mascota,
    m.especie,
    CONCAT(
        UPPER(d.apellidos), ', ',
        d.nombre
    ) AS dueno,
    TIMESTAMPDIFF(
        YEAR, m.fecha_nacimiento, CURDATE()
    ) AS edad_anios,
    TIMESTAMPDIFF(
        MONTH,
        DATE_ADD(
            m.fecha_nacimiento,
            INTERVAL TIMESTAMPDIFF(
                YEAR, m.fecha_nacimiento, CURDATE()
            ) YEAR
        ),
        CURDATE()
    ) AS meses_adicionales
FROM mascotas m
INNER JOIN duenos d
    ON m.id_dueno = d.id_dueno
ORDER BY d.apellidos, m.nombre;


-- =========================================
-- R4. Veterinarios con mas de 5 consultas
-- en los ultimos 6 meses y total facturado
-- =========================================
SELECT
    v.id_veterinario,
    v.nombre_completo AS veterinario,
    COUNT(c.id_consulta) AS numero_consultas,
    SUM(
        c.costo_base + COALESCE(ds.total_servicios, 0)
    ) AS total_facturado
FROM veterinarios v
INNER JOIN consultas c
    ON v.id_veterinario = c.id_veterinario
LEFT JOIN (
    SELECT
        id_consulta,
        SUM(cantidad * precio_cobrado) AS total_servicios
    FROM detalle_consulta_servicios
    GROUP BY id_consulta
) ds
    ON c.id_consulta = ds.id_consulta
WHERE c.fecha_hora >= CURDATE() - INTERVAL 6 MONTH
  AND c.fecha_hora < CURDATE()
GROUP BY
    v.id_veterinario,
    v.nombre_completo
HAVING COUNT(c.id_consulta) > 5
ORDER BY numero_consultas DESC, total_facturado DESC;
