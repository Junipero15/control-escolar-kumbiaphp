-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         12.1.2-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para control_escolar
CREATE DATABASE IF NOT EXISTS `control_escolar` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `control_escolar`;

-- Volcando estructura para tabla control_escolar.alumnos
CREATE TABLE IF NOT EXISTS `alumnos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero_control` varchar(80) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `apellido_paterno` varchar(80) NOT NULL,
  `apellido_materno` varchar(80) DEFAULT NULL,
  `fecha_nacimiento` date NOT NULL,
  `correo` varchar(80) NOT NULL,
  `telefono` varchar(80) NOT NULL,
  `semestre` int(11) NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `carrera_id` int(11) NOT NULL,
  `estatus` varchar(80) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_control` (`numero_control`),
  UNIQUE KEY `correo` (`correo`),
  KEY `carrera_id` (`carrera_id`),
  CONSTRAINT `1` FOREIGN KEY (`carrera_id`) REFERENCES `carreras` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.alumnos: ~8 rows (aproximadamente)
INSERT INTO `alumnos` (`id`, `numero_control`, `nombre`, `apellido_paterno`, `apellido_materno`, `fecha_nacimiento`, `correo`, `telefono`, `semestre`, `fecha_ingreso`, `carrera_id`, `estatus`, `foto`, `created_at`, `updated_in`) VALUES
	(1, '24690001', 'Juan', 'Pérez', 'Cruz', '2005-05-01', 'p1@example.org', '0000000001', 5, '2024-08-19', 1, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, '24690002', 'María', 'López', 'Mora', '2005-05-02', 'p2@example.org', '0000000002', 5, '2024-08-19', 1, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, '24690003', 'Pedro', 'García', 'Díaz', '2005-05-03', 'p3@example.org', '0000000003', 5, '2024-08-19', 1, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(4, '24690004', 'Ana', 'Ríos', 'Luna', '2005-05-04', 'p4@example.org', '0000000004', 5, '2024-08-19', 1, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(5, '24690005', 'Carlos', 'Soto', 'Peña', '2005-05-05', 'p5@example.org', '0000000005', 5, '2024-08-19', 2, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(6, '24690006', 'Laura', 'Ruiz', 'León', '2005-05-06', 'p6@example.org', '0000000006', 5, '2024-08-19', 2, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(7, '24690007', 'Luis', 'Vega', 'Gil', '2005-05-07', 'p7@example.org', '0000000007', 5, '2024-08-19', 2, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(8, '24690008', 'Eva', 'Lara', 'Rey', '2005-05-08', 'p8@example.org', '0000000008', 5, '2024-08-19', 2, 'Activo', NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(9, '2323244', 'fsfs', 'sgg', 'sgdg', '2027-01-08', 'gardasf@gmail.com', '12612+', 2, '2026-12-31', 1, 'Activo', NULL, '2026-12-15 17:26:11', '2026-12-15 10:26:11'),
	(10, '23590456', 'ojuan', 'awfw', 'dawwad', '2026-12-07', 'haiyf@gmail.com', '32224324', 3, '2027-01-05', 2, 'Activo', 'a968fa15b951548518175779d7367648.png', '2026-12-15 18:28:30', '2026-12-15 18:28:31');

-- Volcando estructura para tabla control_escolar.aulas
CREATE TABLE IF NOT EXISTS `aulas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(80) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `edificio` varchar(80) NOT NULL,
  `capacidad` int(11) NOT NULL,
  `tipo` varchar(80) NOT NULL,
  `proyector` tinyint(1) NOT NULL,
  `observaciones` text DEFAULT NULL,
  `activa` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.aulas: ~2 rows (aproximadamente)
INSERT INTO `aulas` (`id`, `clave`, `nombre`, `edificio`, `capacidad`, `tipo`, `proyector`, `observaciones`, `activa`, `created_at`, `updated_in`) VALUES
	(1, 'A1', 'Cómputo 1', 'A', 30, 'Laboratorio', 1, '30 equipos', 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, 'B1', 'Salón 1', 'B', 40, 'Aula', 0, NULL, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, '246', 'uiup', 'iuo', 5, 'Laboratorio', 0, 'uilp', 1, '2026-12-15 04:20:10', '2026-12-14 21:20:10'),
	(4, 'fdh', 'fghfgh', 'fhh', 2, 'Auditorio', 0, 'fghh', 1, '2026-12-15 17:12:54', '2026-12-15 10:12:54');

-- Volcando estructura para tabla control_escolar.calificaciones
CREATE TABLE IF NOT EXISTS `calificaciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unidad` int(11) NOT NULL,
  `calificacion` decimal(5,2) NOT NULL,
  `fecha_evaluacion` date NOT NULL,
  `tipo_evaluacion` varchar(80) NOT NULL,
  `oportunidad` int(11) NOT NULL,
  `observaciones` text DEFAULT NULL,
  `inscripcion_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `inscripcion_id` (`inscripcion_id`,`unidad`,`oportunidad`),
  CONSTRAINT `1` FOREIGN KEY (`inscripcion_id`) REFERENCES `inscripciones` (`id`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`calificacion` between 0 and 100)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.calificaciones: ~48 rows (aproximadamente)
INSERT INTO `calificaciones` (`id`, `unidad`, `calificacion`, `fecha_evaluacion`, `tipo_evaluacion`, `oportunidad`, `observaciones`, `inscripcion_id`, `created_at`, `updated_in`) VALUES
	(1, 1, 75.00, '2026-09-10', 'Ordinaria', 1, NULL, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, 2, 82.00, '2026-10-10', 'Ordinaria', 1, NULL, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, 3, 89.00, '2026-11-10', 'Ordinaria', 1, NULL, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(4, 1, 88.00, '2026-09-10', 'Ordinaria', 1, NULL, 2, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(5, 2, 95.00, '2026-10-10', 'Ordinaria', 1, NULL, 2, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(6, 3, 56.00, '2026-11-10', 'Ordinaria', 1, NULL, 2, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(7, 1, 55.00, '2026-09-10', 'Ordinaria', 1, NULL, 3, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(8, 2, 62.00, '2026-10-10', 'Ordinaria', 1, NULL, 3, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(9, 3, 69.00, '2026-11-10', 'Ordinaria', 1, NULL, 3, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(10, 1, 68.00, '2026-09-10', 'Ordinaria', 1, NULL, 4, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(11, 2, 75.00, '2026-10-10', 'Ordinaria', 1, NULL, 4, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(12, 3, 82.00, '2026-11-10', 'Ordinaria', 1, NULL, 4, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(13, 1, 81.00, '2026-09-10', 'Ordinaria', 1, NULL, 5, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(14, 2, 88.00, '2026-10-10', 'Ordinaria', 1, NULL, 5, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(15, 3, 95.00, '2026-11-10', 'Ordinaria', 1, NULL, 5, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(16, 1, 94.00, '2026-09-10', 'Ordinaria', 1, NULL, 6, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(17, 2, 55.00, '2026-10-10', 'Ordinaria', 1, NULL, 6, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(18, 3, 62.00, '2026-11-10', 'Ordinaria', 1, NULL, 6, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(19, 1, 61.00, '2026-09-10', 'Ordinaria', 1, NULL, 7, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(20, 2, 68.00, '2026-10-10', 'Ordinaria', 1, NULL, 7, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(21, 3, 75.00, '2026-11-10', 'Ordinaria', 1, NULL, 7, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(22, 1, 74.00, '2026-09-10', 'Ordinaria', 1, NULL, 8, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(23, 2, 81.00, '2026-10-10', 'Ordinaria', 1, NULL, 8, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(24, 3, 88.00, '2026-11-10', 'Ordinaria', 1, NULL, 8, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(25, 1, 87.00, '2026-09-10', 'Ordinaria', 1, NULL, 9, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(26, 2, 94.00, '2026-10-10', 'Ordinaria', 1, NULL, 9, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(27, 3, 55.00, '2026-11-10', 'Ordinaria', 1, NULL, 9, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(28, 1, 100.00, '2026-09-10', 'Ordinaria', 1, NULL, 10, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(29, 2, 61.00, '2026-10-10', 'Ordinaria', 1, NULL, 10, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(30, 3, 68.00, '2026-11-10', 'Ordinaria', 1, NULL, 10, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(31, 1, 67.00, '2026-09-10', 'Ordinaria', 1, NULL, 11, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(32, 2, 74.00, '2026-10-10', 'Ordinaria', 1, NULL, 11, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(33, 3, 81.00, '2026-11-10', 'Ordinaria', 1, NULL, 11, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(34, 1, 80.00, '2026-09-10', 'Ordinaria', 1, NULL, 12, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(35, 2, 87.00, '2026-10-10', 'Ordinaria', 1, NULL, 12, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(36, 3, 94.00, '2026-11-10', 'Ordinaria', 1, NULL, 12, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(37, 1, 93.00, '2026-09-10', 'Ordinaria', 1, NULL, 13, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(38, 2, 100.00, '2026-10-10', 'Ordinaria', 1, NULL, 13, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(39, 3, 61.00, '2026-11-10', 'Ordinaria', 1, NULL, 13, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(40, 1, 60.00, '2026-09-10', 'Ordinaria', 1, NULL, 14, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(41, 2, 67.00, '2026-10-10', 'Ordinaria', 1, NULL, 14, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(42, 3, 74.00, '2026-11-10', 'Ordinaria', 1, NULL, 14, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(43, 1, 73.00, '2026-09-10', 'Ordinaria', 1, NULL, 15, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(44, 2, 80.00, '2026-10-10', 'Ordinaria', 1, NULL, 15, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(45, 3, 87.00, '2026-11-10', 'Ordinaria', 1, NULL, 15, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(46, 1, 86.00, '2026-09-10', 'Ordinaria', 1, NULL, 16, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(47, 2, 93.00, '2026-10-10', 'Ordinaria', 1, NULL, 16, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(48, 3, 100.00, '2026-11-10', 'Ordinaria', 1, NULL, 16, '2026-12-12 13:25:26', '2026-12-12 13:25:26');

-- Volcando estructura para tabla control_escolar.carreras
CREATE TABLE IF NOT EXISTS `carreras` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(80) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `abreviatura` varchar(80) NOT NULL,
  `descripcion` text NOT NULL,
  `duracion` int(11) NOT NULL,
  `creditos` int(11) NOT NULL,
  `activa` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.carreras: ~3 rows (aproximadamente)
INSERT INTO `carreras` (`id`, `clave`, `nombre`, `abreviatura`, `descripcion`, `duracion`, `creditos`, `activa`, `created_at`, `updated_in`) VALUES
	(1, 'C01', 'Ingeniería en Sistemas Computacionales', 'ISC', 'Software y redes', 9, 260, 1, '2026-12-12 13:25:26', '2026-12-15 17:07:47'),
	(2, 'C02', 'Ingeniería Industrial', 'IIN', 'Procesos industriales', 9, 260, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, 'dsgd', 'isg', 'isg', 'saff', 2, 4, 0, '2026-12-15 17:08:15', '2026-12-15 10:08:15');

-- Volcando estructura para tabla control_escolar.departamentos
CREATE TABLE IF NOT EXISTS `departamentos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(80) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `descripcion` text NOT NULL,
  `ubicacion` varchar(80) NOT NULL,
  `extension` varchar(80) NOT NULL,
  `correo` varchar(80) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.departamentos: ~2 rows (aproximadamente)
INSERT INTO `departamentos` (`id`, `clave`, `nombre`, `descripcion`, `ubicacion`, `extension`, `correo`, `activo`, `created_at`, `updated_in`) VALUES
	(1, 'D01', 'Sistemas', 'Docencia en informática', 'Edificio A', '101', 'sis@example.org', 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, 'D02', 'Industrial', 'Docencia en procesos', 'Edificio B', '102', 'ind@example.org', 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26');

-- Volcando estructura para tabla control_escolar.docentes
CREATE TABLE IF NOT EXISTS `docentes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero_empleado` varchar(80) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `apellido_paterno` varchar(80) NOT NULL,
  `apellido_materno` varchar(80) DEFAULT NULL,
  `fecha_nacimiento` date NOT NULL,
  `correo` varchar(80) NOT NULL,
  `telefono` varchar(80) NOT NULL,
  `grado_academico` varchar(80) NOT NULL,
  `departamento_id` int(11) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_empleado` (`numero_empleado`),
  UNIQUE KEY `correo` (`correo`),
  KEY `departamento_id` (`departamento_id`),
  CONSTRAINT `1` FOREIGN KEY (`departamento_id`) REFERENCES `departamentos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.docentes: ~4 rows (aproximadamente)
INSERT INTO `docentes` (`id`, `numero_empleado`, `nombre`, `apellido_paterno`, `apellido_materno`, `fecha_nacimiento`, `correo`, `telefono`, `grado_academico`, `departamento_id`, `activo`, `foto`, `created_at`, `updated_in`) VALUES
	(1, 'E01', 'José', 'Silva', 'Paz', '1985-05-09', 'p9@example.org', '0000000009', 'Maestría', 1, 1, NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, 'E02', 'Diana', 'Solís', 'Cano', '1985-05-10', 'p10@example.org', '0000000010', 'Maestría', 1, 1, NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, 'E03', 'Elena', 'Díaz', 'Vera', '1985-05-11', 'p11@example.org', '0000000011', 'Maestría', 2, 1, NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(4, 'E04', 'Raúl', 'Ponce', 'Solís', '1985-05-12', 'p12@example.org', '0000000012', 'Maestría', 2, 1, NULL, '2026-12-12 13:25:26', '2026-12-12 13:25:26');

-- Volcando estructura para tabla control_escolar.grupos
CREATE TABLE IF NOT EXISTS `grupos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(80) NOT NULL,
  `cupo` int(11) NOT NULL,
  `turno` varchar(80) NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `dias` varchar(80) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `docente_id` int(11) NOT NULL,
  `periodo_id` int(11) NOT NULL,
  `aula_id` int(11) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `periodo_id` (`periodo_id`,`clave`),
  KEY `materia_id` (`materia_id`),
  KEY `docente_id` (`docente_id`),
  KEY `aula_id` (`aula_id`),
  CONSTRAINT `1` FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`),
  CONSTRAINT `2` FOREIGN KEY (`docente_id`) REFERENCES `docentes` (`id`),
  CONSTRAINT `3` FOREIGN KEY (`periodo_id`) REFERENCES `periodos` (`id`),
  CONSTRAINT `4` FOREIGN KEY (`aula_id`) REFERENCES `aulas` (`id`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`hora_fin` > `hora_inicio`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.grupos: ~4 rows (aproximadamente)
INSERT INTO `grupos` (`id`, `clave`, `cupo`, `turno`, `hora_inicio`, `hora_fin`, `dias`, `materia_id`, `docente_id`, `periodo_id`, `aula_id`, `activo`, `created_at`, `updated_in`) VALUES
	(1, 'G01', 25, 'Matutino', '08:00:00', '10:00:00', 'Lunes y miércoles', 1, 1, 1, 1, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, 'G02', 25, 'Matutino', '08:00:00', '10:00:00', 'Martes y jueves', 2, 2, 1, 1, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, 'G03', 25, 'Matutino', '08:00:00', '10:00:00', 'Lunes y miércoles', 3, 3, 1, 2, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(4, 'G04', 25, 'Matutino', '08:00:00', '10:00:00', 'Martes y jueves', 4, 4, 1, 2, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26');

-- Volcando estructura para tabla control_escolar.inscripciones
CREATE TABLE IF NOT EXISTS `inscripciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `folio` varchar(80) NOT NULL,
  `fecha_inscripcion` date NOT NULL,
  `tipo_curso` varchar(80) NOT NULL,
  `estatus` varchar(80) NOT NULL,
  `observaciones` text DEFAULT NULL,
  `fecha_baja` date DEFAULT NULL,
  `alumno_id` int(11) NOT NULL,
  `grupo_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `folio` (`folio`),
  UNIQUE KEY `alumno_id` (`alumno_id`,`grupo_id`),
  KEY `grupo_id` (`grupo_id`),
  CONSTRAINT `1` FOREIGN KEY (`alumno_id`) REFERENCES `alumnos` (`id`),
  CONSTRAINT `2` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.inscripciones: ~16 rows (aproximadamente)
INSERT INTO `inscripciones` (`id`, `folio`, `fecha_inscripcion`, `tipo_curso`, `estatus`, `observaciones`, `fecha_baja`, `alumno_id`, `grupo_id`, `created_at`, `updated_in`) VALUES
	(1, 'INS-001', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 1, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, 'INS-002', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 1, 2, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, 'INS-003', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 2, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(4, 'INS-004', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 2, 2, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(5, 'INS-005', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 3, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(6, 'INS-006', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 3, 2, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(7, 'INS-007', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 4, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(8, 'INS-008', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 4, 2, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(9, 'INS-009', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 5, 3, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(10, 'INS-010', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 5, 4, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(11, 'INS-011', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 6, 3, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(12, 'INS-012', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 6, 4, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(13, 'INS-013', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 7, 3, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(14, 'INS-014', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 7, 4, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(15, 'INS-015', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 8, 3, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(16, 'INS-016', '2026-08-12', 'Ordinario', 'Inscrito', NULL, NULL, 8, 4, '2026-12-12 13:25:26', '2026-12-12 13:25:26');

-- Volcando estructura para tabla control_escolar.materias
CREATE TABLE IF NOT EXISTS `materias` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(80) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `descripcion` text NOT NULL,
  `creditos` int(11) NOT NULL,
  `horas_teoricas` int(11) NOT NULL,
  `horas_practicas` int(11) NOT NULL,
  `semestre` int(11) NOT NULL,
  `carrera_id` int(11) NOT NULL,
  `activa` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`),
  KEY `carrera_id` (`carrera_id`),
  CONSTRAINT `1` FOREIGN KEY (`carrera_id`) REFERENCES `carreras` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.materias: ~4 rows (aproximadamente)
INSERT INTO `materias` (`id`, `clave`, `nombre`, `descripcion`, `creditos`, `horas_teoricas`, `horas_practicas`, `semestre`, `carrera_id`, `activa`, `created_at`, `updated_in`) VALUES
	(1, 'M01', 'Programación Web', 'Aplicaciones MVC', 5, 2, 3, 5, 1, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, 'M02', 'Bases de Datos', 'Consultas SQL', 5, 2, 3, 5, 1, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(3, 'M03', 'Calidad', 'Control estadístico', 5, 2, 3, 5, 2, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(4, 'M04', 'Logística', 'Gestión de inventarios', 5, 2, 3, 5, 2, 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26');

-- Volcando estructura para tabla control_escolar.periodos
CREATE TABLE IF NOT EXISTS `periodos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(80) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `inicio_inscripciones` date NOT NULL,
  `fin_inscripciones` date NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_in` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla control_escolar.periodos: ~2 rows (aproximadamente)
INSERT INTO `periodos` (`id`, `clave`, `nombre`, `fecha_inicio`, `fecha_fin`, `inicio_inscripciones`, `fin_inscripciones`, `activo`, `created_at`, `updated_in`) VALUES
	(1, '26B', 'Agosto-Diciembre 2026', '2026-08-17', '2026-12-18', '2026-08-10', '2026-08-14', 1, '2026-12-12 13:25:26', '2026-12-12 13:25:26'),
	(2, '27A', 'Enero-Junio 2027', '2027-01-25', '2027-06-11', '2027-01-18', '2027-01-22', 0, '2026-12-12 13:25:26', '2026-12-12 13:25:26');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
