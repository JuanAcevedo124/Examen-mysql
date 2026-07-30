
CREATE DATABASE IF NOT EXISTS centro_salud
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE centro_salud;


CREATE TABLE medico (
    id_medico INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100),
    tipo_medico ENUM('titular', 'interino', 'sustituto') NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    activo BOOLEAN DEFAULT TRUE,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_medico PRIMARY KEY (id_medico)
) ENGINE=InnoDB;

CREATE TABLE empleado (
    id_empleado INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    tipo_empleado ENUM('ATS', 'auxiliar_enfermeria', 'celador', 'administrativo') NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    activo BOOLEAN DEFAULT TRUE,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_empleado PRIMARY KEY (id_empleado)
) ENGINE=InnoDB;


CREATE TABLE paciente (
    id_paciente INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    telefono VARCHAR(20),
    direccion TEXT,
    email VARCHAR(100),
    id_medico_asignado INT,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    

    CONSTRAINT pk_paciente PRIMARY KEY (id_paciente)
) ENGINE=InnoDB;


CREATE TABLE horario (
    id_horario INT AUTO_INCREMENT,
    id_medico INT NOT NULL,
    dia_semana ENUM('lunes', 'martes', 'miercoles', 'jueves', 'viernes') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    
    CONSTRAINT pk_horario PRIMARY KEY (id_horario),
    
    CONSTRAINT chk_horario CHECK (hora_fin > hora_inicio)
) ENGINE=InnoDB;

CREATE TABLE sustitucion (
    id_sustitucion INT AUTO_INCREMENT,
    id_medico_titular INT NOT NULL,
    id_medico_sustituto INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    motivo VARCHAR(255),
    

    CONSTRAINT pk_sustitucion PRIMARY KEY (id_sustitucion),
    

    CONSTRAINT chk_sustitucion CHECK (fecha_fin >= fecha_inicio),
    

    CONSTRAINT chk_diferente_medico CHECK (id_medico_titular <> id_medico_sustituto)
) ENGINE=InnoDB;


CREATE TABLE vacacion_medico (
    id_vacacion INT AUTO_INCREMENT,
    id_medico INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('planificada', 'disfrutada', 'cancelada') DEFAULT 'planificada',
    

    CONSTRAINT pk_vacacion_medico PRIMARY KEY (id_vacacion),
    

    CONSTRAINT chk_vacacion_medico CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;


CREATE TABLE vacacion_empleado (
    id_vacacion INT AUTO_INCREMENT,
    id_empleado INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('planificada', 'disfrutada', 'cancelada') DEFAULT 'planificada',
    

    CONSTRAINT pk_vacacion_empleado PRIMARY KEY (id_vacacion),
    

    CONSTRAINT chk_vacacion_empleado CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;


ALTER TABLE paciente
    ADD CONSTRAINT fk_paciente_medico
    FOREIGN KEY (id_medico_asignado)
    REFERENCES medico(id_medico)
    ON DELETE SET NULL
    ON UPDATE CASCADE;


ALTER TABLE horario
    ADD CONSTRAINT fk_horario_medico
    FOREIGN KEY (id_medico)
    REFERENCES medico(id_medico)
    ON DELETE CASCADE
    ON UPDATE CASCADE;


ALTER TABLE sustitucion
    ADD CONSTRAINT fk_sustitucion_titular
    FOREIGN KEY (id_medico_titular)
    REFERENCES medico(id_medico)
    ON DELETE CASCADE
    ON UPDATE CASCADE;


ALTER TABLE sustitucion
    ADD CONSTRAINT fk_sustitucion_sustituto
    FOREIGN KEY (id_medico_sustituto)
    REFERENCES medico(id_medico)
    ON DELETE CASCADE
    ON UPDATE CASCADE;


ALTER TABLE vacacion_medico
    ADD CONSTRAINT fk_vacacion_medico
    FOREIGN KEY (id_medico)
    REFERENCES medico(id_medico)
    ON DELETE CASCADE
    ON UPDATE CASCADE;

ALTER TABLE vacacion_empleado
    ADD CONSTRAINT fk_vacacion_empleado
    FOREIGN KEY (id_empleado)
    REFERENCES empleado(id_empleado)
    ON DELETE CASCADE
    ON UPDATE CASCADE;


CREATE INDEX idx_medico_tipo ON medico(tipo_medico);
CREATE INDEX idx_medico_especialidad ON medico(especialidad);
CREATE INDEX idx_medico_activo ON medico(activo);

CREATE INDEX idx_empleado_tipo ON empleado(tipo_empleado);
CREATE INDEX idx_empleado_activo ON empleado(activo);

CREATE INDEX idx_paciente_medico ON paciente(id_medico_asignado);

CREATE INDEX idx_horario_medico ON horario(id_medico);
CREATE INDEX idx_horario_dia ON horario(dia_semana);

CREATE INDEX idx_sustitucion_titular ON sustitucion(id_medico_titular);
CREATE INDEX idx_sustitucion_sustituto ON sustitucion(id_medico_sustituto);
CREATE INDEX idx_sustitucion_fechas ON sustitucion(fecha_inicio, fecha_fin);

CREATE INDEX idx_vacacion_medico_medico ON vacacion_medico(id_medico);
CREATE INDEX idx_vacacion_medico_estado ON vacacion_medico(estado);
CREATE INDEX idx_vacacion_medico_fechas ON vacacion_medico(fecha_inicio, fecha_fin);

CREATE INDEX idx_vacacion_empleado_empleado ON vacacion_empleado(id_empleado);
CREATE INDEX idx_vacacion_empleado_estado ON vacacion_empleado(estado);
CREATE INDEX idx_vacacion_empleado_fechas ON vacacion_empleado(fecha_inicio, fecha_fin);

