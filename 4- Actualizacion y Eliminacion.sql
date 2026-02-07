-- Actualizar dirección de Juan Perez
UPDATE Dueno 
SET direccion = 'Nueva Calle Real 456' 
WHERE nombre = 'Juan Perez';

-- Eliminar una atención (id 2)
DELETE FROM Atencion 
WHERE id_atencion = 2;

-- desactivar codigo de seguridad
SET SQL_SAFE_UPDATES = 0;
UPDATE Dueno SET direccion = 'Nueva Calle Real 456' WHERE nombre = 'Juan Perez';
DELETE FROM Atencion WHERE id_atencion = 2;
-- activar codigo de seguridad
SET SQL_SAFE_UPDATES = 1;