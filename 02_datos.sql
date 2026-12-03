
USE veterinaria_huellitas;

-- =========================================
-- 1. DUENOS (10 registros)
-- =========================================
INSERT INTO duenos (id_dueno, nombre, apellidos, telefono, correo, colonia) VALUES
(1,'Carlos','Ramirez Lopez','6221000001','carlos@email.com','Centro'),
(2,'Maria','Gonzalez Perez','6221000002','maria@email.com','Las Villas'),
(3,'Luis','Hernandez Ruiz','6221000003','luis@email.com','San Vicente'),
(4,'Ana','Martinez Torres','6221000004','ana@email.com','Centro'),
(5,'Jorge','Lopez Garcia','6221000005','jorge@email.com','Sahuaripa'),
(6,'Sofia','Perez Castro','6221000006','sofia@email.com','Las Palmas'),
(7,'Miguel','Sanchez Flores','6221000007','miguel@email.com','Centro'),
(8,'Laura','Diaz Moreno','6221000008','laura@email.com','Miramar'),
(9,'Pedro','Torres Vega','6221000009','pedro@email.com','San Vicente'),
(10,'Elena','Castro Reyes','6221000010','elena@email.com','Las Villas');

-- =========================================
-- 2. RAZAS (8 registros)
-- =========================================
INSERT INTO razas (id_raza, nombre, especie) VALUES
(1,'Labrador','perro'),
(2,'Chihuahua','perro'),
(3,'Poodle','perro'),
(4,'Siamés','gato'),
(5,'Persa','gato'),
(6,'Criollo','gato'),
(7,'Canario','ave'),
(8,'Mestizo','otro');

-- =========================================
-- 3. MASCOTAS (10 registros)
-- =========================================
INSERT INTO mascotas
(id_mascota,id_dueno,id_raza,nombre,especie,sexo,fecha_nacimiento,peso_kg) VALUES
(1,1,1,'Max','perro','M','2020-03-15',25.50),
(2,2,4,'Luna','gato','H','2021-06-20',4.20),
(3,3,2,'Rocky','perro','M','2019-01-10',5.80),
(4,4,5,'Mishi','gato','H','2022-09-12',3.90),
(5,5,3,'Toby','perro','M','2018-11-05',12.30),
(6,6,6,'Nala','gato','H','2023-02-18',4.10),
(7,7,1,'Thor','perro','M','2020-07-25',28.00),
(8,8,7,'Piolin','ave','M','2024-01-10',0.20),
(9,9,2,'Bella','perro','H','2021-04-08',4.50),
(10,10,8,'Coco','otro','M','2022-05-30',2.00);

-- =========================================
-- 4. VETERINARIOS (3 registros)
-- =========================================
INSERT INTO veterinarios
(id_veterinario,nombre_completo,cedula_profesional,especialidad,fecha_ingreso) VALUES
(1,'Roberto Sanchez','CED-VET-001','Medicina general','2020-01-15'),
(2,'Patricia Morales','CED-VET-002','Cirugia veterinaria','2021-03-10'),
(3,'Fernando Ruiz','CED-VET-003','Dermatologia','2022-06-01');

-- =========================================
-- 5. CATEGORIAS DE SERVICIO (4 registros)
-- =========================================
INSERT INTO categorias_servicio (id_categoria,nombre) VALUES
(1,'Consulta'),
(2,'Diagnostico'),
(3,'Tratamiento'),
(4,'Prevencion');

-- =========================================
-- 6. SERVICIOS (8 registros)
-- =========================================
INSERT INTO servicios (id_servicio,id_categoria,nombre,precio_lista) VALUES
(1,1,'Consulta general',350.00),
(2,1,'Consulta especializada',500.00),
(3,2,'Radiografia',650.00),
(4,2,'Analisis de sangre',450.00),
(5,3,'Curacion de heridas',300.00),
(6,3,'Aplicacion de medicamento',180.00),
(7,4,'Vacunacion',250.00),
(8,4,'Desparasitacion',200.00);

-- =========================================
-- 7. CONSULTAS (30 registros)
-- Todas dentro de los ultimos 12 meses.
-- Los veterinarios 1 y 2 superan 5 consultas
-- en los ultimos 6 meses.
-- Ninguno tiene consultas en el mes actual.
-- =========================================
INSERT INTO consultas
(id_consulta,id_mascota,id_veterinario,fecha_hora,motivo,diagnostico,costo_base) VALUES
(1,1,1,CURDATE()-INTERVAL 12 DAY,'Revision general','Estado de salud estable',300.00),
(2,2,1,CURDATE()-INTERVAL 18 DAY,'Falta de apetito','Requiere vigilancia alimentaria',350.00),
(3,3,1,CURDATE()-INTERVAL 25 DAY,'Vomito','Gastritis leve',300.00),
(4,4,1,CURDATE()-INTERVAL 32 DAY,'Revision preventiva','Sin alteraciones',300.00),
(5,5,1,CURDATE()-INTERVAL 40 DAY,'Dolor en pata','Inflamacion leve',350.00),
(6,6,1,CURDATE()-INTERVAL 48 DAY,'Vacunacion','Paciente apto para vacuna',300.00),
(7,7,1,CURDATE()-INTERVAL 55 DAY,'Tos','Irritacion respiratoria',350.00),
(8,8,1,CURDATE()-INTERVAL 65 DAY,'Revision','Ave en buen estado',250.00),
(9,9,1,CURDATE()-INTERVAL 75 DAY,'Problema digestivo','Dieta especial indicada',350.00),
(10,10,1,CURDATE()-INTERVAL 85 DAY,'Revision general','Sin complicaciones',300.00),
(11,1,1,CURDATE()-INTERVAL 95 DAY,'Control medico','Evolucion favorable',300.00),
(12,2,1,CURDATE()-INTERVAL 105 DAY,'Revision dental','Placa dental moderada',350.00),

(13,3,2,CURDATE()-INTERVAL 15 DAY,'Herida','Herida superficial',400.00),
(14,4,2,CURDATE()-INTERVAL 22 DAY,'Revision quirurgica','Recuperacion adecuada',450.00),
(15,5,2,CURDATE()-INTERVAL 29 DAY,'Dolor abdominal','Se recomienda seguimiento',400.00),
(16,6,2,CURDATE()-INTERVAL 38 DAY,'Revision general','Estado estable',350.00),
(17,7,2,CURDATE()-INTERVAL 50 DAY,'Cojea','Lesion muscular leve',400.00),
(18,8,2,CURDATE()-INTERVAL 62 DAY,'Revision de ave','Sin alteraciones',300.00),
(19,9,2,CURDATE()-INTERVAL 74 DAY,'Problema de piel','Dermatitis leve',400.00),
(20,10,2,CURDATE()-INTERVAL 88 DAY,'Control','Evolucion favorable',350.00),
(21,1,2,CURDATE()-INTERVAL 100 DAY,'Revision preventiva','Paciente estable',350.00),
(22,2,2,CURDATE()-INTERVAL 115 DAY,'Dolor','Se indica tratamiento',400.00),

(23,3,3,CURDATE()-INTERVAL 20 DAY,'Comezon','Irritacion cutanea',300.00),
(24,4,3,CURDATE()-INTERVAL 45 DAY,'Caida de pelo','Dermatitis moderada',350.00),
(25,5,3,CURDATE()-INTERVAL 70 DAY,'Revision de piel','Sin infeccion',300.00),
(26,6,3,CURDATE()-INTERVAL 90 DAY,'Lesion cutanea','Tratamiento topico',350.00),
(27,7,3,CURDATE()-INTERVAL 120 DAY,'Comezon','Alergia probable',300.00),
(28,8,3,CURDATE()-INTERVAL 135 DAY,'Revision','Sin alteraciones',250.00),
(29,9,3,CURDATE()-INTERVAL 150 DAY,'Irritacion','Dermatitis leve',300.00),
(30,10,3,CURDATE()-INTERVAL 170 DAY,'Revision dermatologica','Evolucion favorable',300.00);

-- =========================================
-- 8. DETALLES DE CONSULTA (45 registros)
-- 15 consultas con dos servicios y
-- 15 consultas con un servicio.
-- =========================================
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
