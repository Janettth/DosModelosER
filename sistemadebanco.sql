-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-09-2025 a las 07:12:03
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
-- Base de datos: `sistemadebanco`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `Domicilio_cliente` int(10) NOT NULL,
  `Num_cliente` int(15) NOT NULL,
  `Apellido_cliente` varchar(50) NOT NULL,
  `Ciudad_cliente` varchar(50) NOT NULL,
  `Cel_cliente` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`Domicilio_cliente`, `Num_cliente`, `Apellido_cliente`, `Ciudad_cliente`, `Cel_cliente`) VALUES
(10, 1, 'Juárez Mata', 'Guadalajara', 3450981),
(11, 2, 'Gómez Herrera', 'Cd.Juárez', 5632314),
(12, 3, 'Montes Castro', 'Monterrey', 6782314),
(13, 4, 'Camacho Zapata', 'Obregón', 6780923),
(14, 5, 'Justo Campos', 'Puebla', 6458723);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuentas`
--

CREATE TABLE `cuentas` (
  `Num_cuenta` int(10) NOT NULL,
  `Saldo_cuenta` int(15) NOT NULL,
  `Domicilio_cliente01` int(15) NOT NULL,
  `Direccion_cliente` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `cuentas`
--

INSERT INTO `cuentas` (`Num_cuenta`, `Saldo_cuenta`, `Domicilio_cliente01`, `Direccion_cliente`) VALUES
(231098, 17000, 10, 'Margarita masa #45 col. Portales'),
(234598, 60000, 11, 'Girasol #10 col. Flores'),
(782309, 20000, 14, 'Puerto Espino #12 col. Bonita'),
(782345, 30000, 12, 'Calle mora #20 col. Mermelada'),
(789045, 34000, 13, 'Valle verde #56 col. Campos');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`Domicilio_cliente`);

--
-- Indices de la tabla `cuentas`
--
ALTER TABLE `cuentas`
  ADD PRIMARY KEY (`Num_cuenta`),
  ADD KEY `Domicilio_cliente01` (`Domicilio_cliente01`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cuentas`
--
ALTER TABLE `cuentas`
  ADD CONSTRAINT `cuentas_ibfk_1` FOREIGN KEY (`Domicilio_cliente01`) REFERENCES `clientes` (`Domicilio_cliente`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
