
DROP DATABASE IF EXISTS centro_salud;
CREATE DATABASE centro_salud DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE centro_salud;


CREATE TABLE medico (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100),
    tipo_medico ENUM('titular', 'interino', 'sustituto') NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    activo BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE empleado (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo_empleado ENUM('ATS', 'auxiliar_enfermeria', 'celador', 'administrativo') NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    activo BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    telefono VARCHAR(20),
    direccion TEXT,
    id_medico_asignado INT,
    FOREIGN KEY (id_medico_asignado) REFERENCES medico(id_medico) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE horario (
    id_horario INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dia_semana ENUM('lunes', 'martes', 'miercoles', 'jueves', 'viernes') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico) ON DELETE CASCADE,
    CHECK (hora_fin > hora_inicio)
) ENGINE=InnoDB;

CREATE TABLE sustitucion (
    id_sustitucion INT AUTO_INCREMENT PRIMARY KEY,
    id_medico_titular INT NOT NULL,
    id_medico_sustituto INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    FOREIGN KEY (id_medico_titular) REFERENCES medico(id_medico) ON DELETE CASCADE,
    FOREIGN KEY (id_medico_sustituto) REFERENCES medico(id_medico) ON DELETE CASCADE,
    CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;

CREATE TABLE vacacion_medico (
    id_vacacion INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('planificada', 'disfrutada', 'cancelada') DEFAULT 'planificada',
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico) ON DELETE CASCADE,
    CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;

CREATE TABLE vacacion_empleado (
    id_vacacion INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('planificada', 'disfrutada', 'cancelada') DEFAULT 'planificada',
    FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado) ON DELETE CASCADE,
    CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;



INSERT INTO medico (nombre, especialidad, tipo_medico, telefono, email) VALUES
('Dr. Carlos Ramírez', 'Medicina General', 'titular', '600111222', 'carlos@salud.es'),
('Dra. Ana López', 'Pediatría', 'titular', '600222333', 'ana@salud.es'),
('Dr. Luis Fernández', 'Cardiología', 'interino', '600333444', 'luis@salud.es');

INSERT INTO empleado (nombre, tipo_empleado, telefono, email) VALUES
('Laura Martín', 'ATS', '600111000', 'laura@salud.es'),
('Pedro Sánchez', 'auxiliar_enfermeria', '600222111', 'pedro@salud.es');

INSERT INTO paciente (nombre, fecha_nacimiento, telefono, direccion, id_medico_asignado) VALUES
('Juan García', '1985-03-15', '610111222', 'C/ Mayor 10', 1),
('María Rodríguez', '1990-07-22', '610222333', 'Av. Libertad 5', 1),
('Carlos Jiménez', '2015-11-08', '610333444', 'C/ Sol 3', 2);

INSERT INTO horario (id_medico, dia_semana, hora_inicio, hora_fin) VALUES
(1, 'lunes', '08:00:00', '14:00:00'),
(1, 'martes', '08:00:00', '14:00:00'),
(2, 'lunes', '09:00:00', '15:00:00'),
(2, 'miercoles', '09:00:00', '15:00:00');

INSERT INTO vacacion_medico (id_medico, fecha_inicio, fecha_fin, estado) VALUES
(1, '2026-08-01', '2026-08-15', 'planificada'),
(2, '2026-12-20', '2026-12-31', 'disfrutada');

INSERT INTO vacacion_empleado (id_empleado, fecha_inicio, fecha_fin, estado) VALUES
(1, '2026-08-10', '2026-08-24', 'planificada');

SELECT m.nombre AS medico, m.especialidad, p.nombre AS paciente
FROM medico m
LEFT JOIN paciente p ON m.id_medico = p.id_medico_asignado;

SELECT m.nombre, 
    COUNT(h.id_horario) AS dias,
    SUM(TIMESTAMPDIFF(MINUTE, h.hora_inicio, h.hora_fin) / 60) AS horas_semanales
FROM medico m
JOIN horario h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre;

SELECT m.nombre, vm.fecha_inicio, vm.fecha_fin, vm.estado
FROM medico m
JOIN vacacion_medico vm ON m.id_medico = vm.id_medico
WHERE vm.estado = 'disfrutada';
