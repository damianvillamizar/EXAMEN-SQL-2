# Sistema de Gestión de Base de Datos — Centro de Salud

Base de datos relacional diseñada e implementada en **MySQL** para centralizar, organizar y consultar la información operativa de un centro de salud. El modelo permite gestionar la estructura del personal médico, empleados administrativos y asistenciales, asignación y atención de pacientes, horarios de consulta, períodos de sustitución y control de vacaciones

---

## Problema que Resuelve

Ante la ausencia de un sistema centralizado, el centro de salud enfrentaba dificultades operativas para identificar en tiempo real qué médicos se encontraban activos, en período de vacaciones o bajo sustitución, así como la asignación actualizada de pacientes. Además, el cálculo de horas semanales de consulta y el control de días de vacaciones planificados y disfrutados se realizaban de forma manual, generando inconsistencias y pérdida de tiempo administrativo.

---

## Características Principales

- **Gestión Integral de Personal Médico:** Clasificación de médicos según su vinculación (`TITULAR`, `INTERINO`, `SUSTITUTO`), especialidad médica, número de colegiado y estado de actividad.
- **Horarios y Carga Asistencial:** Registro de franjas horarias por día de la semana con validaciones de integridad (`hora_fin > hora_inicio`) para el cálculo automatizado de horas semanales de consulta.
- **Control de Sustituciones:** Trazabilidad de reemplazos temporales entre médicos sustitutos y médicos sustituidos con fechas de inicio, fin y motivo, evitando auto-sustituciones.
- **Gestión de Empleados y Supervisión:** Registro de personal no médico categorizado (`ATS`, `AUX_ENFERMERIA`, `CELADOR`, `ADMINISTRATIVO`) y su historial de supervisión asociada a médicos.
- **Asignación y Atención de Pacientes:** Vinculación de pacientes con su médico asignado, número de historia clínica único y registro histórico de atenciones médicas realizadas.
- **Control de Vacaciones:** Seguimiento unificado de períodos vacacionales (`PLANIFICADA` y `DISFRUTADA`) tanto para médicos como para empleados, garantizando integridad referencial exclusiva por tipo de personal[cite: 4].

---

## Estructura del Repositorio

```text
EXAMEN-SQL-2-main/
├── Examen sql dv.sql      # Script DDL: creación de la base de datos, tablas, llaves y restricciones (CHECK, FK, UNIQUE)
├── Base de datos DV.sql   # Script DML: inserción de datos iniciales y registros de prueba
├── datos de prueba.sql    # Script DQL: 20 consultas analíticas y operativas sobre el modelo
├── diagrama dv.mwb        # Archivo editable del modelo Entidad-Relación en MySQL Workbench
├── diagramaa.png          # Evidencia gráfica del diagrama Entidad-Relación (Modelo Físico)
└── README.md              # Documentación del proyecto
```

---

## Modelo de Base de Datos

El esquema `centro_salud` está normalizado y compuesto por **11 tablas** relacionadas mediante claves primarias (`PK`), claves foráneas (`FK`) y restricciones de dominio (`CHECK` y `ENUM`):

| Tabla | Descripción |
| :--- | :--- |
| `personas` | Entidad base con datos personales y de contacto (`dni` único) compartida por médicos, empleados y pacientes. |
| `especialidades` | Catálogo de especialidades médicas disponibles en el centro. |
| `medicos` | Información profesional del personal médico, especialidad, número de colegiado y tipo (`TITULAR`, `INTERINO`, `SUSTITUTO`). |
| `horarios_consulta` | Disponibilidad semanal por médico con validación de rangos horarios. |
| `sustituciones` | Registro de reemplazos temporales entre un médico sustituto y un médico sustituido. |
| `tipos_empleado` | Catálogo de roles del personal no médico (`ATS`, `AUX_ENFERMERIA`, `CELADOR`, `ADMINISTRATIVO`). |
| `empleados` | Registro laboral del personal no médico y fecha de contratación. |
| `supervision_medica` | Relación de apoyo/supervisión entre empleados y médicos con rango de fechas. |
| `pacientes` | Registro de pacientes, historia clínica única y médico de cabecera asignado. |
| `atenciones_medicas` | Historial de consultas y atenciones brindadas a los pacientes. |
| `vacaciones` | Control de días planificados y disfrutados para médicos y empleados[cite: 4]. |

### Diagrama Entidad-Relación

![Diagrama Entidad-Relación](diagramaa.png)

---

## Tecnologías Utilizadas

- **Motor de Base de Datos:** MySQL
- **Lenguaje:** SQL (DDL, DML, DQL)
- **Modelado:** MySQL Workbench

---

## Instalación y Ejecución

1. **Clonar el repositorio o descargar los archivos:**
   ```bash
   git clone <url-del-repositorio>
   cd EXAMEN-SQL-2-main
   ```

2. **Crear la estructura de la base de datos (DDL):**
   Ejecuta el archivo `Examen sql dv.sql` en MySQL Workbench o desde la terminal:
   ```bash
   mysql -u root -p < "Examen sql dv.sql"
   ```

3. **Cargar los datos de prueba (DML):**
   Ejecuta el script `Base de datos DV.sql` para poblar las tablas con registros iniciales:
   ```bash
   mysql -u root -p < "Base de datos DV.sql"
   ```

4. **Ejecutar las consultas de validación (DQL):**
   Abre y ejecuta `datos de prueba.sql` para verificar reportes de horas semanales, pacientes atendidos, sustituciones activas y control de vacaciones[cite: 2, 4, 5].

---

## Consultas Implementadas

El archivo `datos de prueba.sql
