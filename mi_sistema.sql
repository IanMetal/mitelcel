-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 13-04-2026 a las 17:51:56
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `mi_sistema`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recargas`
--

CREATE TABLE `recargas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `plan` varchar(100) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `metodo_pago` varchar(50) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `recargas`
--

INSERT INTO `recargas` (`id`, `usuario_id`, `plan`, `monto`, `metodo_pago`, `fecha`) VALUES
(1, 12, 'Plan 200', 200.00, 'OXXO', '2026-02-24 15:58:31'),
(2, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-02-24 16:04:50'),
(3, 1, 'Plan 150', 150.00, 'OXXO', '2026-02-24 16:05:37'),
(4, 1, 'Plan 200', 200.00, 'Tarjeta', '2026-02-24 16:14:32'),
(5, 1, 'Plan 300', 300.00, 'OXXO', '2026-02-24 16:34:57'),
(6, 12, 'Plan 150', 150.00, 'Tarjeta', '2026-02-24 16:42:49'),
(7, 1, 'Plan 100', 100.00, 'Tarjeta', '2026-02-25 17:29:52'),
(8, 1, 'Plan 500', 500.00, 'Tarjeta', '2026-02-25 18:08:38'),
(9, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-02-25 18:11:35'),
(10, 12, 'Plan 100', 100.00, 'Tarjeta', '2026-02-25 18:12:36'),
(11, 1, 'Plan 100', 100.00, 'Tarjeta', '2026-02-25 18:54:50'),
(12, 12, 'Plan 300', 300.00, 'Tarjeta', '2026-02-25 21:45:13'),
(13, 12, 'Plan 500', 500.00, 'Tarjeta', '2026-02-28 19:38:02'),
(14, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-02-28 19:53:24'),
(15, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-01 02:07:22'),
(16, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-01 02:07:34'),
(17, 12, 'Plan 500', 500.00, 'Tarjeta', '2026-03-02 15:25:49'),
(18, 12, 'Plan 500', 500.00, 'Tarjeta', '2026-03-02 15:45:25'),
(19, 12, 'Plan 500', 500.00, 'Tarjeta', '2026-03-02 15:46:20'),
(20, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 16:08:33'),
(21, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 19:02:13'),
(22, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 19:09:32'),
(23, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 19:09:50'),
(24, 12, 'Plan 100', 100.00, 'Tarjeta', '2026-03-02 19:29:44'),
(25, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 19:30:30'),
(26, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 19:53:43'),
(27, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 19:54:02'),
(28, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 19:59:23'),
(29, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 20:04:34'),
(30, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 20:04:44'),
(31, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 20:11:05'),
(32, 12, 'Plan 50', 50.00, 'Tarjeta', '2026-03-02 21:42:14'),
(33, 12, 'Plan 150', 150.00, 'Tarjeta', '2026-03-03 14:30:58');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarjetas`
--

CREATE TABLE `tarjetas` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `banco` varchar(100) NOT NULL,
  `saldo` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarjetas`
--

INSERT INTO `tarjetas` (`id`, `usuario_id`, `numero`, `banco`, `saldo`) VALUES
(1, 1, '98034573048704', 'Banorte', 500.00),
(2, 12, '34567890', 'bbva', 249.00),
(3, 12, '464576648655', 'azteca', 50.00),
(4, 1, '444444444444', 'santander', 500.00),
(5, 1, '345475756879797', 'MULTIVA', 680.00),
(6, 1, '12345678910', 'bienestar', 480.00),
(7, 1, '00000000000000000000', 'MULTIVA', 400.00),
(8, 12, '46475786', 'bienestar', 350.00),
(9, 12, '29739339', 'bank of America', 150.00),
(10, 12, '583493973', 'MULTIVA', 500.00),
(11, 12, '8338830', 'santander', 1750.00),
(12, 1, '892828', 'bank of America', 3000.00),
(13, 1, '273782368', 'bbva', 4000.00),
(14, 1, '273782368', 'bbva', 4000.00),
(15, 1, '473875093', 'bienestar', 300.00),
(16, 1, '638262', 'HSBC', 100000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `telefono`, `correo`, `password`, `foto`) VALUES
(1, 'edgar', '8441743020', 'obedamaro6@gmail.com', '$2y$10$B/bALjqsJowMPjM8LydffOovM31PU6IBqon05fEAQ8IQ5qfWL0z22', 'uploads/1772043853_mago de oz (2).jpg'),
(2, 'iani', '8446101491', 'ianoparaz28@gmail.com', '$2y$10$RpyM8rYTYP/OydIkC5O15u.FMlMORHcyeAUTuCBdzQFxiqo6ZetSa', NULL),
(5, 'luis', '8447890989', 'luisitoperez@gmail.com', '$2y$10$Ec/UXLcSfdx/3uzVCYerfuI/1Tl8K5mvy/01ErljLhXu5Sl6VBEB2', NULL),
(8, 'Paula', '3400', 'iangaelp@gmail.com', '$2y$10$gibAl5bO0cJip.Tj1xrR5ejOWBchg0QG5yMw54dPtFK7IJ35rausu', NULL),
(10, 'carlos', '8441235487', 'carlosrdz@gmail.com', '$2y$10$YxDTrWS4iSPN8wNLlhA8yekJ1akuAjJqwAlDFv9BBEMgEIE3CBHBa', NULL),
(11, 'david belmares', '844009774', 'dbelmares@utc.edu.mx', '$2y$10$QL5xdtVa9xXP61ViZ7vSJOuJ9kTexHMBNR0k7uiKcJuUubQNj3oou', 'uploads/1771434804_p club.jpg'),
(12, 'Ian Gael ', '8443109876', '24040063@utc.edu.mx', '$2y$10$GmMS6ZlexXNYFfFx2elJ5ODmWsPbcTWkIV3aqy4ygudONu5tnGAte', 'uploads/1772549270_barakaldo.jpg'),
(13, 'Roberto', '8442609676', 'Rperez@utc.edu.mx', '$2y$10$ydbJL/H/wA4.JkDcRPsRdewRIYycBoq3Xvxqwj89PtfoGpu/EMFom', NULL),
(14, 'Abril', '8447766009', 'bangwookjin@gmail.com', '$2y$10$LxNp694PvncoyAo4wMwx7O5pPUJyB737q8EzymdiJExbyll5bxrFa', 'uploads/1771465203_Mago de oz.jpg'),
(15, 'edgar amaro', '8441743020', '24040059@alumno.utc.edu.mx', '$2y$10$KDiaCt0jihglin6X110QE.36KIkzAG76MKE361gRaDKyfHQwdvSjK', NULL),
(16, 'carlos', '8446780998', 'amarocarlos073@gmail.com', '$2y$10$U1So/vBmL6Qy7i1jtvJF5.uOMhDBeYx7KorPioxy52OQ.WBEe5Iam', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `recargas`
--
ALTER TABLE `recargas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `tarjetas`
--
ALTER TABLE `tarjetas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `recargas`
--
ALTER TABLE `recargas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `tarjetas`
--
ALTER TABLE `tarjetas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `recargas`
--
ALTER TABLE `recargas`
  ADD CONSTRAINT `recargas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `tarjetas`
--
ALTER TABLE `tarjetas`
  ADD CONSTRAINT `tarjetas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
