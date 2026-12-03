USE veterinaria_huellitas;

-- 1. DUENOS (10 registros; incluye correos NULL)
INSERT INTO duenos (id_dueno, nombre, apellidos, telefono, correo, colonia) VALUES
(1,'Carlos','Ramirez Lopez','6221000001','carlos@email.com','Centro'),
(2,'Maria','Gonzalez Perez','6221000002',NULL,'Las Villas'),
(3,'Luis','Hernandez Ruiz','6221000003','luis@email.com','San Vicente'),
(4,'Ana','Martinez Torres','6221000004','ana@email.com','Centro'),
(5,'Jorge','Lopez Garcia','6221000005',NULL,'Sahuaripa'),
(6,'Sofia','Perez Castro','6221000006','sofia@email.com','Las Palmas'),
(7,'Miguel','Sanchez Flores','6221000007','miguel@email.com','Centro'),
(8,'Laura','Diaz Moreno','6221000008',NULL,'Miramar'),
(9,'Pedro','Torres Vega','6221000009','pedro@email.com','San Vicente'),
(10,'Elena','Castro Reyes','6221000010','elena@email.com','Las Villas');

-- 2. RAZAS (10 registros)
INSERT INTO razas (id_raza, nombre, especie) VALUES
(1,'Labrador','perro'),
(2,'Chihuahua','perro'),
(3,'Poodle','perro'),
(4,'Pastor Aleman','perro'),
(5,'Mestizo canino','perro'),
(6,'Siames','gato'),
(7,'Persa','gato'),
(8,'Criollo felino','gato'),
(9,'Canario','ave'),
(10,'Periquito australiano','ave');

-- 3. MASCOTAS (15 registros)
-- Perros y gatos cubren pesos <10, 10-25 y >25 kg.
INSERT INTO mascotas
(id_mascota,id_dueno,id_raza,nombre,especie,sexo,fecha_nacimiento,peso_kg) VALUES
(1,1,1,'Max','perro','M','2020-03-15',25.50),
(2,2,6,'Luna','gato','H','2021-06-20',4.20),
(3,3,2,'Rocky','perro','M','2019-01-10',5.80),
(4,4,7,'Mishi','gato','H','2022-09-12',3.90),
(5,5,3,'Toby','perro','M','2018-11-05',12.30),
(6,6,8,'Nala','gato','H','2023-02-18',15.00),
(7,7,1,'Thor','perro','M','2020-07-25',28.00),
(8,8,9,'Piolin','ave','M','2024-01-10',0.20),
(9,9,4,'Bella','perro','H','2021-04-08',4.50),
(10,10,NULL,'Coco','otro','M','2022-05-30',2.00),
(11,1,5,'Duke','perro','M','2020-10-11',16.00),
(12,2,10,'Kiki','ave','H','2023-08-12',0.15),
(13,3,NULL,'Tortuga','otro','H','2017-03-03',1.20),
(14,4,NULL,'Rayo','otro','M','2020-12-12',2.80),
(15,5,NULL,'Maya','gato','H','2024-01-18',27.00);

-- Reservar mascotas 13, 14 y 15 sin consultas.

-- 4. VETERINARIOS (10 registros; cédulas únicas)
INSERT INTO veterinarios
(id_veterinario,nombre_completo,cedula_profesional,especialidad,fecha_ingreso) VALUES
(1,'Roberto Sanchez','CED-VET-001','Medicina general','2020-01-15'),
(2,'Patricia Morales','CED-VET-002','Cirugia veterinaria','2021-03-10'),
(3,'Fernando Ruiz','CED-VET-003','Dermatologia','2022-06-01'),
(4,'Laura Mendoza','CED-VET-004','Medicina interna','2019-02-11'),
(5,'Javier Castillo','CED-VET-005','Odontologia','2020-08-17'),
(6,'Diana Flores','CED-VET-006','Oftalmologia','2021-11-05'),
(7,'Hugo Navarro','CED-VET-007','Animales exoticos','2023-04-22'),
(8,'Elisa Romero','CED-VET-008','Cardiologia','2022-09-14'),
(9,'Marco Silva','CED-VET-009','Imagenologia','2024-01-08'),
(10,'Gabriela Rios','CED-VET-010','Urgencias','2025-05-19');

-- 5. CATEGORIAS DE SERVICIO (10 registros)
INSERT INTO categorias_servicio (id_categoria,nombre) VALUES
(1,'Consulta'),
(2,'Diagnostico'),
(3,'Tratamiento'),
(4,'Prevencion'),
(5,'Cirugia'),
(6,'Laboratorio'),
(7,'Estetica'),
(8,'Odontologia'),
(9,'Imagenologia'),
(10,'Urgencias');

-- 6. SERVICIOS (10 registros)
INSERT INTO servicios (id_servicio,id_categoria,nombre,precio_lista) VALUES
(1,1,'Consulta general',350.00),
(2,1,'Consulta especializada',500.00),
(3,2,'Radiografia',650.00),
(4,2,'Analisis de sangre',450.00),
(5,3,'Curacion de heridas',300.00),
(6,3,'Aplicacion de medicamento',180.00),
(7,4,'Vacunacion',250.00),
(8,4,'Desparasitacion',200.00),
(9,5,'Esterilizacion',1800.00),
(10,6,'Biometria hematica',550.00);

-- 7. CONSULTAS (30 registros)
-- Todas son de meses anteriores: veterinario 10 tiene 0 consultas,
-- y nadie tiene consultas en el mes actual. Veterinarios 1 y 2 superan 5
-- consultas en los ultimos 6 meses. Solo mascotas 1 a 12 tienen consultas.
INSERT INTO consultas
(id_consulta,id_mascota,id_veterinario,fecha_hora,motivo,diagnostico,costo_base) VALUES
(1,1,1,DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'Revision general','Estado de salud estable',300.00),
(2,2,1,DATE_SUB(CURDATE(),INTERVAL 2 MONTH),'Falta de apetito','Requiere vigilancia alimentaria',350.00),
(3,3,1,DATE_SUB(CURDATE(),INTERVAL 3 MONTH),'Vomito','Gastritis leve',300.00),
(4,4,1,DATE_SUB(CURDATE(),INTERVAL 4 MONTH),'Revision preventiva','Sin alteraciones',300.00),
(5,5,1,DATE_SUB(CURDATE(),INTERVAL 5 MONTH),'Dolor en pata','Inflamacion leve',350.00),
(6,6,1,DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'Vacunacion','Paciente apto para vacuna',300.00),
(7,7,1,DATE_SUB(CURDATE(),INTERVAL 2 MONTH),'Tos','Irritacion respiratoria',350.00),
(8,8,1,DATE_SUB(CURDATE(),INTERVAL 3 MONTH),'Revision','Ave en buen estado',250.00),
(9,9,1,DATE_SUB(CURDATE(),INTERVAL 4 MONTH),'Problema digestivo','Dieta especial indicada',350.00),
(10,10,1,DATE_SUB(CURDATE(),INTERVAL 5 MONTH),'Revision general','Sin complicaciones',300.00),
(11,11,1,DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'Control medico','Evolucion favorable',300.00),
(12,12,1,DATE_SUB(CURDATE(),INTERVAL 2 MONTH),'Revision dental','Placa dental moderada',350.00),
(13,1,2,DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'Herida','Herida superficial',400.00),
(14,2,2,DATE_SUB(CURDATE(),INTERVAL 2 MONTH),'Revision quirurgica','Recuperacion adecuada',450.00),
(15,3,2,DATE_SUB(CURDATE(),INTERVAL 3 MONTH),'Dolor abdominal','Se recomienda seguimiento',400.00),
(16,4,2,DATE_SUB(CURDATE(),INTERVAL 4 MONTH),'Revision general','Estado estable',350.00),
(17,5,2,DATE_SUB(CURDATE(),INTERVAL 5 MONTH),'Cojea','Lesion muscular leve',400.00),
(18,6,2,DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'Revision general','Sin alteraciones',300.00),
(19,7,2,DATE_SUB(CURDATE(),INTERVAL 2 MONTH),'Problema de piel','Dermatitis leve',400.00),
(20,8,2,DATE_SUB(CURDATE(),INTERVAL 3 MONTH),'Control','Evolucion favorable',350.00),
(21,9,2,DATE_SUB(CURDATE(),INTERVAL 4 MONTH),'Revision preventiva','Paciente estable',350.00),
(22,10,2,DATE_SUB(CURDATE(),INTERVAL 5 MONTH),'Dolor','Se indica tratamiento',400.00),
(23,11,3,DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'Comezon','Irritacion cutanea',300.00),
(24,12,3,DATE_SUB(CURDATE(),INTERVAL 2 MONTH),'Caida de pelo','Dermatitis moderada',350.00),
(25,1,3,DATE_SUB(CURDATE(),INTERVAL 3 MONTH),'Revision de piel','Sin infeccion',300.00),
(26,3,3,DATE_SUB(CURDATE(),INTERVAL 4 MONTH),'Lesion cutanea','Tratamiento topico',350.00),
(27,5,3,DATE_SUB(CURDATE(),INTERVAL 5 MONTH),'Comezon','Alergia probable',300.00),
(28,7,3,DATE_SUB(CURDATE(),INTERVAL 1 MONTH),'Revision','Sin alteraciones',250.00),
(29,9,3,DATE_SUB(CURDATE(),INTERVAL 2 MONTH),'Irritacion','Dermatitis leve',300.00),
(30,11,3,DATE_SUB(CURDATE(),INTERVAL 3 MONTH),'Revision dermatologica','Evolucion favorable',300.00);

-- 8. DETALLES DE CONSULTA (45 registros)
INSERT INTO detalle_consulta_servicios
(id_consulta,id_servicio,cantidad,precio_cobrado) VALUES
(1,1,1,350.00),(1,7,1,250.00),
(2,1,1,350.00),(2,4,1,450.00),
(3,1,1,350.00),(3,6,1,180.00),
(4,1,1,350.00),(4,8,1,200.00),
(5,1,1,350.00),(5,5,1,300.00),
(6,1,1,350.00),(6,7,1,250.00),
(7,1,1,350.00),(7,4,1,450.00),
(8,1,1,350.00),(8,8,1,200.00),
(9,1,1,350.00),(9,6,1,180.00),
(10,1,1,350.00),(10,7,1,250.00),
(11,1,1,350.00),(11,3,1,650.00),
(12,1,1,350.00),(12,4,1,450.00),
(13,2,1,500.00),(13,5,1,300.00),
(14,2,1,500.00),(14,6,1,180.00),
(15,2,1,500.00),(15,8,1,200.00),
(16,1,1,350.00),
(17,5,1,300.00),
(18,7,1,250.00),
(19,4,1,450.00),
(20,1,1,350.00),
(21,8,1,200.00),
(22,6,1,180.00),
(23,5,1,300.00),
(24,4,1,450.00),
(25,1,1,350.00),
(26,6,1,180.00),
(27,8,1,200.00),
(28,7,1,250.00),
(29,5,1,300.00),
(30,4,1,450.00);

-- SECCION 5: conteo de todas las tablas
SELECT 'duenos' AS tabla, COUNT(*) AS total FROM duenos
UNION ALL SELECT 'razas', COUNT(*) FROM razas
UNION ALL SELECT 'mascotas', COUNT(*) FROM mascotas
UNION ALL SELECT 'veterinarios', COUNT(*) FROM veterinarios
UNION ALL SELECT 'categorias_servicio', COUNT(*) FROM categorias_servicio
UNION ALL SELECT 'servicios', COUNT(*) FROM servicios
UNION ALL SELECT 'consultas', COUNT(*) FROM consultas
UNION ALL SELECT 'detalle_consulta_servicios', COUNT(*) FROM detalle_consulta_servicios;
