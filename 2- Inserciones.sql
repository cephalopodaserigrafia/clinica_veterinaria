
USE clinica_veterinaria;

-- Insertar Dueños
INSERT INTO Dueno (nombre, direccion, telefono) VALUES 
('Juan Perez', 'Calle Falsa 123', '555-1234'),
('Ana Gomez', 'Avenida Siempre Viva 456', '55-5678'),
('Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

-- Insertar Mascotas
INSERT INTO Mascotas (nombre, tipo, fecha_nacimiento, id_dueno) VALUES 
('Rex', 'Perro', '2020-05-10', 1),
('Luna', 'Gato', '2019-02-20', 2),
('Fido', 'Perro', '2021-03-15', 3);

-- Insertar Profesionales
INSERT INTO Profesional (nombre, especialidad) VALUES 
('Dr. Martinez', 'Veterinario'),
('Dr. Perez', 'Especialista en dermatología'),
('Dr. Lopez', 'Cardiólogo veterinario');

-- Insertar Atenciones
INSERT INTO Atencion (fecha_atencion, descripcion, id_mascota, id_profesional) VALUES 
('2025-03-01', 'Chequeo general', 1, 1),
('2025-03-05', 'Tratamiento dermatológico', 2, 2),
('2025-03-07', 'Consulta cardiológica', 3, 3);

CREATE TABLE Profesional (
    id_profesional INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100)
);

CREATE TABLE Atencion (
    id_atencion INT PRIMARY KEY AUTO_INCREMENT,
    fecha_atencion DATE,
    descripcion TEXT,
    id_mascota INT,
    id_profesional INT,
    FOREIGN KEY (id_mascota) REFERENCES Mascotas(id_mascota) ON DELETE CASCADE,
    FOREIGN KEY (id_profesional) REFERENCES Profesional(id_profesional)
);