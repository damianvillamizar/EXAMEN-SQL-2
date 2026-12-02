
USE centro_salud;

INSERT INTO especialidades (nombre, descripcion) VALUES
('Medicina General', 'Atencion primaria'),
('Pediatria', 'Atencion infantil');

INSERT INTO tipos_empleado (codigo, nombre) VALUES
('ATS', 'ATS / Enfermeria'),
('ADMINISTRATIVO', 'Personal Administrativo');

INSERT INTO personas (dni, nombre, apellidos, telefono, email, direccion) VALUES
('101', 'Damian', 'Villamizar', '500101', 'Damianvillamizar16@gmail.com', 'Calle 101'),
('102', 'Camilo', 'Rueda', '600102', 'camilorueda@gmail.com', 'Calle 102'),
('103', 'Juan', 'Rosas', '700103', 'juanrosas@gmail.com', 'Calle 103'),
('201', 'Miguel', 'Garavito', '800201', 'miguelgaravito@gmail.com', 'Calle 104'),
('202', 'Angelina', 'Leal', '900202', 'angelinaleal@gmail.com', 'Calle 105'),
('301', 'Cristian', 'Vera', '200301', 'cristianvera@gmail.com', 'Calle 106'),
('302', 'Emily', 'Alfonso', '100302', 'emilyalfonso@gmail.com', 'Calle 107'),
('303', 'Sofia', 'Mantilla', '800303', 'sofiamantilla@gmail.com', 'Calle 108'),
('304', 'Katalina', 'Mora', '900304', 'katalinamora@gmail.com', 'Calle 109'),
('305', 'David', 'Prada', '400305', 'davidprada@gmail.com', 'Calle 110'),
('306', 'Andres', 'Peñaranda', '700306', 'andrespeñaranda@gmail.com', 'Calle 111');

INSERT INTO medicos (id_persona, id_especialidad, num_colegiado, tipo_medico, activo) VALUES
(1, 1, 'COL-1', 'TITULAR', TRUE),
(2, 2, 'COL-2', 'INTERINO', TRUE),
(3, 1, 'COL-3', 'SUSTITUTO', TRUE);

INSERT INTO horarios_consulta (id_medico, dia_semana, hora_inicio, hora_fin) VALUES
(1, 'LUNES', '08:00:00', '14:00:00'),
(1, 'MIERCOLES', '08:00:00', '12:00:00'),
(2, 'MARTES', '09:00:00', '15:00:00'),
(3, 'JUEVES', '14:00:00', '20:00:00');

INSERT INTO sustituciones (id_medico_sustituto, id_medico_sustituido, fecha_inicio, fecha_fin, motivo) VALUES
(3, 1, DATE_SUB(CURDATE(), INTERVAL 3 DAY), DATE_ADD(CURDATE(), INTERVAL 7 DAY), 'Licencia');

INSERT INTO empleados (id_persona, id_tipo_empleado, fecha_contratacion, activo) VALUES
(4, 2, '2022-01-10', TRUE),
(5, 1, '2021-05-01', TRUE);

INSERT INTO supervision_medica (id_empleado, id_medico, fecha_inicio, fecha_fin) VALUES
(1, 1, '2023-01-01', NULL),
(2, 2, '2023-01-01', NULL);

INSERT INTO pacientes (id_persona, id_medico_asignado, num_historia_clinica, fecha_alta) VALUES
(6, 1, 'HC-1', '2024-01-10'),
(7, 1, 'HC-2', '2024-01-11'),
(8, 1, 'HC-3', '2024-01-12'),
(9, 1, 'HC-4', '2024-01-13'),
(10, 1, 'HC-5', '2024-01-14'),
(11, 1, 'HC-6', '2024-01-15');

INSERT INTO atenciones_medicas (id_paciente, id_medico, fecha_atencion, motivo) VALUES
(1, 1, '2024-01-07 10:00:00', 'Control'),
(2, 3, '2024-01-05 11:00:00', 'Consulta en sustitucion'),
(3, 2, '2024-01-02 09:00:00', 'Pediatria');

INSERT INTO vacaciones (tipo_persona, id_medico, id_empleado, fecha_inicio, fecha_fin, dias_totales, estado) VALUES
('EMPLEADO', NULL, 1, '2026-01-10', '2026-01-22', 12, 'DISFRUTADA'),
('EMPLEADO', NULL, 2, '2026-07-01', '2026-07-25', 25, 'PLANIFICADA'),
('MEDICO', 1, NULL, '2026-06-01', '2026-06-25', 25, 'PLANIFICADA');


