-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-09-2025 a las 07:11:54
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `condominio`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `depto`
--

CREATE TABLE `depto` (
  `Codigo` int(10) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `Director` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `depto`
--

INSERT INTO `depto` (`Codigo`, `nombre`, `Director`) VALUES
(234567, 'Las plantas', 'Enrique Castro Castro'),
(454647, 'Los Moros', 'Alondras Juárez López'),
(457578, 'Las Estrellas', 'Alfono Ángeles Herrera'),
(566730, 'Las lucrecias', 'Juana de luna Montes'),
(789234, 'Las flores de rio', 'Antonio Sanchez Mata');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `Curp` int(10) NOT NULL,
  `NombreE` varchar(45) NOT NULL,
  `Cat` varchar(45) NOT NULL,
  `Ded` varchar(45) NOT NULL,
  `Codigo1` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`Curp`, `NombreE`, `Cat`, `Ded`, `Codigo1`) VALUES
(1290, 'Flor de Campo', 'Adminitrador', 'Diseñador', 234567),
(2345, 'Fernando Álvarez', 'Auxiliar', 'Secretraio', 789234),
(4509, 'Braulio Mota', 'Auxiliar', 'Asistente', 566730),
(4567, 'Alicia Villa', 'Adminitrador', 'Director', 457578),
(8756, 'Camilia Fuentes', 'Ingeniero', 'Sistemas', 454647);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `depto`
--
ALTER TABLE `depto`
  ADD PRIMARY KEY (`Codigo`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`Curp`),
  ADD KEY `Codigo1` (`Codigo1`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD CONSTRAINT `empleados_ibfk_1` FOREIGN KEY (`Codigo1`) REFERENCES `depto` (`Codigo`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
