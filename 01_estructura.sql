DROP DATABASE IF EXISTS veterinaria_huellitas;
CREATE DATABASE veterinaria_huellitas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE veterinaria_huellitas;

-- 1. Catálogo de dueños
CREATE TABLE duenos (
    id_dueno INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    telefono VARCHAR(15) NOT NULL UNIQUE,
    correo VARCHAR(100) NULL,
    colonia VARCHAR(60) NOT NULL
);

-- 2. Catálogo de razas (permite relación opcional en mascotas)
CREATE TABLE razas (
    id_raza INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL,
    especie ENUM('perro', 'gato', 'ave', 'otro') NOT NULL
);

-- 3. Catálogo de mascotas
CREATE TABLE mascotas (
    id_mascota INT AUTO_INCREMENT PRIMARY KEY,
    id_dueno INT NOT NULL,
    id_raza INT NULL,
    nombre VARCHAR(50) NOT NULL,
    especie ENUM('perro', 'gato', 'ave', 'otro') NOT NULL,
    sexo ENUM('M', 'H') NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    peso_kg DECIMAL(5,2) NOT NULL,
    CONSTRAINT fk_mascota_dueno FOREIGN KEY (id_dueno) REFERENCES duenos(id_dueno),
    CONSTRAINT fk_mascota_raza FOREIGN KEY (id_raza) REFERENCES razas(id_raza)
);

-- 4. Catálogo de veterinarios
CREATE TABLE veterinarios (
    id_veterinario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    cedula_profesional VARCHAR(20) NOT NULL UNIQUE,
    especialidad VARCHAR(60) NOT NULL,
    fecha_ingreso DATE NOT NULL
);

-- 5. Catálogo de categorías de servicio
CREATE TABLE categorias_servicio (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL UNIQUE
);

-- 6. Catálogo de servicios
CREATE TABLE servicios (
    id_servicio INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    precio_lista DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_servicio_categoria FOREIGN KEY (id_categoria) REFERENCES categorias_servicio(id_categoria)
);

-- 7. Movimiento: Consultas médicas
CREATE TABLE consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_mascota INT NOT NULL,
    id_veterinario INT NOT NULL,
    fecha_hora DATETIME NOT NULL,
    motivo VARCHAR(150) NOT NULL,
    diagnostico TEXT NOT NULL,
    costo_base DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_consulta_mascota FOREIGN KEY (id_mascota) REFERENCES mascotas(id_mascota),
    CONSTRAINT fk_consulta_veterinario FOREIGN KEY (id_veterinario) REFERENCES veterinarios(id_veterinario)
);

-- 8. Movimiento / Tabla puente N:M: Servicios aplicados por consulta
CREATE TABLE detalle_consulta_servicios (
    id_consulta INT NOT NULL,
    id_servicio INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_cobrado DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_consulta, id_servicio),
    CONSTRAINT fk_detalle_consulta FOREIGN KEY (id_consulta) REFERENCES consultas(id_consulta),
    CONSTRAINT fk_detalle_servicio FOREIGN KEY (id_servicio) REFERENCES servicios(id_servicio)
);