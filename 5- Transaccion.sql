START TRANSACTION;

-- 1. Agregar nueva mascota para Carlos Ruiz (id_dueno 3)
INSERT INTO Mascotas (nombre, tipo, fecha_nacimiento, id_dueno) 
VALUES ('Bolt', 'Perro', '2023-01-01', 3);

-- 2. Registrar atención para esa nueva mascota (obteniendo el último ID insertado)
INSERT INTO Atencion (fecha_atencion, descripcion, id_mascota, id_profesional) 
VALUES (CURDATE(), 'Vacunación inicial', LAST_INSERT_ID(), 1);

-- 3. Actualizar información del dueño
UPDATE Dueno 
SET telefono = '555-0000' 
WHERE id_dueno = 3;

COMMIT;