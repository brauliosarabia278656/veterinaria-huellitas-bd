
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


-- =========================================
-- R5. Clasificacion de mascotas por rango de peso
-- Uso de CASE
-- =========================================
SELECT
    m.id_mascota,
    m.nombre AS mascota,
    m.especie,
    COALESCE(r.nombre, 'Mestizo / Sin raza') AS raza,
    m.peso_kg,
    CASE
        WHEN m.peso_kg < 10 THEN 'Pequeno (< 10 kg)'
        WHEN m.peso_kg BETWEEN 10 AND 25 THEN 'Mediano (10 - 25 kg)'
        ELSE 'Grande (> 25 kg)'
    END AS categoria_peso
FROM mascotas m
LEFT JOIN razas r
    ON m.id_raza = r.id_raza
ORDER BY m.peso_kg DESC;


-- =========================================
-- R6. Total de consultas por veterinario (incluyendo 0)
-- LEFT JOIN y conteo con 0
-- =========================================
SELECT
    v.id_veterinario,
    v.nombre_completo AS veterinario,
    v.especialidad,
    COUNT(c.id_consulta) AS total_consultas_mes_actual
FROM veterinarios v
LEFT JOIN consultas c
    ON v.id_veterinario = c.id_veterinario
    AND MONTH(c.fecha_hora) = MONTH(CURDATE())
    AND YEAR(c.fecha_hora) = YEAR(CURDATE())
GROUP BY
    v.id_veterinario,
    v.nombre_completo,
    v.especialidad
ORDER BY total_consultas_mes_actual DESC, v.nombre_completo;


-- =========================================
-- R7. Mascotas sin vacuna aplicada en los ultimos 12 meses
-- Uso de NOT EXISTS
-- =========================================
SELECT
    m.id_mascota,
    m.nombre AS mascota,
    m.especie,
    CONCAT(d.nombre, ' ', d.apellidos) AS dueno,
    d.telefono
FROM mascotas m
INNER JOIN duenos d
    ON m.id_dueno = d.id_dueno
WHERE NOT EXISTS (
    SELECT 1
    FROM consultas c
    INNER JOIN detalle_consulta_servicios dcs
        ON c.id_consulta = dcs.id_consulta
    INNER JOIN servicios s
        ON dcs.id_servicio = s.id_servicio
    WHERE c.id_mascota = m.id_mascota
      AND s.nombre = 'Vacunacion'
      AND c.fecha_hora >= CURDATE() - INTERVAL 12 MONTH
)
ORDER BY m.nombre;


-- =========================================
-- R8. Ingresos por categoria de servicio y porcentaje anual
-- Subconsulta para porcentaje sobre el total
-- =========================================
SELECT
    cs.id_categoria,
    cs.nombre AS categoria,
    COUNT(dcs.id_consulta) AS veces_aplicado,
    COALESCE(SUM(dcs.cantidad * dcs.precio_cobrado), 0) AS ingreso_categoria,
    ROUND(
        (COALESCE(SUM(dcs.cantidad * dcs.precio_cobrado), 0) /
        (
            SELECT SUM(dcs2.cantidad * dcs2.precio_cobrado)
            FROM detalle_consulta_servicios dcs2
            INNER JOIN consultas c2
                ON dcs2.id_consulta = c2.id_consulta
            WHERE c2.fecha_hora >= CURDATE() - INTERVAL 12 MONTH
        )) * 100,
        2
    ) AS porcentaje_anual
FROM categorias_servicio cs
LEFT JOIN servicios s
    ON cs.id_categoria = s.id_categoria
LEFT JOIN detalle_consulta_servicios dcs
    ON s.id_servicio = dcs.id_servicio
LEFT JOIN consultas c
    ON dcs.id_consulta = c.id_consulta
    AND c.fecha_hora >= CURDATE() - INTERVAL 12 MONTH
GROUP BY
    cs.id_categoria,
    cs.nombre
ORDER BY ingreso_categoria DESC;
