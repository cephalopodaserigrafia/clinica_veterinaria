
USE clinica_veterinaria;
-- Obtener todos los dueños y sus mascotas
SELECT d.nombre AS Dueno, m.nombre AS Mascota, m.tipo
FROM Dueno d
JOIN Mascotas m ON d.id_dueno = m.id_dueno;

-- Obtener atenciones con detalles del profesional
SELECT a.fecha_atencion, m.nombre AS Mascota, a.descripcion, p.nombre AS Veterinario
FROM Atencion a
JOIN Mascotas m ON a.id_mascota = m.id_mascota
JOIN Profesional p ON a.id_profesional = p.id_profesional;

-- Contar cantidad de atenciones por profesional
SELECT p.nombre, COUNT(a.id_atencion) AS total_atenciones
FROM Profesional p
LEFT JOIN Atencion a ON p.id_profesional = a.id_profesional
GROUP BY p.nombre;