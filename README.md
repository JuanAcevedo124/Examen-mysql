# Sistema de Gestión de Base de Datos para Centro de Salud

## Descripción del Proyecto
Este proyecto consiste en el diseño e implementación de una base de datos relacional en **MySQL** para un Centro de Salud. El sistema centraliza la información del personal médico (titulares, interinos y sustitutos), empleados no médicos, pacientes, horarios de consulta, períodos de sustitución y la gestión de vacaciones. 

El objetivo principal es eliminar los procesos manuales, reducir errores humanos y proporcionar consultas rápidas sobre el estado del personal (activo, de vacaciones o en sustitución) y la asignación de pacientes.

---

## Características Principales

1. **Gestión de Médicos:** Registro detallado con clasificación por tipo (`titular`, `interino`, `sustituto`), especialidad y estado activo.
2. **Gestión de Empleados:** Control de personal no médico (`ATS`, `auxiliar de enfermería`, `celador`, `administrativo`).
3. **Gestión de Pacientes:** Vinculación directa de cada paciente con un médico asignado.
4. **Control de Horarios:** Registro de días y franjas horarias de consulta para calcular automáticamente las horas semanales.
5. **Gestión de Sustituciones:** Trazabilidad de qué médico sustituto reemplaza a un médico titular y en qué fechas.
6. **Control de Vacaciones:** Registro independiente para médicos y empleados, con estados de `planificada`, `disfrutada` o `cancelada`.

---

## Modelo Lógico (Entidades y Relaciones)

El modelo se basa en 7 entidades principales con relaciones **1 a N (Uno a Muchos)**:

| Entidad | Descripción | Relaciones |
| :--- | :--- | :--- |
| **`medico`** | Almacena la información del personal médico. | 1:N con `horario`, `paciente`, `sustitucion`, `vacacion_medico`. |
| **`empleado`** | Almacena la información del personal no médico. | 1:N con `vacacion_empleado`. |
| **`paciente`** | Datos demográficos y de contacto del paciente. | N:1 con `medico` (a través de `id_medico_asignado`). |
| **`horario`** | Días y horas de consulta de cada médico. | N:1 con `medico`. |
| **`sustitucion`** | Registra el reemplazo temporal entre médicos. | N:1 con `medico` (dos FK: `id_medico_titular` e `id_medico_sustituto`). |
| **`vacacion_medico`** | Períodos de ausencia del personal médico. | N:1 con `medico`. |
| **`vacacion_empleado`**| Períodos de ausencia del personal no médico. | N:1 con `empleado`. |

---

## Modelo Físico y Reglas de Negocio

- **Claves Primarias (PK):** Todas las tablas utilizan `INT AUTO_INCREMENT` para garantizar unicidad.
- **Claves Foráneas (FK):** Implementadas con `ON DELETE CASCADE` o `ON DELETE SET NULL` para mantener la integridad referencial.
- **Restricciones de Dominio:** Uso de `ENUM` para campos como `tipo_medico`, `tipo_empleado`, `dia_semana` y `estado` de vacaciones, evitando datos inválidos.
- **Validaciones:** Constraints `CHECK` para asegurar que `fecha_fin >= fecha_inicio` y `hora_fin > hora_inicio`.

---

## Tecnologías y Herramientas

- **Motor de Base de Datos:** MySQL 8.0+
- **Lenguaje:** SQL (DDL y DML)
- **Modelado y Diagramas:** [diagrams.net (draw.io)](https://app.diagrams.net)
- **Cliente de Base de Datos recomendado:** MySQL Workbench, DBeaver o phpMyAdmin.

---
Evidencia fotografica:

![alt text](image.png)
![alt text](image2.png)