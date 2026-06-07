-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-06-2026 a las 07:01:38
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `db_usuarios_tradestream`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario`
--

CREATE TABLE `inventario` (
  `id` int(11) NOT NULL,
  `sku` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `marca` varchar(100) NOT NULL,
  `stock` int(11) NOT NULL,
  `precio` decimal(12,2) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario`
--

INSERT INTO `inventario` (`id`, `sku`, `nombre`, `marca`, `stock`, `precio`, `fecha_registro`) VALUES
(1, 'SKU-FREN-04', 'Pastillas de Freno Cerámicas', 'AKT', 6, 120000.00, '2026-06-07 04:03:38'),
(2, 'SKU-AMOR-02', 'Amortiguador Delantero Izquierdo', 'Gabriel', 40, 350000.00, '2026-06-07 04:03:38');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `password_hash` varchar(225) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `correo`, `password_hash`) VALUES
(1, 'Camilo Andres', 'camycardenas2020@gmail.com', '$2y$10$jwwSO5YQcFlW7pmETANDQO.Quwh/WYdD00pyEA7hz2jAZueYlS6au'),
(2, 'Usuario Prueba 1', 'prueba1@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(3, 'Usuario Prueba 2', 'prueba2@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(4, 'Usuario Prueba 3', 'prueba3@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(5, 'Usuario Prueba 4', 'prueba4@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(6, 'Usuario Prueba 5', 'prueba5@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(7, 'Usuario Prueba 6', 'prueba6@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(8, 'Usuario Prueba 7', 'prueba7@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(9, 'Usuario Prueba 8', 'prueba8@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(10, 'Usuario Prueba 9', 'prueba9@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(11, 'Usuario Prueba 10', 'prueba10@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(12, 'Usuario Prueba 11', 'prueba11@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(13, 'Usuario Prueba 12', 'prueba12@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(14, 'Usuario Prueba 13', 'prueba13@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(15, 'Usuario Prueba 14', 'prueba14@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(16, 'Usuario Prueba 15', 'prueba15@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(17, 'Usuario Prueba 16', 'prueba16@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(18, 'Usuario Prueba 17', 'prueba17@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(19, 'Usuario Prueba 18', 'prueba18@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(20, 'Usuario Prueba 19', 'prueba19@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(21, 'Usuario Prueba 20', 'prueba20@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(22, 'Usuario Prueba 21', 'prueba21@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(23, 'Usuario Prueba 22', 'prueba22@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(24, 'Usuario Prueba 23', 'prueba23@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(25, 'Usuario Prueba 24', 'prueba24@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(26, 'Usuario Prueba 25', 'prueba25@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(27, 'Usuario Prueba 26', 'prueba26@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(28, 'Usuario Prueba 27', 'prueba27@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(29, 'Usuario Prueba 28', 'prueba28@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(30, 'Usuario Prueba 29', 'prueba29@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(31, 'Usuario Prueba 30', 'prueba30@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(32, 'Usuario Prueba 31', 'prueba31@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(33, 'Usuario Prueba 32', 'prueba32@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(34, 'Usuario Prueba 33', 'prueba33@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(35, 'Usuario Prueba 34', 'prueba34@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(36, 'Usuario Prueba 35', 'prueba35@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(37, 'Usuario Prueba 36', 'prueba36@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(38, 'Usuario Prueba 37', 'prueba37@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(39, 'Usuario Prueba 38', 'prueba38@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(40, 'Usuario Prueba 39', 'prueba39@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(41, 'Usuario Prueba 40', 'prueba40@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(42, 'Usuario Prueba 41', 'prueba41@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(43, 'Usuario Prueba 42', 'prueba42@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(44, 'Usuario Prueba 43', 'prueba43@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(45, 'Usuario Prueba 44', 'prueba44@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(46, 'Usuario Prueba 45', 'prueba45@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(47, 'Usuario Prueba 46', 'prueba46@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(48, 'Usuario Prueba 47', 'prueba47@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(49, 'Usuario Prueba 48', 'prueba48@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(50, 'Usuario Prueba 49', 'prueba49@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(51, 'Usuario Prueba 50', 'prueba50@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(52, 'Usuario Prueba 51', 'prueba51@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(53, 'Usuario Prueba 52', 'prueba52@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(54, 'Usuario Prueba 53', 'prueba53@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(55, 'Usuario Prueba 54', 'prueba54@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(56, 'Usuario Prueba 55', 'prueba55@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(57, 'Usuario Prueba 56', 'prueba56@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(58, 'Usuario Prueba 57', 'prueba57@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(59, 'Usuario Prueba 58', 'prueba58@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(60, 'Usuario Prueba 59', 'prueba59@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(61, 'Usuario Prueba 60', 'prueba60@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(62, 'Usuario Prueba 61', 'prueba61@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(63, 'Usuario Prueba 62', 'prueba62@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(64, 'Usuario Prueba 63', 'prueba63@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(65, 'Usuario Prueba 64', 'prueba64@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(66, 'Usuario Prueba 65', 'prueba65@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(67, 'Usuario Prueba 66', 'prueba66@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(68, 'Usuario Prueba 67', 'prueba67@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(69, 'Usuario Prueba 68', 'prueba68@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(70, 'Usuario Prueba 69', 'prueba69@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(71, 'Usuario Prueba 70', 'prueba70@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(72, 'Usuario Prueba 71', 'prueba71@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(73, 'Usuario Prueba 72', 'prueba72@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(74, 'Usuario Prueba 73', 'prueba73@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(75, 'Usuario Prueba 74', 'prueba74@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(76, 'Usuario Prueba 75', 'prueba75@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(77, 'Usuario Prueba 76', 'prueba76@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(78, 'Usuario Prueba 77', 'prueba77@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(79, 'Usuario Prueba 78', 'prueba78@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(80, 'Usuario Prueba 79', 'prueba79@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(81, 'Usuario Prueba 80', 'prueba80@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(82, 'Usuario Prueba 81', 'prueba81@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(83, 'Usuario Prueba 82', 'prueba82@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(84, 'Usuario Prueba 83', 'prueba83@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(85, 'Usuario Prueba 84', 'prueba84@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(86, 'Usuario Prueba 85', 'prueba85@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(87, 'Usuario Prueba 86', 'prueba86@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(88, 'Usuario Prueba 87', 'prueba87@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(89, 'Usuario Prueba 88', 'prueba88@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(90, 'Usuario Prueba 89', 'prueba89@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(91, 'Usuario Prueba 90', 'prueba90@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(92, 'Usuario Prueba 91', 'prueba91@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(93, 'Usuario Prueba 92', 'prueba92@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(94, 'Usuario Prueba 93', 'prueba93@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(95, 'Usuario Prueba 94', 'prueba94@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(96, 'Usuario Prueba 95', 'prueba95@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(97, 'Usuario Prueba 96', 'prueba96@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(98, 'Usuario Prueba 97', 'prueba97@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(99, 'Usuario Prueba 98', 'prueba98@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(100, 'Usuario Prueba 99', 'prueba99@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(101, 'Usuario Prueba 100', 'prueba100@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(102, 'Usuario Prueba 101', 'prueba101@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(103, 'Usuario Prueba 102', 'prueba102@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(104, 'Usuario Prueba 103', 'prueba103@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(105, 'Usuario Prueba 104', 'prueba104@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(106, 'Usuario Prueba 105', 'prueba105@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(107, 'Usuario Prueba 106', 'prueba106@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(108, 'Usuario Prueba 107', 'prueba107@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(109, 'Usuario Prueba 108', 'prueba108@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(110, 'Usuario Prueba 109', 'prueba109@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(111, 'Usuario Prueba 110', 'prueba110@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(112, 'Usuario Prueba 111', 'prueba111@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(113, 'Usuario Prueba 112', 'prueba112@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(114, 'Usuario Prueba 113', 'prueba113@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(115, 'Usuario Prueba 114', 'prueba114@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(116, 'Usuario Prueba 115', 'prueba115@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(117, 'Usuario Prueba 116', 'prueba116@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(118, 'Usuario Prueba 117', 'prueba117@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(119, 'Usuario Prueba 118', 'prueba118@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(120, 'Usuario Prueba 119', 'prueba119@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(121, 'Usuario Prueba 120', 'prueba120@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(122, 'Usuario Prueba 121', 'prueba121@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(123, 'Usuario Prueba 122', 'prueba122@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(124, 'Usuario Prueba 123', 'prueba123@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(125, 'Usuario Prueba 124', 'prueba124@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(126, 'Usuario Prueba 125', 'prueba125@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(127, 'Usuario Prueba 126', 'prueba126@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(128, 'Usuario Prueba 127', 'prueba127@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(129, 'Usuario Prueba 128', 'prueba128@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(130, 'Usuario Prueba 129', 'prueba129@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(131, 'Usuario Prueba 130', 'prueba130@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(132, 'Usuario Prueba 131', 'prueba131@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(133, 'Usuario Prueba 132', 'prueba132@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(134, 'Usuario Prueba 133', 'prueba133@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(135, 'Usuario Prueba 134', 'prueba134@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(136, 'Usuario Prueba 135', 'prueba135@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(137, 'Usuario Prueba 136', 'prueba136@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(138, 'Usuario Prueba 137', 'prueba137@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(139, 'Usuario Prueba 138', 'prueba138@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(140, 'Usuario Prueba 139', 'prueba139@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(141, 'Usuario Prueba 140', 'prueba140@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(142, 'Usuario Prueba 141', 'prueba141@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(143, 'Usuario Prueba 142', 'prueba142@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(144, 'Usuario Prueba 143', 'prueba143@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(145, 'Usuario Prueba 144', 'prueba144@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(146, 'Usuario Prueba 145', 'prueba145@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(147, 'Usuario Prueba 146', 'prueba146@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(148, 'Usuario Prueba 147', 'prueba147@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(149, 'Usuario Prueba 148', 'prueba148@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(150, 'Usuario Prueba 149', 'prueba149@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(151, 'Usuario Prueba 150', 'prueba150@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(152, 'Usuario Prueba 151', 'prueba151@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(153, 'Usuario Prueba 152', 'prueba152@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(154, 'Usuario Prueba 153', 'prueba153@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(155, 'Usuario Prueba 154', 'prueba154@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(156, 'Usuario Prueba 155', 'prueba155@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(157, 'Usuario Prueba 156', 'prueba156@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(158, 'Usuario Prueba 157', 'prueba157@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(159, 'Usuario Prueba 158', 'prueba158@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(160, 'Usuario Prueba 159', 'prueba159@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(161, 'Usuario Prueba 160', 'prueba160@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(162, 'Usuario Prueba 161', 'prueba161@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(163, 'Usuario Prueba 162', 'prueba162@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(164, 'Usuario Prueba 163', 'prueba163@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(165, 'Usuario Prueba 164', 'prueba164@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(166, 'Usuario Prueba 165', 'prueba165@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(167, 'Usuario Prueba 166', 'prueba166@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(168, 'Usuario Prueba 167', 'prueba167@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(169, 'Usuario Prueba 168', 'prueba168@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(170, 'Usuario Prueba 169', 'prueba169@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(171, 'Usuario Prueba 170', 'prueba170@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(172, 'Usuario Prueba 171', 'prueba171@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(173, 'Usuario Prueba 172', 'prueba172@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(174, 'Usuario Prueba 173', 'prueba173@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(175, 'Usuario Prueba 174', 'prueba174@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(176, 'Usuario Prueba 175', 'prueba175@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(177, 'Usuario Prueba 176', 'prueba176@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(178, 'Usuario Prueba 177', 'prueba177@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(179, 'Usuario Prueba 178', 'prueba178@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(180, 'Usuario Prueba 179', 'prueba179@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(181, 'Usuario Prueba 180', 'prueba180@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(182, 'Usuario Prueba 181', 'prueba181@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(183, 'Usuario Prueba 182', 'prueba182@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(184, 'Usuario Prueba 183', 'prueba183@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(185, 'Usuario Prueba 184', 'prueba184@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(186, 'Usuario Prueba 185', 'prueba185@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(187, 'Usuario Prueba 186', 'prueba186@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(188, 'Usuario Prueba 187', 'prueba187@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(189, 'Usuario Prueba 188', 'prueba188@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(190, 'Usuario Prueba 189', 'prueba189@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(191, 'Usuario Prueba 190', 'prueba190@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(192, 'Usuario Prueba 191', 'prueba191@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(193, 'Usuario Prueba 192', 'prueba192@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(194, 'Usuario Prueba 193', 'prueba193@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(195, 'Usuario Prueba 194', 'prueba194@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(196, 'Usuario Prueba 195', 'prueba195@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(197, 'Usuario Prueba 196', 'prueba196@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(198, 'Usuario Prueba 197', 'prueba197@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(199, 'Usuario Prueba 198', 'prueba198@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(200, 'Usuario Prueba 199', 'prueba199@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(201, 'Usuario Prueba 200', 'prueba200@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(202, 'Usuario Prueba 201', 'prueba201@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(203, 'Usuario Prueba 202', 'prueba202@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(204, 'Usuario Prueba 203', 'prueba203@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(205, 'Usuario Prueba 204', 'prueba204@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(206, 'Usuario Prueba 205', 'prueba205@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(207, 'Usuario Prueba 206', 'prueba206@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(208, 'Usuario Prueba 207', 'prueba207@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(209, 'Usuario Prueba 208', 'prueba208@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(210, 'Usuario Prueba 209', 'prueba209@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(211, 'Usuario Prueba 210', 'prueba210@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(212, 'Usuario Prueba 211', 'prueba211@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(213, 'Usuario Prueba 212', 'prueba212@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(214, 'Usuario Prueba 213', 'prueba213@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(215, 'Usuario Prueba 214', 'prueba214@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(216, 'Usuario Prueba 215', 'prueba215@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(217, 'Usuario Prueba 216', 'prueba216@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(218, 'Usuario Prueba 217', 'prueba217@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(219, 'Usuario Prueba 218', 'prueba218@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(220, 'Usuario Prueba 219', 'prueba219@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(221, 'Usuario Prueba 220', 'prueba220@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(222, 'Usuario Prueba 221', 'prueba221@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(223, 'Usuario Prueba 222', 'prueba222@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(224, 'Usuario Prueba 223', 'prueba223@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(225, 'Usuario Prueba 224', 'prueba224@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(226, 'Usuario Prueba 225', 'prueba225@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(227, 'Usuario Prueba 226', 'prueba226@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(228, 'Usuario Prueba 227', 'prueba227@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(229, 'Usuario Prueba 228', 'prueba228@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(230, 'Usuario Prueba 229', 'prueba229@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(231, 'Usuario Prueba 230', 'prueba230@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(232, 'Usuario Prueba 231', 'prueba231@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(233, 'Usuario Prueba 232', 'prueba232@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(234, 'Usuario Prueba 233', 'prueba233@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(235, 'Usuario Prueba 234', 'prueba234@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(236, 'Usuario Prueba 235', 'prueba235@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(237, 'Usuario Prueba 236', 'prueba236@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(238, 'Usuario Prueba 237', 'prueba237@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(239, 'Usuario Prueba 238', 'prueba238@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(240, 'Usuario Prueba 239', 'prueba239@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(241, 'Usuario Prueba 240', 'prueba240@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(242, 'Usuario Prueba 241', 'prueba241@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(243, 'Usuario Prueba 242', 'prueba242@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(244, 'Usuario Prueba 243', 'prueba243@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(245, 'Usuario Prueba 244', 'prueba244@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(246, 'Usuario Prueba 245', 'prueba245@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(247, 'Usuario Prueba 246', 'prueba246@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(248, 'Usuario Prueba 247', 'prueba247@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(249, 'Usuario Prueba 248', 'prueba248@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(250, 'Usuario Prueba 249', 'prueba249@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W'),
(251, 'Usuario Prueba 250', 'prueba250@tradestream.com', '$2y$10$4JLcwpd.I0vlq1Xmx4SWk.PYUiRVTdGuajHrH6BHkdleIVKIsZ77W');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `inventario`
--
ALTER TABLE `inventario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=252;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
