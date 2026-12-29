-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 19-08-2026 a las 01:29:49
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
-- Base de datos: `zoe_php`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `articulos`
--

CREATE TABLE `articulos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `cod_articulo` varchar(50) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `lote` varchar(50) DEFAULT NULL,
  `envase` varchar(50) DEFAULT NULL,
  `cantidad` int(11) DEFAULT 0,
  `proveedor` varchar(150) DEFAULT NULL,
  `unidades_caja` int(11) DEFAULT NULL,
  `precio_unidad` decimal(10,2) DEFAULT NULL,
  `compra_sin_iva` decimal(10,6) DEFAULT NULL,
  `compra_con_iva` decimal(10,2) DEFAULT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `porcentaje_iva` decimal(5,2) DEFAULT NULL,
  `venta_sin_iva` decimal(10,6) DEFAULT NULL,
  `venta_con_iva` decimal(10,2) DEFAULT NULL,
  `precio2` decimal(10,2) DEFAULT NULL,
  `precio3` decimal(10,2) DEFAULT NULL,
  `precio4` decimal(10,2) DEFAULT NULL,
  `vencimiento` date DEFAULT NULL,
  `ultima_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `estado` varchar(20) DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `articulos`
--

INSERT INTO `articulos` (`id`, `nombre`, `cod_articulo`, `categoria`, `lote`, `envase`, `cantidad`, `proveedor`, `unidades_caja`, `precio_unidad`, `compra_sin_iva`, `compra_con_iva`, `marca`, `porcentaje_iva`, `venta_sin_iva`, `venta_con_iva`, `precio2`, `precio3`, `precio4`, `vencimiento`, `ultima_actualizacion`, `estado`) VALUES
(1, 'EJEMPLO', '1', 'ARTICULOS', '', 'UNIDAD', 115, 'SIN PROVEEDOR', 1, 0.00, 4.347826, 5.00, '', 15.00, 8.695652, 10.00, 9.95, 9.90, 9.85, NULL, '2026-08-18 18:27:47', 'ACTIVO'),
(2, 'EJEMPLO 2', '2', 'ARTICULOS', '', 'UNIDAD', 91, 'SIN PROVEEDOR', 1, 0.00, 1.000000, 1.00, '', 0.00, 1.500000, 1.50, 0.00, 0.00, 0.00, NULL, '2026-08-13 14:40:14', 'ACTIVO'),
(3, 'EJEMPLO 3', '3', 'ARTICULOS', '', 'UNIDAD', 91, 'SIN PROVEEDOR', 1, 0.00, 0.952381, 1.00, '', 5.00, 1.428571, 1.50, 0.00, 0.00, 0.00, NULL, '2026-08-13 14:40:14', 'ACTIVO'),
(4, 'EJEMPLO 4', '4', 'ARTICULOS', '', 'CAJA', 89, 'SIN PROVEEDOR', 12, 0.10, 4.629630, 5.00, '', 8.00, 6.481481, 7.00, 6.50, 0.00, 0.00, NULL, '2026-08-13 18:00:13', 'ACTIVO'),
(5, 'EJEMPLO5', '5', 'ARTICULOS', '', 'UNIDAD', 200, 'SIN PROVEEDOR', 1, 0.00, 8.695652, 10.00, '', 15.00, 13.043478, 15.00, 0.00, 0.00, 0.00, NULL, '2026-08-13 18:02:18', 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `cod_categoria` int(11) NOT NULL,
  `nombre` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `estado` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`cod_categoria`, `nombre`, `estado`) VALUES
(1, 'ARTICULOS', 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `cod_cliente` int(11) NOT NULL,
  `nombres` varchar(150) NOT NULL,
  `localidad` varchar(100) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `canton` varchar(100) DEFAULT NULL,
  `ci_ruc` varchar(20) NOT NULL,
  `tipo_identificacion` varchar(50) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVO'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`cod_cliente`, `nombres`, `localidad`, `direccion`, `telefono`, `provincia`, `canton`, `ci_ruc`, `tipo_identificacion`, `correo`, `estado`) VALUES
(1, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'CAYAMBE', 'SUCRE E335 Y ROCAFUERTE', '0960229717', 'PICHINCHA', 'CAYAMBE', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', 'ACTIVO'),
(8, 'VIVAS GARCIA DAYANNA EVELYN', '', '', '', '', '', '1727251751', 'CEDULA', '', 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_ventas`
--

CREATE TABLE `detalle_ventas` (
  `id` int(11) NOT NULL,
  `venta_id` int(11) NOT NULL,
  `articulo_id` int(11) DEFAULT NULL,
  `codigo_articulo` varchar(50) DEFAULT NULL,
  `nombre_articulo` varchar(100) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `envase` varchar(50) DEFAULT NULL,
  `cantidad` decimal(10,2) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  `precio_total` decimal(10,2) DEFAULT NULL,
  `porcentaje_iva` decimal(5,2) DEFAULT NULL,
  `iva_valor` decimal(10,2) DEFAULT NULL,
  `descuento_porcentaje` decimal(5,2) DEFAULT 0.00,
  `descuento_valor` decimal(10,2) DEFAULT 0.00,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `tipo_venta` varchar(20) DEFAULT NULL,
  `unidades_caja` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_ventas`
--

INSERT INTO `detalle_ventas` (`id`, `venta_id`, `articulo_id`, `codigo_articulo`, `nombre_articulo`, `categoria`, `marca`, `envase`, `cantidad`, `precio_unitario`, `precio_total`, `porcentaje_iva`, `iva_valor`, `descuento_porcentaje`, `descuento_valor`, `subtotal`, `tipo_venta`, `unidades_caja`, `created_at`) VALUES
(1, 1, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 17:42:45'),
(2, 2, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 17:45:57'),
(3, 3, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 17:49:33'),
(4, 4, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 17:59:32'),
(5, 5, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 18:03:46'),
(6, 6, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 18:06:58'),
(7, 7, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 18:10:23'),
(8, 8, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 18:25:01'),
(9, 9, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 18:28:12'),
(10, 10, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 18:47:06'),
(11, 11, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-12 23:50:26'),
(12, 12, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:09:13'),
(13, 13, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:16:21'),
(14, 14, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:30:50'),
(15, 15, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:37:27'),
(16, 16, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:44:01'),
(17, 17, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:44:09'),
(18, 18, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:49:44'),
(19, 19, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:53:02'),
(20, 20, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 00:55:38'),
(21, 21, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 01:43:50'),
(22, 22, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 01:48:10'),
(23, 23, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 01:58:11'),
(24, 24, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:03:03'),
(25, 25, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:05:56'),
(26, 26, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:11:08'),
(27, 27, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:15:48'),
(28, 28, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:18:33'),
(29, 29, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:20:02'),
(30, 30, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:21:07'),
(31, 31, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:22:39'),
(32, 32, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:23:30'),
(33, 33, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:24:23'),
(34, 34, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:26:15'),
(35, 35, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:28:30'),
(36, 36, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:30:17'),
(37, 37, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:32:00'),
(38, 38, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:33:02'),
(39, 39, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:34:27'),
(40, 40, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:35:46'),
(41, 41, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:36:28'),
(42, 42, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:45:25'),
(43, 43, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:47:15'),
(44, 44, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:51:52'),
(45, 45, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 02:52:50'),
(46, 46, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:41:50'),
(47, 47, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:45:13'),
(48, 48, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:45:32'),
(49, 48, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 16:45:32'),
(50, 48, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 16:45:32'),
(51, 48, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 16:45:32'),
(52, 49, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:47:02'),
(53, 50, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:47:52'),
(54, 51, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:48:57'),
(55, 52, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:51:22'),
(56, 53, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:52:02'),
(57, 54, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:53:23'),
(58, 55, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:54:16'),
(59, 56, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:55:16'),
(60, 57, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:56:35'),
(61, 58, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:57:14'),
(62, 59, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:57:36'),
(63, 60, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:58:13'),
(64, 61, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:58:43'),
(65, 62, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 16:59:00'),
(66, 63, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:00:13'),
(67, 64, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 17:03:01'),
(68, 65, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:03:13'),
(69, 66, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:04:04'),
(70, 67, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:04:28'),
(71, 68, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 17:07:52'),
(72, 69, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:09:28'),
(73, 69, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 17:09:28'),
(74, 69, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 17:09:28'),
(75, 69, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 17:09:28'),
(76, 70, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:12:25'),
(77, 70, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 17:12:25'),
(78, 70, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 17:12:25'),
(79, 70, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 17:12:25'),
(80, 71, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:12:39'),
(81, 72, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:15:04'),
(82, 73, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:15:26'),
(83, 73, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 17:15:26'),
(84, 73, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 17:15:26'),
(85, 73, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 17:15:26'),
(86, 74, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:47:24'),
(87, 74, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 17:47:24'),
(88, 74, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 17:47:24'),
(89, 74, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 17:47:24'),
(90, 75, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 17:53:37'),
(91, 75, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 17:53:37'),
(92, 75, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 17:53:37'),
(93, 75, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 17:53:37'),
(94, 76, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:00:02'),
(95, 76, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 18:00:02'),
(96, 76, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 18:00:02'),
(97, 76, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 18:00:02'),
(98, 77, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:13:00'),
(99, 78, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:13:35'),
(100, 79, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:31:25'),
(101, 80, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:31:45'),
(102, 81, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:32:40'),
(103, 82, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:33:03'),
(104, 83, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:37:14'),
(105, 84, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:37:24'),
(106, 85, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:39:30'),
(107, 86, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 18:40:09'),
(108, 86, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 18:40:09'),
(109, 86, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 18:40:09'),
(110, 86, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 18:40:09'),
(111, 87, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 19:29:39'),
(112, 88, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 19:30:15'),
(113, 89, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 19:39:34'),
(114, 90, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 19:40:14'),
(115, 90, 2, '2', 'EJEMPLO 2', NULL, NULL, NULL, 1.00, 1.50, 1.50, 0.00, 0.00, 0.00, 0.00, 1.50, 'unidad', 1, '2026-08-13 19:40:14'),
(116, 90, 3, '3', 'EJEMPLO 3', NULL, NULL, NULL, 1.00, 1.50, 1.50, 5.00, 0.07, 0.00, 0.00, 1.43, 'unidad', 1, '2026-08-13 19:40:14'),
(117, 90, 4, '4', 'EJEMPLO 4', NULL, NULL, NULL, 1.00, 7.00, 7.00, 8.00, 0.52, 0.00, 0.00, 6.48, 'unidad', 12, '2026-08-13 19:40:14'),
(118, 91, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-13 21:08:37'),
(119, 92, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 21:10:20'),
(120, 93, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 21:19:58'),
(121, 94, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 21:33:58'),
(122, 95, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 21:39:00'),
(123, 96, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 21:43:26'),
(124, 97, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:29:29'),
(125, 98, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:32:55'),
(126, 99, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:40:12'),
(127, 100, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:40:16'),
(128, 101, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:42:39'),
(129, 102, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:42:42'),
(130, 103, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:42:55'),
(131, 104, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:46:38'),
(132, 105, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:48:40'),
(133, 106, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:51:10'),
(134, 107, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:51:19'),
(135, 108, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:54:24'),
(136, 109, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 22:58:14'),
(137, 110, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 23:04:37'),
(138, 111, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-17 23:04:46'),
(160, 133, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 19:05:50'),
(171, 144, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 22:55:30'),
(172, 145, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 23:03:32'),
(173, 146, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 23:08:52'),
(174, 147, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 23:19:27'),
(175, 148, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 23:21:52'),
(176, 149, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 23:24:09'),
(177, 150, 1, '1', 'EJEMPLO', NULL, NULL, NULL, 1.00, 10.00, 10.00, 15.00, 1.30, 0.00, 0.00, 8.70, 'unidad', 1, '2026-08-18 23:27:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_ventas_eliminadas`
--

CREATE TABLE `detalle_ventas_eliminadas` (
  `id` int(11) NOT NULL,
  `venta_eliminada_id` int(11) NOT NULL,
  `articulo_id` int(11) DEFAULT NULL,
  `codigo_articulo` varchar(50) DEFAULT NULL,
  `nombre_articulo` varchar(100) DEFAULT NULL,
  `cantidad` decimal(10,2) DEFAULT 0.00,
  `precio_unitario` decimal(10,2) DEFAULT 0.00,
  `precio_total` decimal(10,2) DEFAULT 0.00,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `usuario_elimino_id` int(11) DEFAULT NULL,
  `fecha_eliminacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id_empresa` int(11) NOT NULL,
  `nombre_titular` varchar(150) DEFAULT NULL,
  `nombre_empresa` varchar(150) NOT NULL,
  `ruc` varchar(13) NOT NULL,
  `tipo_contribuyente` varchar(100) DEFAULT 'REGIMEN GENERAL',
  `direccion` text DEFAULT NULL,
  `localidad` varchar(100) DEFAULT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo_zoe` varchar(100) DEFAULT NULL,
  `pass_correo` varchar(255) DEFAULT NULL,
  `imagen_nombre` varchar(255) DEFAULT NULL,
  `ruta_imagen` varchar(255) DEFAULT NULL,
  `obliga_contabilidad` enum('SI','NO') DEFAULT 'NO',
  `punto_venta` int(3) DEFAULT 1,
  `inicio_actividades` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id_empresa`, `nombre_titular`, `nombre_empresa`, `ruc`, `tipo_contribuyente`, `direccion`, `localidad`, `provincia`, `telefono`, `correo_zoe`, `pass_correo`, `imagen_nombre`, `ruta_imagen`, `obliga_contabilidad`, `punto_venta`, `inicio_actividades`) VALUES
(1, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'DIEDAY SOFT.', '1721928461001', 'REGIMEN GENERAL', 'Calle Sucre E335 y Rocafuerte', 'CAYAMBE', 'PICHINCHA', '0960229717', 'facturacionzoe@gmail.com', 'okutyhzzrfqygmcb', 'logo_20260417_225135.png', 'empresa/logo_20260417_225135.png', 'NO', 1, '0000-00-00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envases`
--

CREATE TABLE `envases` (
  `cod_envase` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `estado` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `envases`
--

INSERT INTO `envases` (`cod_envase`, `nombre`, `estado`) VALUES
(1, 'UNIDAD', 'ACTIVO'),
(2, 'CAJA', 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `id_venta` int(11) NOT NULL,
  `cod_factura` varchar(50) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `cod_cliente` varchar(20) NOT NULL,
  `nombre_razon` varchar(255) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `cod_usuario` varchar(20) NOT NULL,
  `tipo_pago` varchar(50) DEFAULT NULL,
  `tipo_factura` varchar(50) DEFAULT NULL,
  `numero_electronica` varchar(50) DEFAULT NULL,
  `clave_acceso` varchar(50) DEFAULT NULL,
  `subtotal_sin_iva` decimal(12,4) DEFAULT 0.0000,
  `total_articulos_con_iva` decimal(12,4) DEFAULT 0.0000,
  `total_articulos_sin_iva` decimal(12,4) DEFAULT 0.0000,
  `total_iva` decimal(12,4) DEFAULT 0.0000,
  `descuento_general` decimal(12,4) DEFAULT 0.0000,
  `total_venta` decimal(12,4) DEFAULT 0.0000,
  `mensaje_sri` text DEFAULT NULL,
  `estado_sri` varchar(25) DEFAULT NULL,
  `forma_pago` varchar(5) DEFAULT NULL,
  `observacion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `formas_pago_sri`
--

CREATE TABLE `formas_pago_sri` (
  `cod_pago` varchar(10) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `estado` varchar(1) DEFAULT 'A'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `formas_pago_sri`
--

INSERT INTO `formas_pago_sri` (`cod_pago`, `nombre`, `estado`) VALUES
('01', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', 'A'),
('02', 'TARJETA DE DÉBITO', 'A'),
('03', 'DINERO ELECTRÓNICO', 'A'),
('04', 'TARJETA PREPAGO', 'A'),
('05', 'TARJETA DE CRÉDITO', 'A'),
('06', 'OTROS CON UTILIZACIÓN DEL SISTEMA FINANCIERO', 'A'),
('07', 'ENDOSO DE TÍTULOS', 'A');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gastos`
--

CREATE TABLE `gastos` (
  `cod_gasto` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `descripcion` varchar(500) NOT NULL,
  `monto` double(11,2) NOT NULL,
  `estado` varchar(200) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `gastos`
--

INSERT INTO `gastos` (`cod_gasto`, `fecha`, `descripcion`, `monto`, `estado`) VALUES
(1, '2026-06-29', 'EJEMPLO', 10.00, 'ACTIVO'),
(5, '2026-08-14', 'prueba', 20.00, 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `iva`
--

CREATE TABLE `iva` (
  `cod_iva` int(11) NOT NULL,
  `iva` double(11,4) DEFAULT NULL,
  `porcentaje_iva` double DEFAULT NULL,
  `variable_iva` double DEFAULT NULL,
  `estado` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `id_iva` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `tarifa` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `iva`
--

INSERT INTO `iva` (`cod_iva`, `iva`, `porcentaje_iva`, `variable_iva`, `estado`, `id_iva`, `tarifa`) VALUES
(1, 15.0000, 15, NULL, 'activo', '4', '15'),
(2, 0.0000, 0, NULL, 'activo', '0', '0'),
(3, 5.0000, 5, NULL, 'activo', '5', '5'),
(4, 12.0000, 12, NULL, 'activo', '2', '12'),
(5, 8.0000, 8, NULL, 'activo', '8', '8');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `id_proveedor` int(11) NOT NULL,
  `empresa` varchar(255) NOT NULL,
  `contribuyente` varchar(100) DEFAULT NULL,
  `ci_ruc` varchar(20) NOT NULL,
  `provincia` varchar(100) DEFAULT NULL,
  `canton` varchar(100) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'ACTIVO'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`id_proveedor`, `empresa`, `contribuyente`, `ci_ruc`, `provincia`, `canton`, `direccion`, `telefono`, `estado`) VALUES
(1, 'SIN PROVEEDOR', 'Consumidor Final', '0000000000', '', '', '', '0000000000', 'ACTIVO'),
(2, 'DIEDAY SOFT.', 'RUC', '17219284961001', 'Pichincha', 'Cayambe', 'Calle Sucre E335 y Rocafuerte', '0960229717', 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `referencia_factura`
--

CREATE TABLE `referencia_factura` (
  `cod_factura` varchar(50) NOT NULL,
  `cod_articulo` varchar(50) NOT NULL,
  `valor_unitario` decimal(18,2) DEFAULT NULL,
  `valor_total` decimal(18,2) DEFAULT NULL,
  `nombre_art` varchar(150) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `total` decimal(18,2) DEFAULT NULL,
  `compra_sin_iva` decimal(18,2) DEFAULT NULL,
  `compra_con_iva` decimal(18,2) DEFAULT NULL,
  `porcetaje_iva` decimal(5,2) DEFAULT NULL,
  `envase` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sri_ambientes`
--

CREATE TABLE `sri_ambientes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `codigo` char(1) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `url_autorizacion` varchar(255) NOT NULL,
  `url_recepcion` varchar(255) NOT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sri_ambientes`
--

INSERT INTO `sri_ambientes` (`id`, `nombre`, `codigo`, `descripcion`, `url_autorizacion`, `url_recepcion`, `estado`) VALUES
(1, 'Pruebas', '1', 'Ambiente de pruebas SRI', 'https://celcer.sri.gob.ec/comprobantes-electronicos-ws/AutorizacionComprobantesOffline?wsdl', 'https://celcer.sri.gob.ec/comprobantes-electronicos-ws/RecepcionComprobantesOffline?wsdl', 'activo'),
(2, 'Producción', '2', 'Ambiente de producción SRI', 'https://cel.sri.gob.ec/comprobantes-electronicos-ws/AutorizacionComprobantes?wsdl', 'https://cel.sri.gob.ec/comprobantes-electronicos-ws/RecepcionComprobantes?wsdl', 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sri_comprobantes`
--

CREATE TABLE `sri_comprobantes` (
  `id` int(11) NOT NULL,
  `venta_id` int(11) NOT NULL,
  `tipo_comprobante` enum('factura','nota_credito','nota_debito','guia_remision') NOT NULL DEFAULT 'factura',
  `clave_acceso` varchar(49) NOT NULL,
  `numero_comprobante` varchar(50) NOT NULL,
  `establecimiento` varchar(3) NOT NULL,
  `punto_emision` varchar(3) NOT NULL,
  `secuencia` varchar(9) NOT NULL,
  `fecha_emision` datetime NOT NULL,
  `total_sin_iva` decimal(14,2) DEFAULT 0.00,
  `total_iva` decimal(14,2) DEFAULT 0.00,
  `total_con_iva` decimal(14,2) DEFAULT 0.00,
  `estado_sri` enum('pendiente','enviado','autorizado','rechazado','error') DEFAULT 'pendiente',
  `mensaje_sri` text DEFAULT NULL,
  `xml_firmado` longtext DEFAULT NULL,
  `ruta_xml` varchar(255) DEFAULT NULL,
  `ruta_xml_respuesta` varchar(255) DEFAULT NULL,
  `xml_respuesta` longtext DEFAULT NULL,
  `numero_autorizacion` varchar(37) DEFAULT NULL,
  `fecha_autorizacion` datetime DEFAULT NULL,
  `fecha_envio` datetime DEFAULT NULL,
  `intentos_envio` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sri_comprobantes`
--

INSERT INTO `sri_comprobantes` (`id`, `venta_id`, `tipo_comprobante`, `clave_acceso`, `numero_comprobante`, `establecimiento`, `punto_emision`, `secuencia`, `fecha_emision`, `total_sin_iva`, `total_iva`, `total_con_iva`, `estado_sri`, `mensaje_sri`, `xml_firmado`, `ruta_xml`, `ruta_xml_respuesta`, `xml_respuesta`, `numero_autorizacion`, `fecha_autorizacion`, `fecha_envio`, `intentos_envio`, `created_at`, `updated_at`) VALUES
(1, 146, 'factura', '180826180852019999999999999100100100000000315', '', '001', '001', '000000003', '2026-08-18 18:08:52', 0.00, 0.00, 0.00, 'autorizado', 'Simulación SRI', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<factura xmlns=\"http://www.sri.gob.ec/sri/41\" id=\"comprobante\" version=\"2.0.0\">\n  <infoTributaria>\n    <ambiente>1</ambiente>\n    <tipoEmision>1</tipoEmision>\n    <razonSocial/>\n    <nombreComercial/>\n    <ruc/>\n    <claveAcceso>180826180852019999999999999100100100000000315</claveAcceso>\n    <codDoc>01</codDoc>\n    <estab>001</estab>\n    <ptoEmi>001</ptoEmi>\n    <secuencial>000000003</secuencial>\n    <dirMatriz/>\n  </infoTributaria>\n  <infoFactura>\n    <fechaEmision>18/08/2026</fechaEmision>\n    <dirEstablecimiento/>\n    <tipoIdentificacionComprador>05</tipoIdentificacionComprador>\n    <identificacionComprador>1721928461</identificacionComprador>\n    <razonSocialComprador>DIEGO SEBASTIAN DARQUEA ARGUERO</razonSocialComprador>\n    <correoComprador>diego.darquea@gmail.com</correoComprador>\n    <totalSinImpuestos>8.70</totalSinImpuestos>\n    <totalConImpuestos>\n      <totalImpuesto>\n        <codigo>2</codigo>\n        <codigoPorcentaje>4</codigoPorcentaje>\n        <tarifa>15.00</tarifa>\n        <baseImponible>8.70</baseImponible>\n        <valor>1.30</valor>\n      </totalImpuesto>\n    </totalConImpuestos>\n    <importeTotal>10.00</importeTotal>\n    <moneda>DOLAR</moneda>\n    <pagos>\n      <pago>\n        <formaPago>01</formaPago>\n        <total>10.00</total>\n        <plazo>0</plazo>\n        <unidadTiempo/>\n      </pago>\n    </pagos>\n  </infoFactura>\n  <detalles>\n    <detalle>\n      <codigoPrincipal>1</codigoPrincipal>\n      <descripcion>EJEMPLO</descripcion>\n      <cantidad>1.00</cantidad>\n      <precioUnitario>8.70</precioUnitario>\n      <precioTotalSinImpuesto>8.70</precioTotalSinImpuesto>\n      <impuestos>\n        <impuesto>\n          <codigo>2</codigo>\n          <codigoPorcentaje>4</codigoPorcentaje>\n          <tarifa>15.00</tarifa>\n          <baseImponible>8.70</baseImponible>\n          <valor>1.30</valor>\n        </impuesto>\n      </impuestos>\n    </detalle>\n  </detalles>\n  <infoAdicional>\n    <campoAdicional nombre=\"Observaciones\"/>\n  </infoAdicional>\n  <ds:Signature xmlns:ds=\"http://www.w3.org/2000/09/xmldsig#\">\n    <ds:SignedInfo>\n      <ds:CanonicalizationMethod Algorithm=\"http://www.w3.org/TR/2001/REC-xml-c14n-20010315\"/>\n      <ds:SignatureMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#rsa-sha1\"/>\n      <ds:Reference URI=\"\">\n        <ds:Transforms>\n          <ds:Transform Algorithm=\"http://www.w3.org/2000/09/xmldsig#enveloped-signature\"/>\n        </ds:Transforms>\n        <ds:DigestMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#sha1\"/>\n        <ds:DigestValue>X6hnHcjUg8+qys+LT6nhf0hVxVI=</ds:DigestValue>\n      </ds:Reference>\n    </ds:SignedInfo>\n    <ds:SignatureValue>HgURrQ/A0N7UpNmb0qWQFOtE+07ZP/f31+HPzxZQuOtZ6XquW6bEXqzptSLL2aW20pucYRuZBP8FMtcULf+2FoCX81pOLtC3qvvcPOBoKtsuwe4F0jJiQDU7FVcYBY7EfoX6KqGHI70jKqGxD8H+K0m8EJdIBFdaCvh0OpHtZXxaMOdH1OOeZ99XMQl/VtVVpEXkqnG+AISJfXr6lt9jdHp5AEn2xFc7fYSJYmwvmcWX4nQZjv5Vxo9upDgV2ZpUSfqq/M7SJzks/s4mAupqUGmZcEKAnkvzrRM/Yp092LMfxAsBUnkAt/W3hu+2mbragV0TPyGW4sYm9I4s4w39sQ==</ds:SignatureValue>\n    <ds:KeyInfo>\n      <ds:X509Data>\n        <ds:X509Certificate>1</ds:X509Certificate>\n      </ds:X509Data>\n    </ds:KeyInfo>\n  </ds:Signature>\n</factura>\n', NULL, NULL, NULL, 'SIM-20260818180852', '2026-08-18 18:08:52', NULL, 0, '2026-08-18 23:08:52', '2026-08-18 23:08:52'),
(2, 147, 'factura', '1808202601172192846100110010010000000041819274011', '', '001', '001', '000000004', '2026-08-18 18:19:27', 0.00, 0.00, 0.00, 'autorizado', 'Autorizado', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<factura xmlns=\"http://www.sri.gob.ec/sri/41\" id=\"comprobante\" version=\"2.0.0\">\n  <infoTributaria>\n    <ambiente>1</ambiente>\n    <tipoEmision>1</tipoEmision>\n    <razonSocial>EMPRESA</razonSocial>\n    <nombreComercial>EMPRESA</nombreComercial>\n    <ruc>1721928461001</ruc>\n    <claveAcceso>1808202601172192846100110010010000000041819274011</claveAcceso>\n    <codDoc>01</codDoc>\n    <estab>001</estab>\n    <ptoEmi>001</ptoEmi>\n    <secuencial>000000004</secuencial>\n    <dirMatriz>Dirección Matriz</dirMatriz>\n  </infoTributaria>\n  <infoFactura>\n    <fechaEmision>18/08/2026</fechaEmision>\n    <dirEstablecimiento>Dirección</dirEstablecimiento>\n    <tipoIdentificacionComprador>05</tipoIdentificacionComprador>\n    <identificacionComprador>1721928461</identificacionComprador>\n    <razonSocialComprador>DIEGO SEBASTIAN DARQUEA ARGUERO</razonSocialComprador>\n    <correoComprador>diego.darquea@gmail.com</correoComprador>\n    <totalSinImpuestos>8.70</totalSinImpuestos>\n    <totalConImpuestos>\n      <totalImpuesto>\n        <codigo>2</codigo>\n        <codigoPorcentaje>4</codigoPorcentaje>\n        <tarifa>15.00</tarifa>\n        <baseImponible>8.70</baseImponible>\n        <valor>1.30</valor>\n      </totalImpuesto>\n    </totalConImpuestos>\n    <importeTotal>10.00</importeTotal>\n    <moneda>DOLAR</moneda>\n    <pagos>\n      <pago>\n        <formaPago>01</formaPago>\n        <total>10.00</total>\n        <plazo>0</plazo>\n        <unidadTiempo/>\n      </pago>\n    </pagos>\n  </infoFactura>\n  <detalles>\n    <detalle>\n      <codigoPrincipal>1</codigoPrincipal>\n      <descripcion>EJEMPLO</descripcion>\n      <cantidad>1.00</cantidad>\n      <precioUnitario>8.70</precioUnitario>\n      <precioTotalSinImpuesto>8.70</precioTotalSinImpuesto>\n      <impuestos>\n        <impuesto>\n          <codigo>2</codigo>\n          <codigoPorcentaje>4</codigoPorcentaje>\n          <tarifa>15.00</tarifa>\n          <baseImponible>8.70</baseImponible>\n          <valor>1.30</valor>\n        </impuesto>\n      </impuestos>\n    </detalle>\n  </detalles>\n  <infoAdicional>\n    <campoAdicional nombre=\"Observaciones\"/>\n  </infoAdicional>\n  <ds:Signature xmlns:ds=\"http://www.w3.org/2000/09/xmldsig#\">\n    <ds:SignedInfo>\n      <ds:CanonicalizationMethod Algorithm=\"http://www.w3.org/TR/2001/REC-xml-c14n-20010315\"/>\n      <ds:SignatureMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#rsa-sha1\"/>\n      <ds:Reference URI=\"\">\n        <ds:Transforms>\n          <ds:Transform Algorithm=\"http://www.w3.org/2000/09/xmldsig#enveloped-signature\"/>\n        </ds:Transforms>\n        <ds:DigestMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#sha1\"/>\n        <ds:DigestValue>s2u2ThHMV5lsaxlqNWFPjzYjShM=</ds:DigestValue>\n      </ds:Reference>\n    </ds:SignedInfo>\n    <ds:SignatureValue>Q1GgsO4y1RuOtO5S7OVvKB7HUNvzQemTenA/bI2gBkcHyM5UHbVHoTRGKRM/L+d7A7fl5g8goFuZ30q/uvP9juEljbxOSyS+fMohtz6287c++onB4kZst9uUwHrIZ5jG7REGhziioCsDyo2vFv0U9b5i1OE5ufHQoROE4qqlLq8yuZTHn4odszbJUKOQv2vKa3O6qK7+kVvw//Q/UsFl3tbdGNrvaRi77banq0DSw44EFtzD1dqi+QIveQL5OrHB2v0m5NOUQW431DxHdDm4ZSAEhfXnz0mTAs+Iul5MrkZN0KSFauS5irvRHXuoPnWPeMoWMWPjXfTA9Ig2SOBDvg==</ds:SignatureValue>\n    <ds:KeyInfo>\n      <ds:X509Data>\n        <ds:X509Certificate>1</ds:X509Certificate>\n      </ds:X509Data>\n    </ds:KeyInfo>\n  </ds:Signature>\n</factura>\n', NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 18:19:27', NULL, 0, '2026-08-18 23:19:27', '2026-08-18 23:19:27'),
(3, 148, 'factura', '1808202601172192846100110010010000000051821524718', '', '001', '001', '000000005', '2026-08-18 18:21:52', 0.00, 0.00, 0.00, 'autorizado', 'Autorizado', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<factura xmlns=\"http://www.sri.gob.ec/sri/41\" id=\"comprobante\" version=\"2.0.0\">\n  <infoTributaria>\n    <ambiente>1</ambiente>\n    <tipoEmision>1</tipoEmision>\n    <razonSocial>EMPRESA</razonSocial>\n    <nombreComercial>EMPRESA</nombreComercial>\n    <ruc>1721928461001</ruc>\n    <claveAcceso>1808202601172192846100110010010000000051821524718</claveAcceso>\n    <codDoc>01</codDoc>\n    <estab>001</estab>\n    <ptoEmi>001</ptoEmi>\n    <secuencial>000000005</secuencial>\n    <dirMatriz>Dirección Matriz</dirMatriz>\n  </infoTributaria>\n  <infoFactura>\n    <fechaEmision>18/08/2026</fechaEmision>\n    <dirEstablecimiento>Dirección</dirEstablecimiento>\n    <tipoIdentificacionComprador>05</tipoIdentificacionComprador>\n    <identificacionComprador>9999999999</identificacionComprador>\n    <razonSocialComprador>CONSUMIDOR FINAL</razonSocialComprador>\n    <correoComprador>sin-correo@consumidor.final</correoComprador>\n    <totalSinImpuestos>8.70</totalSinImpuestos>\n    <totalConImpuestos>\n      <totalImpuesto>\n        <codigo>2</codigo>\n        <codigoPorcentaje>4</codigoPorcentaje>\n        <tarifa>15.00</tarifa>\n        <baseImponible>8.70</baseImponible>\n        <valor>1.30</valor>\n      </totalImpuesto>\n    </totalConImpuestos>\n    <importeTotal>10.00</importeTotal>\n    <moneda>DOLAR</moneda>\n    <pagos>\n      <pago>\n        <formaPago>01</formaPago>\n        <total>10.00</total>\n        <plazo>0</plazo>\n        <unidadTiempo/>\n      </pago>\n    </pagos>\n  </infoFactura>\n  <detalles>\n    <detalle>\n      <codigoPrincipal>1</codigoPrincipal>\n      <descripcion>EJEMPLO</descripcion>\n      <cantidad>1.00</cantidad>\n      <precioUnitario>8.70</precioUnitario>\n      <precioTotalSinImpuesto>8.70</precioTotalSinImpuesto>\n      <impuestos>\n        <impuesto>\n          <codigo>2</codigo>\n          <codigoPorcentaje>4</codigoPorcentaje>\n          <tarifa>15.00</tarifa>\n          <baseImponible>8.70</baseImponible>\n          <valor>1.30</valor>\n        </impuesto>\n      </impuestos>\n    </detalle>\n  </detalles>\n  <infoAdicional>\n    <campoAdicional nombre=\"Observaciones\"/>\n  </infoAdicional>\n  <ds:Signature xmlns:ds=\"http://www.w3.org/2000/09/xmldsig#\">\n    <ds:SignedInfo>\n      <ds:CanonicalizationMethod Algorithm=\"http://www.w3.org/TR/2001/REC-xml-c14n-20010315\"/>\n      <ds:SignatureMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#rsa-sha1\"/>\n      <ds:Reference URI=\"\">\n        <ds:Transforms>\n          <ds:Transform Algorithm=\"http://www.w3.org/2000/09/xmldsig#enveloped-signature\"/>\n        </ds:Transforms>\n        <ds:DigestMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#sha1\"/>\n        <ds:DigestValue>KYIP/bv8NEokTYCvqoeqZPr9I3w=</ds:DigestValue>\n      </ds:Reference>\n    </ds:SignedInfo>\n    <ds:SignatureValue>p5FUCw1wc6f7yZhqAZJG6XyrInaGqJl/tlf7cdYfdLAFpMAgXGbG1CkFNaXHRPZg11RpEL1MZ/uUkhCexTVM6zZukWCu6i9+EYS6l+wqDyhtGwoBdfelAZ9p/PeeSfDbzpxZv5CK8zKXyjCthwdJ3WkHZnD+nZ8OsD3MVx7CQ8IFUVS+xwfvO2L3tG5fmPPAXeruLLQ0cI2zIIPwDN7umTSABA6CpuNzwHRMNo+w6X2Li3pC6i9lRjfCg6EaRkkevXC6l7G2qA9Q898i2VmbWAhgLK+fXUbonkiog/jcU4vqM9gnhhRrYYZ+cptH7b7QeH1juNmEcf76wlFoPyNXfw==</ds:SignatureValue>\n    <ds:KeyInfo>\n      <ds:X509Data>\n        <ds:X509Certificate>1</ds:X509Certificate>\n      </ds:X509Data>\n    </ds:KeyInfo>\n  </ds:Signature>\n</factura>\n', NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 18:21:52', NULL, 0, '2026-08-18 23:21:52', '2026-08-18 23:21:52'),
(4, 149, 'factura', '1808202601172192846100110010010000000061824090317', '', '001', '001', '000000006', '2026-08-18 18:24:09', 0.00, 0.00, 0.00, 'autorizado', 'Autorizado', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<factura xmlns=\"http://www.sri.gob.ec/sri/41\" id=\"comprobante\" version=\"2.0.0\">\n  <infoTributaria>\n    <ambiente>1</ambiente>\n    <tipoEmision>1</tipoEmision>\n    <razonSocial>EMPRESA</razonSocial>\n    <nombreComercial>EMPRESA</nombreComercial>\n    <ruc>1721928461001</ruc>\n    <claveAcceso>1808202601172192846100110010010000000061824090317</claveAcceso>\n    <codDoc>01</codDoc>\n    <estab>001</estab>\n    <ptoEmi>001</ptoEmi>\n    <secuencial>000000006</secuencial>\n    <dirMatriz>Dirección Matriz</dirMatriz>\n  </infoTributaria>\n  <infoFactura>\n    <fechaEmision>18/08/2026</fechaEmision>\n    <dirEstablecimiento>Dirección</dirEstablecimiento>\n    <tipoIdentificacionComprador>05</tipoIdentificacionComprador>\n    <identificacionComprador>9999999999</identificacionComprador>\n    <razonSocialComprador>CONSUMIDOR FINAL</razonSocialComprador>\n    <correoComprador>sin-correo@consumidor.final</correoComprador>\n    <totalSinImpuestos>8.70</totalSinImpuestos>\n    <totalConImpuestos>\n      <totalImpuesto>\n        <codigo>2</codigo>\n        <codigoPorcentaje>4</codigoPorcentaje>\n        <tarifa>15.00</tarifa>\n        <baseImponible>8.70</baseImponible>\n        <valor>1.30</valor>\n      </totalImpuesto>\n    </totalConImpuestos>\n    <importeTotal>10.00</importeTotal>\n    <moneda>DOLAR</moneda>\n    <pagos>\n      <pago>\n        <formaPago>01</formaPago>\n        <total>10.00</total>\n        <plazo>0</plazo>\n        <unidadTiempo/>\n      </pago>\n    </pagos>\n  </infoFactura>\n  <detalles>\n    <detalle>\n      <codigoPrincipal>1</codigoPrincipal>\n      <descripcion>EJEMPLO</descripcion>\n      <cantidad>1.00</cantidad>\n      <precioUnitario>8.70</precioUnitario>\n      <precioTotalSinImpuesto>8.70</precioTotalSinImpuesto>\n      <impuestos>\n        <impuesto>\n          <codigo>2</codigo>\n          <codigoPorcentaje>4</codigoPorcentaje>\n          <tarifa>15.00</tarifa>\n          <baseImponible>8.70</baseImponible>\n          <valor>1.30</valor>\n        </impuesto>\n      </impuestos>\n    </detalle>\n  </detalles>\n  <infoAdicional>\n    <campoAdicional nombre=\"Observaciones\"/>\n  </infoAdicional>\n  <ds:Signature xmlns:ds=\"http://www.w3.org/2000/09/xmldsig#\">\n    <ds:SignedInfo>\n      <ds:CanonicalizationMethod Algorithm=\"http://www.w3.org/TR/2001/REC-xml-c14n-20010315\"/>\n      <ds:SignatureMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#rsa-sha1\"/>\n      <ds:Reference URI=\"\">\n        <ds:Transforms>\n          <ds:Transform Algorithm=\"http://www.w3.org/2000/09/xmldsig#enveloped-signature\"/>\n        </ds:Transforms>\n        <ds:DigestMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#sha1\"/>\n        <ds:DigestValue>Du4GX3CRlTpFdW0dg0Y1AfidJLs=</ds:DigestValue>\n      </ds:Reference>\n    </ds:SignedInfo>\n    <ds:SignatureValue>lLQ8ZOLAUZH8dSd9T+oVGbZr1/VuXTcn6aJR2kPQtG5PqnpPknzRoGysHjpWPv1O2y+AEpHSFGAoOJr7EQlXGsxxVGl2Kpi1zu8FFaAVe2+nlF22WAhO2wgln6mtNRH1bxZhyrrEtEUoG/MjykveLEm2UOIjXyu2FiTnafjbD9716STjO1QZEYbmnLWj2wTTKz4PAKwTlH/DfGGgX5y35dP4NSB41Ip9cIZ8EYoHR4Shfcze80nRXbL88Zn76bNJvgNjanigjr4Bea+I3ME4NI58bFHdOMDjhbKSg5IPAqBjX23A+2ZnLq3vtUjm79e7hYeXojcS0V14RjEqMsHV8g==</ds:SignatureValue>\n    <ds:KeyInfo>\n      <ds:X509Data>\n        <ds:X509Certificate>1</ds:X509Certificate>\n      </ds:X509Data>\n    </ds:KeyInfo>\n  </ds:Signature>\n</factura>\n', NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 18:24:09', NULL, 0, '2026-08-18 23:24:09', '2026-08-18 23:24:09'),
(5, 150, 'factura', '1808202601172192846100110010010000000071827478119', '', '001', '001', '000000007', '2026-08-18 18:27:47', 0.00, 0.00, 0.00, 'autorizado', 'Autorizado', '<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<factura xmlns=\"http://www.sri.gob.ec/sri/41\" id=\"comprobante\" version=\"2.0.0\">\n  <infoTributaria>\n    <ambiente>1</ambiente>\n    <tipoEmision>1</tipoEmision>\n    <razonSocial>EMPRESA</razonSocial>\n    <nombreComercial>EMPRESA</nombreComercial>\n    <ruc>1721928461001</ruc>\n    <claveAcceso>1808202601172192846100110010010000000071827478119</claveAcceso>\n    <codDoc>01</codDoc>\n    <estab>001</estab>\n    <ptoEmi>001</ptoEmi>\n    <secuencial>000000007</secuencial>\n    <dirMatriz>Dirección Matriz</dirMatriz>\n  </infoTributaria>\n  <infoFactura>\n    <fechaEmision>18/08/2026</fechaEmision>\n    <dirEstablecimiento>Dirección</dirEstablecimiento>\n    <tipoIdentificacionComprador>05</tipoIdentificacionComprador>\n    <identificacionComprador>9999999999</identificacionComprador>\n    <razonSocialComprador>CONSUMIDOR FINAL</razonSocialComprador>\n    <correoComprador>sin-correo@consumidor.final</correoComprador>\n    <totalSinImpuestos>8.70</totalSinImpuestos>\n    <totalConImpuestos>\n      <totalImpuesto>\n        <codigo>2</codigo>\n        <codigoPorcentaje>4</codigoPorcentaje>\n        <tarifa>15.00</tarifa>\n        <baseImponible>8.70</baseImponible>\n        <valor>1.30</valor>\n      </totalImpuesto>\n    </totalConImpuestos>\n    <importeTotal>10.00</importeTotal>\n    <moneda>DOLAR</moneda>\n    <pagos>\n      <pago>\n        <formaPago>01</formaPago>\n        <total>10.00</total>\n        <plazo>0</plazo>\n        <unidadTiempo/>\n      </pago>\n    </pagos>\n  </infoFactura>\n  <detalles>\n    <detalle>\n      <codigoPrincipal>1</codigoPrincipal>\n      <descripcion>EJEMPLO</descripcion>\n      <cantidad>1.00</cantidad>\n      <precioUnitario>8.70</precioUnitario>\n      <precioTotalSinImpuesto>8.70</precioTotalSinImpuesto>\n      <impuestos>\n        <impuesto>\n          <codigo>2</codigo>\n          <codigoPorcentaje>4</codigoPorcentaje>\n          <tarifa>15.00</tarifa>\n          <baseImponible>8.70</baseImponible>\n          <valor>1.30</valor>\n        </impuesto>\n      </impuestos>\n    </detalle>\n  </detalles>\n  <infoAdicional>\n    <campoAdicional nombre=\"Observaciones\"/>\n  </infoAdicional>\n  <ds:Signature xmlns:ds=\"http://www.w3.org/2000/09/xmldsig#\">\n    <ds:SignedInfo>\n      <ds:CanonicalizationMethod Algorithm=\"http://www.w3.org/TR/2001/REC-xml-c14n-20010315\"/>\n      <ds:SignatureMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#rsa-sha1\"/>\n      <ds:Reference URI=\"\">\n        <ds:Transforms>\n          <ds:Transform Algorithm=\"http://www.w3.org/2000/09/xmldsig#enveloped-signature\"/>\n        </ds:Transforms>\n        <ds:DigestMethod Algorithm=\"http://www.w3.org/2000/09/xmldsig#sha1\"/>\n        <ds:DigestValue>IVUD6HapdYgE1r42WraSSMMs3v0=</ds:DigestValue>\n      </ds:Reference>\n    </ds:SignedInfo>\n    <ds:SignatureValue>FJ+fzR45ChFvejWck+qY//NWPSHie9/2zVmLN/6JA4MNM/Pj+Aim3DfWyHPVqrPlMgpzouEGYPzZFIAN0cWf7bjF/+WXEvw+TJ/NxiLvMMAp7uH/Lf2rVdpZwwwJ4QIGn1ct9i/Cdo1q21srkNyttTGWFzYQZJxEDJ99ldi4uNyAIvkG23TO/NqTEicO2O8v1cuTZip2DkKX4t66amG5stFl6C+0agiiiISP93AfigKNiLIDPR87NA/3zWOVCTMpkXcQzPIYNhaoesyVtSavy9YLUGBuMi5dARwKRiyLZHaRZX62Rh1pQ4HX6F+9W47tNhtA3vp+fqYhTeg+w1Jh/Q==</ds:SignatureValue>\n    <ds:KeyInfo>\n      <ds:X509Data>\n        <ds:X509Certificate>1</ds:X509Certificate>\n      </ds:X509Data>\n    </ds:KeyInfo>\n  </ds:Signature>\n</factura>\n', NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 18:27:47', NULL, 0, '2026-08-18 23:27:47', '2026-08-18 23:27:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sri_configuracion`
--

CREATE TABLE `sri_configuracion` (
  `id` int(11) NOT NULL,
  `clave` varchar(100) NOT NULL,
  `valor` text NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT 'general',
  `tipo_dato` enum('string','integer','boolean','json','password','path') DEFAULT 'string',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sri_configuracion`
--

INSERT INTO `sri_configuracion` (`id`, `clave`, `valor`, `descripcion`, `categoria`, `tipo_dato`, `created_at`, `updated_at`) VALUES
(1, 'ambiente', '1', '1 = Pruebas / 2 = Producción', 'general', 'integer', '2026-08-17 20:48:51', '2026-08-17 20:48:51'),
(2, 'tipo_emision', '1', '1 = Emisión Normal', 'general', 'integer', '2026-08-17 20:48:51', '2026-08-17 20:48:51'),
(3, 'ruta_firma_p12', 'config/certificados/firma.p12', 'Ruta del archivo .p12 de la firma digital', 'firma', 'string', '2026-08-17 20:48:51', '2026-08-17 20:54:29'),
(4, 'clave_firma', 'DARQUEA8461*', 'Contraseña del archivo de firma electrónica', 'firma', 'password', '2026-08-17 20:48:51', '2026-08-17 20:55:10'),
(5, 'url_recepcion_pruebas', 'https://celcer.sri.gob.ec/comprobantes-electronicos-ws/RecepcionComprobantesOffline?wsdl', 'URL del WS Recepción (Pruebas)', 'webservices', 'string', '2026-08-17 20:48:51', '2026-08-17 20:48:51'),
(6, 'url_autorizacion_pruebas', 'https://celcer.sri.gob.ec/comprobantes-electronicos-ws/AutorizacionComprobantesOffline?wsdl', 'URL del WS Autorización (Pruebas)', 'webservices', 'string', '2026-08-17 20:48:51', '2026-08-17 20:48:51'),
(7, 'url_recepcion_produccion', 'https://cel.sri.gob.ec/comprobantes-electronicos-ws/RecepcionComprobantesOffline?wsdl', 'URL del WS Recepción (Producción)', 'webservices', 'string', '2026-08-17 20:48:51', '2026-08-17 20:48:51'),
(8, 'url_autorizacion_produccion', 'https://cel.sri.gob.ec/comprobantes-electronicos-ws/AutorizacionComprobantesOffline?wsdl', 'URL del WS Autorización (Producción)', 'webservices', 'string', '2026-08-17 20:48:51', '2026-08-17 20:48:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sri_secuencias`
--

CREATE TABLE `sri_secuencias` (
  `id` int(11) NOT NULL,
  `tipo_comprobante` enum('factura','nota_credito','nota_debito','guia_remision') NOT NULL DEFAULT 'factura',
  `establecimiento` varchar(3) NOT NULL,
  `punto_emision` varchar(3) NOT NULL,
  `secuencia_actual` int(11) NOT NULL DEFAULT 1,
  `secuencia_inicio` int(11) NOT NULL DEFAULT 1,
  `secuencia_fin` int(11) NOT NULL DEFAULT 999999999,
  `estado` enum('activo','inactivo','agotado') DEFAULT 'activo',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sri_secuencias`
--

INSERT INTO `sri_secuencias` (`id`, `tipo_comprobante`, `establecimiento`, `punto_emision`, `secuencia_actual`, `secuencia_inicio`, `secuencia_fin`, `estado`, `created_at`, `updated_at`) VALUES
(1, 'factura', '001', '001', 8, 1, 999999999, 'activo', '2026-08-18 22:55:30', '2026-08-18 23:27:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sri_tipos_identificacion`
--

CREATE TABLE `sri_tipos_identificacion` (
  `id` int(11) NOT NULL,
  `codigo_sri` char(2) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sri_tipos_identificacion`
--

INSERT INTO `sri_tipos_identificacion` (`id`, `codigo_sri`, `nombre`, `descripcion`, `estado`) VALUES
(1, '04', 'RUC', 'Registro Único de Contribuyentes', 'activo'),
(2, '05', 'CEDULA', 'Cédula de Identidad', 'activo'),
(3, '06', 'PASAPORTE', 'Pasaporte', 'activo'),
(4, '07', 'IDENTIFICACION_EXTRANJERA', 'Identificación para extranjeros', 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo',
  `rol` varchar(50) NOT NULL DEFAULT 'admin'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `username`, `password`, `nombre`, `apellido`, `estado`, `rol`) VALUES
(1, 'admin', '$2y$10$ZuawDTQ49J4nAfgLbizGFOs3P4m1r6QSmvNOqSufmuQ01/5Ur7uQO', 'Administrador', 'Sistema', 'activo', 'Sadministrador'),
(2, 'diego', '$2y$10$pQg68M3pbpHCuYLxxlig7OqasOiNuO7qzjSUM8t3xMa9urGkWTjCK', 'Diego', 'Darquea', 'activo', 'Vendedor');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `tipo_documento` varchar(20) NOT NULL,
  `numero_documento` varchar(50) DEFAULT NULL,
  `forma_pago` varchar(50) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `iva_total` decimal(10,2) DEFAULT NULL,
  `descuento_total` decimal(10,2) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'completada',
  `cliente_id` int(11) DEFAULT NULL,
  `cliente_nombres` varchar(150) DEFAULT NULL,
  `cliente_direccion` varchar(255) DEFAULT NULL,
  `cliente_telefono` varchar(20) DEFAULT NULL,
  `cliente_ci_ruc` varchar(20) DEFAULT NULL,
  `cliente_tipo_identificacion` varchar(50) DEFAULT NULL,
  `cliente_correo` varchar(100) DEFAULT NULL,
  `cliente_localidad` varchar(100) DEFAULT NULL,
  `cliente_provincia` varchar(100) DEFAULT NULL,
  `cliente_canton` varchar(100) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `ambiente_sri` varchar(2) DEFAULT NULL,
  `tipo_emision` varchar(2) DEFAULT NULL,
  `establecimiento` varchar(3) DEFAULT NULL,
  `punto_emision` varchar(3) DEFAULT NULL,
  `secuencia` varchar(9) DEFAULT NULL,
  `clave_acceso` varchar(49) DEFAULT NULL,
  `autorizacion_sri` varchar(37) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id`, `fecha`, `tipo_documento`, `numero_documento`, `forma_pago`, `observaciones`, `subtotal`, `iva_total`, `descuento_total`, `total`, `estado`, `cliente_id`, `cliente_nombres`, `cliente_direccion`, `cliente_telefono`, `cliente_ci_ruc`, `cliente_tipo_identificacion`, `cliente_correo`, `cliente_localidad`, `cliente_provincia`, `cliente_canton`, `usuario_id`, `ambiente_sri`, `tipo_emision`, `establecimiento`, `punto_emision`, `secuencia`, `clave_acceso`, `autorizacion_sri`, `created_at`, `updated_at`) VALUES
(5, '2026-08-12 13:03:46', 'recibo', 'RECIBO-20260812-000005', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-12 18:03:46', '2026-08-12 18:03:46'),
(6, '2026-08-12 13:06:58', 'recibo', 'RECIBO-20260812-000006', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-12 18:06:58', '2026-08-12 18:06:58'),
(7, '2026-08-12 13:10:23', 'recibo', 'RECIBO-20260812-000007', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-12 18:10:23', '2026-08-12 18:10:23'),
(8, '2026-08-12 13:25:01', 'recibo', 'RECIBO-20260812-000008', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-12 18:25:01', '2026-08-12 18:25:01'),
(9, '2026-08-12 13:28:12', 'recibo', 'RECIBO-20260812-000009', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-12 18:28:12', '2026-08-12 18:28:12'),
(10, '2026-08-12 13:47:06', 'recibo', 'RECIBO-20260812-000010', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-12 18:47:06', '2026-08-12 18:47:06'),
(11, '2026-08-12 18:50:26', 'recibo', 'RECIBO-20260813-000011', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-12 23:50:26', '2026-08-12 23:50:26'),
(12, '2026-08-12 19:09:13', 'recibo', 'RECIBO-20260813-000012', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:09:13', '2026-08-13 00:09:13'),
(13, '2026-08-12 19:16:21', 'recibo', 'RECIBO-20260813-000013', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:16:21', '2026-08-13 00:16:21'),
(14, '2026-08-12 19:30:50', 'recibo', 'RECIBO-20260813-000014', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:30:50', '2026-08-13 00:30:50'),
(15, '2026-08-12 19:37:27', 'recibo', 'RECIBO-20260813-000015', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:37:27', '2026-08-13 00:37:27'),
(16, '2026-08-12 19:44:01', 'recibo', 'RECIBO-20260813-000016', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:44:01', '2026-08-13 00:44:01'),
(17, '2026-08-12 19:44:09', 'recibo', 'RECIBO-20260813-000017', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:44:09', '2026-08-13 00:44:09'),
(18, '2026-08-12 19:49:44', 'recibo', 'RECIBO-20260813-000018', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:49:44', '2026-08-13 22:03:08'),
(19, '2026-08-12 19:53:02', 'recibo', 'RECIBO-20260813-000019', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:53:02', '2026-08-13 22:03:08'),
(20, '2026-08-12 19:55:38', 'recibo', 'RECIBO-20260813-000020', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 00:55:38', '2026-08-13 22:03:08'),
(21, '2026-08-12 20:43:50', 'recibo', 'RECIBO-20260813-000021', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 01:43:50', '2026-08-13 22:03:08'),
(22, '2026-08-12 20:48:10', 'recibo', 'RECIBO-20260813-000022', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 01:48:10', '2026-08-13 22:03:08'),
(23, '2026-08-12 20:58:11', 'recibo', 'RECIBO-20260813-000023', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 01:58:11', '2026-08-13 22:03:08'),
(24, '2026-08-12 21:03:03', 'recibo', 'RECIBO-20260813-000024', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:03:03', '2026-08-13 22:03:08'),
(25, '2026-08-12 21:05:56', 'recibo', 'RECIBO-20260813-000025', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:05:56', '2026-08-13 22:03:08'),
(26, '2026-08-12 21:11:08', 'recibo', 'RECIBO-20260813-000026', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:11:08', '2026-08-13 22:03:08'),
(27, '2026-08-12 21:15:48', 'recibo', 'RECIBO-20260813-000027', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:15:48', '2026-08-13 22:03:08'),
(28, '2026-08-12 21:18:33', 'recibo', 'RECIBO-20260813-000028', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:18:33', '2026-08-13 22:03:08'),
(29, '2026-08-12 21:20:02', 'recibo', 'RECIBO-20260813-000029', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:20:02', '2026-08-13 22:03:08'),
(30, '2026-08-12 21:21:07', 'recibo', 'RECIBO-20260813-000030', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:21:07', '2026-08-13 22:03:08'),
(31, '2026-08-12 21:22:39', 'recibo', 'RECIBO-20260813-000031', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:22:39', '2026-08-13 22:03:08'),
(32, '2026-08-12 21:23:30', 'recibo', 'RECIBO-20260813-000032', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:23:30', '2026-08-13 22:03:08'),
(33, '2026-08-12 21:24:23', 'recibo', 'RECIBO-20260813-000033', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:24:23', '2026-08-13 22:03:08'),
(34, '2026-08-12 21:26:15', 'recibo', 'RECIBO-20260813-000034', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:26:15', '2026-08-13 22:03:08'),
(35, '2026-08-12 21:28:30', 'recibo', 'RECIBO-20260813-000035', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:28:30', '2026-08-13 22:03:08'),
(36, '2026-08-12 21:30:17', 'recibo', 'RECIBO-20260813-000036', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:30:17', '2026-08-13 22:03:08'),
(37, '2026-08-12 21:32:00', 'recibo', 'RECIBO-20260813-000037', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:32:00', '2026-08-13 22:03:08'),
(38, '2026-08-12 21:33:02', 'recibo', 'RECIBO-20260813-000038', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:33:02', '2026-08-13 22:03:08'),
(39, '2026-08-12 21:34:27', 'recibo', 'RECIBO-20260813-000039', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:34:27', '2026-08-13 22:03:08'),
(40, '2026-08-12 21:35:46', 'recibo', 'RECIBO-20260813-000040', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:35:46', '2026-08-13 22:03:08'),
(41, '2026-08-12 21:36:28', 'recibo', 'RECIBO-20260813-000041', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:36:28', '2026-08-13 22:03:08'),
(42, '2026-08-12 21:45:25', 'recibo', 'RECIBO-20260812-000042', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:45:25', '2026-08-13 22:03:08'),
(43, '2026-08-12 21:47:15', 'recibo', 'RECIBO-20260812-000043', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:47:15', '2026-08-13 22:03:08'),
(44, '2026-08-12 21:51:52', 'recibo', 'RECIBO-20260812-000044', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:51:52', '2026-08-13 22:03:08'),
(45, '2026-08-12 21:52:50', 'recibo', 'RECIBO-20260812-000045', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 02:52:50', '2026-08-13 22:03:08'),
(46, '2026-08-13 11:41:50', 'recibo', 'RECIBO-20260813-000046', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:41:50', '2026-08-13 22:03:08'),
(47, '2026-08-13 11:45:13', 'recibo', 'RECIBO-20260813-000047', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:45:13', '2026-08-13 22:03:08'),
(48, '2026-08-13 11:45:32', 'recibo', 'RECIBO-20260813-000048', 'EFECTIVO', '', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:45:32', '2026-08-13 22:03:08'),
(49, '2026-08-13 11:47:02', 'recibo', 'RECIBO-20260813-000049', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:47:02', '2026-08-13 22:03:08'),
(50, '2026-08-13 11:47:52', 'recibo', 'RECIBO-20260813-000050', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:47:52', '2026-08-13 22:03:08'),
(51, '2026-08-13 11:48:57', 'recibo', 'RECIBO-20260813-000051', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:48:57', '2026-08-13 22:03:08'),
(52, '2026-08-13 11:51:22', 'recibo', 'RECIBO-20260813-000052', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:51:22', '2026-08-13 22:03:08'),
(53, '2026-08-13 11:52:02', 'recibo', 'RECIBO-20260813-000053', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:52:02', '2026-08-13 22:03:08'),
(54, '2026-08-13 11:53:23', 'recibo', 'RECIBO-20260813-000054', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:53:23', '2026-08-13 22:03:08'),
(55, '2026-08-13 11:54:16', 'recibo', 'RECIBO-20260813-000055', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:54:16', '2026-08-13 22:03:08'),
(56, '2026-08-13 11:55:16', 'recibo', 'RECIBO-20260813-000056', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:55:16', '2026-08-13 22:03:08'),
(57, '2026-08-13 11:56:35', 'recibo', 'RECIBO-20260813-000057', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:56:35', '2026-08-13 22:03:08'),
(58, '2026-08-13 11:57:14', 'recibo', 'RECIBO-20260813-000058', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:57:14', '2026-08-13 22:03:08'),
(59, '2026-08-13 11:57:36', 'recibo', 'RECIBO-20260813-000059', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:57:36', '2026-08-13 22:03:08'),
(60, '2026-08-13 11:58:13', 'recibo', 'RECIBO-20260813-000060', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:58:13', '2026-08-13 22:03:08'),
(61, '2026-08-13 11:58:43', 'recibo', 'RECIBO-20260813-000061', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:58:43', '2026-08-13 22:03:08'),
(62, '2026-08-13 11:59:00', 'recibo', 'RECIBO-20260813-000062', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 16:59:00', '2026-08-13 22:03:08'),
(63, '2026-08-13 12:00:13', 'recibo', 'RECIBO-20260813-000063', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:00:13', '2026-08-13 22:03:08'),
(64, '2026-08-13 12:03:01', 'recibo', 'RECIBO-20260813-000064', 'EFECTIVO', 'dgsydgysadsa', 6.48, 0.52, 0.00, 7.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:03:01', '2026-08-13 22:03:08'),
(65, '2026-08-13 12:03:13', 'recibo', 'RECIBO-20260813-000065', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:03:13', '2026-08-13 22:03:08'),
(66, '2026-08-13 12:04:04', 'recibo', 'RECIBO-20260813-000066', 'EFECTIVO', 'fgdgfd', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:04:04', '2026-08-13 22:03:08'),
(67, '2026-08-13 12:04:28', 'recibo', 'RECIBO-20260813-000067', 'EFECTIVO', 'gfdnjgfjdgnjfdgjfjgnfjdgnjfng\ngfdgfdgfdgfdgfdgfdgfdgfdgfdg\ngfdgfdgfdgfdgfdg\ngfdgfdgfdgfd', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:04:28', '2026-08-13 22:03:08'),
(68, '2026-08-13 12:07:52', 'recibo', 'RECIBO-20260813-000068', 'EFECTIVO', 'fdsfdsfdsfsfsd\nfdsfdsfdsfsdf\nfdsfdsfsdfdsfdsf\nfdsfsdfsdf', 6.48, 0.52, 0.00, 7.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:07:52', '2026-08-13 22:03:08'),
(69, '2026-08-13 12:09:28', 'recibo', 'RECIBO-20260813-000069', 'EFECTIVO', 'fdgfdgfdgfdgfgfdgfdgfd\ngfdgfdgfdgfgg\ngfdgfdgfdg', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:09:28', '2026-08-13 22:03:08'),
(70, '2026-08-13 12:12:25', 'recibo', 'RECIBO-20260813-000070', 'EFECTIVO', 'fcdsfdsfdsffds\nfdsfdsffdeeyju\nuul.-ññlk\n', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:12:25', '2026-08-13 22:03:08'),
(71, '2026-08-13 12:12:39', 'recibo', 'RECIBO-20260813-000071', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:12:39', '2026-08-13 22:03:08'),
(72, '2026-08-13 12:15:04', 'recibo', 'RECIBO-20260813-000072', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:15:04', '2026-08-13 22:03:08'),
(73, '2026-08-13 12:15:26', 'recibo', 'RECIBO-20260813-000073', 'EFECTIVO', 'fdsfdsfs\nfdsf\ndfs\nfdfdsf', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:15:26', '2026-08-13 22:03:08'),
(74, '2026-08-13 12:47:24', 'recibo', 'RECIBO-20260813-000074', 'EFECTIVO', '', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '99999999991', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:47:24', '2026-08-13 22:03:08'),
(75, '2026-08-13 12:53:37', 'recibo', 'RECIBO-20260813-000075', 'EFECTIVO', 'fcdsfdsfds\nfdsf\nds\nfds\nf\nds', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 17:53:37', '2026-08-13 22:03:08'),
(76, '2026-08-13 13:00:02', 'recibo', 'RECIBO-20260813-000076', 'EFECTIVO', 'gfgfdgfd\ngfd\ng\nfdg\nf', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:00:02', '2026-08-13 22:03:08'),
(77, '2026-08-13 13:13:00', 'recibo', 'RECIBO-20260813-000077', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:13:00', '2026-08-13 22:03:08'),
(78, '2026-08-13 13:13:35', 'recibo', 'RECIBO-20260813-000078', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:13:35', '2026-08-13 22:03:08'),
(79, '2026-08-13 13:31:25', 'recibo', 'RECIBO-20260813-000079', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:31:25', '2026-08-13 22:03:08'),
(80, '2026-08-13 13:31:45', 'recibo', 'RECIBO-20260813-000080', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:31:45', '2026-08-13 22:03:08'),
(81, '2026-08-13 13:32:40', 'recibo', 'RECIBO-20260813-000081', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:32:40', '2026-08-13 22:03:08'),
(82, '2026-08-13 13:33:03', 'recibo', 'RECIBO-20260813-000082', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:33:03', '2026-08-13 22:03:08'),
(83, '2026-08-13 13:37:14', 'recibo', 'RECIBO-20260813-000083', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:37:14', '2026-08-13 22:03:08'),
(84, '2026-08-13 13:37:24', 'recibo', 'RECIBO-20260813-000084', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:37:24', '2026-08-13 22:03:08'),
(85, '2026-08-13 13:39:30', 'recibo', 'RECIBO-20260813-000085', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:39:30', '2026-08-13 22:03:08'),
(86, '2026-08-13 13:40:09', 'recibo', 'RECIBO-20260813-000086', 'EFECTIVO', '', 18.11, 1.89, 0.00, 20.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 18:40:09', '2026-08-13 22:03:08'),
(87, '2026-08-13 14:29:39', 'recibo', 'RECIBO-20260813-000087', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 19:29:39', '2026-08-13 22:03:08'),
(88, '2026-08-13 14:30:15', 'recibo', 'RECIBO-20260813-000088', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 19:30:15', '2026-08-13 22:03:08'),
(91, '2026-08-13 16:08:37', 'recibo', 'RECIBO-20260813-000091', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-13 21:08:37', '2026-08-13 22:03:08'),
(92, '2026-08-17 16:10:20', 'factura', 'FACTURA-20260817-000092', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 21:10:20', '2026-08-17 21:10:20'),
(93, '2026-08-17 16:19:58', 'factura', 'FACTURA-20260817-000093', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 21:19:58', '2026-08-17 21:19:58'),
(94, '2026-08-17 16:33:58', 'factura', 'FACTURA-20260817-000094', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 21:33:58', '2026-08-17 21:33:58'),
(95, '2026-08-17 16:39:00', 'factura', 'FACTURA-20260817-000095', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 21:39:00', '2026-08-17 21:39:00'),
(96, '2026-08-17 16:43:26', 'factura', 'FACTURA-20260817-000096', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 21:43:26', '2026-08-17 21:43:26'),
(97, '2026-08-17 17:29:29', 'factura', 'FACTURA-20260817-000000097', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:29:29', '2026-08-17 22:29:29'),
(98, '2026-08-17 17:32:55', 'factura', 'FACTURA-20260817-000000098', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:32:55', '2026-08-17 22:32:55'),
(99, '2026-08-17 17:40:12', 'factura', 'FACTURA-20260817-000000099', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:40:12', '2026-08-17 22:40:12'),
(100, '2026-08-17 17:40:16', 'factura', 'FACTURA-20260817-000000100', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:40:16', '2026-08-17 22:40:16'),
(101, '2026-08-17 17:42:39', 'factura', 'FACTURA-20260817-000000101', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:42:39', '2026-08-17 22:42:39'),
(102, '2026-08-17 17:42:42', 'recibo', 'RECIBO-20260817-000000102', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:42:42', '2026-08-17 22:42:42'),
(103, '2026-08-17 17:42:55', 'factura', 'FACTURA-20260817-000000103', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', 'Sin dirección registrada', '', '9999999999', 'CEDULA', 'sin-correo@consumidor.final', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:42:55', '2026-08-17 22:42:55'),
(104, '2026-08-17 17:46:38', 'factura', 'FACTURA-20260817-000000104', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:46:38', '2026-08-17 22:46:38'),
(105, '2026-08-17 17:48:40', 'factura', 'FACTURA-20260817-000000105', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:48:40', '2026-08-17 22:48:40'),
(106, '2026-08-17 17:51:10', 'factura', 'FACTURA-20260817-000000106', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:51:10', '2026-08-17 22:51:10'),
(107, '2026-08-17 17:51:19', 'factura', 'FACTURA-20260817-000000107', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:51:19', '2026-08-17 22:51:19'),
(108, '2026-08-17 17:54:24', 'factura', 'FACTURA-20260817-000000108', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:54:24', '2026-08-17 22:54:24'),
(109, '2026-08-17 17:58:14', 'factura', 'FACTURA-20260817-000000109', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 22:58:14', '2026-08-17 22:58:15'),
(110, '2026-08-17 18:04:37', 'factura', 'FACTURA-20260817-000000110', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 23:04:37', '2026-08-17 23:04:37'),
(111, '2026-08-17 18:04:46', 'factura', 'FACTURA-20260817-000000111', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-17 23:04:46', '2026-08-17 23:04:46'),
(133, '2026-08-18 14:05:50', 'recibo', 'RECIBO-20260818-000000133', 'EFECTIVO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', '', '', '9999999999', 'CEDULA', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-18 19:05:50', '2026-08-18 19:05:50'),
(144, '2026-08-18 17:55:30', 'factura', 'FACTURA-20260818-000000144', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', 'Sin dirección registrada', '', '9999999999', 'CEDULA', 'sin-correo@consumidor.final', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-18 22:55:30', '2026-08-18 22:55:30'),
(145, '2026-08-18 18:03:32', 'factura', 'FACTURA-20260818-000000145', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', 'Sin dirección registrada', '', '9999999999', 'CEDULA', 'sin-correo@consumidor.final', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-18 23:03:32', '2026-08-18 23:03:32'),
(146, '2026-08-18 18:08:52', 'factura', 'SIM-20260818180852', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SIM-20260818180852', '2026-08-18 23:08:52', '2026-08-18 23:08:52'),
(147, '2026-08-18 18:19:27', 'factura', '1808202601172192846100110010010000000041819274011', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'DIEGO SEBASTIAN DARQUEA ARGUERO', 'SUCRE E335 Y ROCAFUERTE', '0960229717', '1721928461', 'CEDULA', 'diego.darquea@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 23:19:27', '2026-08-18 23:19:27'),
(148, '2026-08-18 18:21:52', 'factura', '1808202601172192846100110010010000000051821524718', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', 'Sin dirección registrada', '', '9999999999', 'CEDULA', 'sin-correo@consumidor.final', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 23:21:52', '2026-08-18 23:21:52'),
(149, '2026-08-18 18:24:09', 'factura', '1808202601172192846100110010010000000061824090317', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', 'Sin dirección registrada', '', '9999999999', 'CEDULA', 'sin-correo@consumidor.final', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 23:24:09', '2026-08-18 23:24:09'),
(150, '2026-08-18 18:27:47', 'factura', '001-001-000000007', 'SIN UTILIZACIÓN DEL SISTEMA FINANCIERO', '', 8.70, 1.30, 0.00, 10.00, 'completada', NULL, 'CONSUMIDOR FINAL', 'Sin dirección registrada', '', '9999999999', 'CEDULA', 'sin-correo@consumidor.final', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1808202601172192846100110010010000000', '2026-08-18 23:27:47', '2026-08-18 23:27:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas_eliminadas`
--

CREATE TABLE `ventas_eliminadas` (
  `id` int(11) NOT NULL,
  `venta_id_original` int(11) NOT NULL,
  `fecha_venta` datetime DEFAULT NULL,
  `tipo_documento` varchar(20) DEFAULT NULL,
  `numero_documento` varchar(50) DEFAULT NULL,
  `cliente_nombres` varchar(150) DEFAULT NULL,
  `cliente_ci_ruc` varchar(20) DEFAULT NULL,
  `forma_pago` varchar(50) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT 0.00,
  `iva_total` decimal(10,2) DEFAULT 0.00,
  `total` decimal(10,2) DEFAULT 0.00,
  `usuario_id` int(11) DEFAULT NULL,
  `motivo_eliminacion` text DEFAULT NULL,
  `usuario_elimino_id` int(11) DEFAULT NULL,
  `fecha_eliminacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas_eliminadas`
--

INSERT INTO `ventas_eliminadas` (`id`, `venta_id_original`, `fecha_venta`, `tipo_documento`, `numero_documento`, `cliente_nombres`, `cliente_ci_ruc`, `forma_pago`, `subtotal`, `iva_total`, `total`, `usuario_id`, `motivo_eliminacion`, `usuario_elimino_id`, `fecha_eliminacion`) VALUES
(1, 3, '2026-08-12 12:49:33', 'recibo', 'RECIBO-20260812-000003', 'CONSUMIDOR FINAL', '9999999999', 'EFECTIVO', 8.70, 1.30, 10.00, 1, 'error', NULL, '2026-08-13 16:47:11'),
(2, 90, '2026-08-13 14:40:14', 'recibo', 'RECIBO-20260813-000090', 'CONSUMIDOR FINAL', '9999999999', 'EFECTIVO', 18.11, 1.89, 20.00, NULL, 'prueba', NULL, '2026-08-13 16:56:57'),
(3, 89, '2026-08-13 14:39:34', 'recibo', 'RECIBO-20260813-000089', 'CONSUMIDOR FINAL', '9999999999', 'EFECTIVO', 8.70, 1.30, 10.00, NULL, 'error y pruebas', NULL, '2026-08-13 17:01:03'),
(4, 4, '2026-08-12 12:59:32', 'recibo', 'RECIBO-20260812-000004', 'CONSUMIDOR FINAL', '9999999999', 'EFECTIVO', 8.70, 1.30, 10.00, 1, 'cambios', NULL, '2026-08-13 17:03:34');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `articulos`
--
ALTER TABLE `articulos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cod_articulo` (`cod_articulo`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`cod_categoria`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`cod_cliente`),
  ADD UNIQUE KEY `ci_ruc` (`ci_ruc`),
  ADD UNIQUE KEY `ci_ruc_2` (`ci_ruc`),
  ADD KEY `ci_ruc_3` (`ci_ruc`);

--
-- Indices de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_venta` (`venta_id`),
  ADD KEY `idx_articulo` (`articulo_id`);

--
-- Indices de la tabla `detalle_ventas_eliminadas`
--
ALTER TABLE `detalle_ventas_eliminadas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_venta_eliminada` (`venta_eliminada_id`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id_empresa`);

--
-- Indices de la tabla `envases`
--
ALTER TABLE `envases`
  ADD PRIMARY KEY (`cod_envase`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `idx_fecha` (`fecha`),
  ADD KEY `idx_cliente` (`cod_cliente`);

--
-- Indices de la tabla `formas_pago_sri`
--
ALTER TABLE `formas_pago_sri`
  ADD PRIMARY KEY (`cod_pago`);

--
-- Indices de la tabla `gastos`
--
ALTER TABLE `gastos`
  ADD PRIMARY KEY (`cod_gasto`);

--
-- Indices de la tabla `iva`
--
ALTER TABLE `iva`
  ADD PRIMARY KEY (`cod_iva`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`id_proveedor`);

--
-- Indices de la tabla `referencia_factura`
--
ALTER TABLE `referencia_factura`
  ADD PRIMARY KEY (`cod_factura`,`cod_articulo`);

--
-- Indices de la tabla `sri_ambientes`
--
ALTER TABLE `sri_ambientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `sri_comprobantes`
--
ALTER TABLE `sri_comprobantes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clave_acceso` (`clave_acceso`),
  ADD KEY `venta_id` (`venta_id`),
  ADD KEY `estado_sri` (`estado_sri`);

--
-- Indices de la tabla `sri_configuracion`
--
ALTER TABLE `sri_configuracion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clave_unique` (`clave`),
  ADD KEY `idx_categoria` (`categoria`);

--
-- Indices de la tabla `sri_secuencias`
--
ALTER TABLE `sri_secuencias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tipo_establecimiento_punto` (`tipo_comprobante`,`establecimiento`,`punto_emision`);

--
-- Indices de la tabla `sri_tipos_identificacion`
--
ALTER TABLE `sri_tipos_identificacion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo_sri` (`codigo_sri`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_fecha` (`fecha`),
  ADD KEY `idx_cliente` (`cliente_id`),
  ADD KEY `idx_tipo_documento` (`tipo_documento`),
  ADD KEY `idx_estado` (`estado`),
  ADD KEY `idx_usuario` (`usuario_id`);

--
-- Indices de la tabla `ventas_eliminadas`
--
ALTER TABLE `ventas_eliminadas`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `articulos`
--
ALTER TABLE `articulos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `cod_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `cod_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT de la tabla `detalle_ventas_eliminadas`
--
ALTER TABLE `detalle_ventas_eliminadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id_empresa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `envases`
--
ALTER TABLE `envases`
  MODIFY `cod_envase` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gastos`
--
ALTER TABLE `gastos`
  MODIFY `cod_gasto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `iva`
--
ALTER TABLE `iva`
  MODIFY `cod_iva` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `id_proveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sri_ambientes`
--
ALTER TABLE `sri_ambientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sri_comprobantes`
--
ALTER TABLE `sri_comprobantes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `sri_configuracion`
--
ALTER TABLE `sri_configuracion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `sri_secuencias`
--
ALTER TABLE `sri_secuencias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `sri_tipos_identificacion`
--
ALTER TABLE `sri_tipos_identificacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT de la tabla `ventas_eliminadas`
--
ALTER TABLE `ventas_eliminadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_ventas_eliminadas`
--
ALTER TABLE `detalle_ventas_eliminadas`
  ADD CONSTRAINT `fk_detalle_venta_eliminada` FOREIGN KEY (`venta_eliminada_id`) REFERENCES `ventas_eliminadas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `sri_comprobantes`
--
ALTER TABLE `sri_comprobantes`
  ADD CONSTRAINT `sri_comprobantes_ibfk_1` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
