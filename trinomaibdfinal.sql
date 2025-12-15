-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 15-08-2025 a las 16:17:28
-- Versión del servidor: 11.5.2-MariaDB
-- Versión de PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `trinomaibdfinal`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `apptrinomia_producto`
--

CREATE TABLE `apptrinomia_producto` (
  `id` bigint(20) NOT NULL,
  `id_unico` uuid NOT NULL,
  `tipo_prenda` varchar(50) NOT NULL,
  `qr_imagen` varchar(100) DEFAULT NULL,
  `qr_usado` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add producto', 7, 'add_producto'),
(26, 'Can change producto', 7, 'change_producto'),
(27, 'Can delete producto', 7, 'delete_producto'),
(28, 'Can view producto', 7, 'view_producto');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$U0ZAAbI9A9vEAfZ1rOKiTs$rHjmhhFpRH8Pe9mXW8mHELCp4GdCJcFhYcqx43cvKyE=', '2025-08-14 17:25:58.709653', 1, 'Juanigood', '', '', '', 1, 1, '2025-08-11 02:54:19.077422');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-08-14 17:27:41.160259', '1', 'Pantalones (aa4ffb31-0f97-45c9-97c9-6b92475386eb)', 1, '[{\"added\": {}}]', 7, 1),
(2, '2025-08-14 17:28:46.864888', '2', 'Camisas (d0e26148-bb87-4d10-a17f-d8c3511bab4c)', 1, '[{\"added\": {}}]', 7, 1),
(3, '2025-08-14 17:29:21.374900', '2', 'Camisas (d0e26148-bb87-4d10-a17f-d8c3511bab4c)', 3, '', 7, 1),
(4, '2025-08-14 17:29:28.308254', '1', 'Pantalones (aa4ffb31-0f97-45c9-97c9-6b92475386eb)', 3, '', 7, 1),
(5, '2025-08-14 17:30:57.386977', '3', 'Polerones (61fd0378-9b68-483e-a52a-bb2472e82c5f)', 1, '[{\"added\": {}}]', 7, 1),
(6, '2025-08-15 03:12:15.452370', '3', 'Polerones (61fd0378-9b68-483e-a52a-bb2472e82c5f)', 3, '', 7, 1),
(7, '2025-08-15 03:12:20.080213', '4', 'Pantalones (839faa41-7f23-427a-bf48-df8534183a51)', 1, '[{\"added\": {}}]', 7, 1),
(8, '2025-08-15 03:17:36.748390', '4', 'Pantalones (839faa41-7f23-427a-bf48-df8534183a51)', 3, '', 7, 1),
(9, '2025-08-15 03:17:50.478661', '5', 'Poleras (7b897721-9dc6-47aa-9d17-d206d40c45ad)', 1, '[{\"added\": {}}]', 7, 1),
(10, '2025-08-15 03:19:49.771795', '5', 'Poleras (7b897721-9dc6-47aa-9d17-d206d40c45ad)', 3, '', 7, 1),
(11, '2025-08-15 04:01:57.599733', '6', 'Pantalones (110eab12-b79c-4fd4-9d17-cded05df64e4)', 1, '[{\"added\": {}}]', 7, 1),
(12, '2025-08-15 04:06:26.071251', '6', 'Pantalones (110eab12-b79c-4fd4-9d17-cded05df64e4)', 3, '', 7, 1),
(13, '2025-08-15 04:06:29.702484', '7', 'Pantalones (7b0d5c94-c4e8-4529-b450-a96390f8dcd8)', 1, '[{\"added\": {}}]', 7, 1),
(14, '2025-08-15 12:18:42.052057', '7', 'Pantalones (7b0d5c94-c4e8-4529-b450-a96390f8dcd8)', 3, '', 7, 1),
(15, '2025-08-15 12:18:45.405478', '8', 'Pantalones (d1651729-03cf-4b04-8416-0c98bccea75f)', 1, '[{\"added\": {}}]', 7, 1),
(16, '2025-08-15 12:18:51.174382', '9', 'Poleras (cd037b13-aabd-4102-b251-db89f0ef0730)', 1, '[{\"added\": {}}]', 7, 1),
(17, '2025-08-15 12:18:54.845689', '10', 'Vestidos (25f23e8f-e279-4c83-91f0-f218f690b9be)', 1, '[{\"added\": {}}]', 7, 1),
(18, '2025-08-15 12:18:59.046495', '11', 'Camisas (5a2b38c2-eb29-4c93-897e-5ac974d095e4)', 1, '[{\"added\": {}}]', 7, 1),
(19, '2025-08-15 12:21:55.451360', '9', 'Poleras (cd037b13-aabd-4102-b251-db89f0ef0730)', 3, '', 7, 1),
(20, '2025-08-15 12:22:00.630941', '11', 'Camisas (5a2b38c2-eb29-4c93-897e-5ac974d095e4)', 3, '', 7, 1),
(21, '2025-08-15 12:22:03.000267', '10', 'Vestidos (25f23e8f-e279-4c83-91f0-f218f690b9be)', 3, '', 7, 1),
(22, '2025-08-15 12:22:05.343581', '8', 'Pantalones (d1651729-03cf-4b04-8416-0c98bccea75f)', 3, '', 7, 1),
(23, '2025-08-15 12:28:47.323235', '12', 'Pantalones (3dd4b8ac-3fff-4fbe-b4f8-70c581a0a6dc)', 1, '[{\"added\": {}}]', 7, 1),
(24, '2025-08-15 12:28:52.601144', '13', 'Poleras (986daab8-74d2-4f5f-9abe-3693722949df)', 1, '[{\"added\": {}}]', 7, 1),
(25, '2025-08-15 12:28:57.507569', '14', 'Pantalones (6b87123a-3bb8-414f-b847-ca260a5ccc94)', 1, '[{\"added\": {}}]', 7, 1),
(26, '2025-08-15 12:34:49.358724', '14', 'Pantalones (6b87123a-3bb8-414f-b847-ca260a5ccc94)', 3, '', 7, 1),
(27, '2025-08-15 12:34:51.767533', '13', 'Poleras (986daab8-74d2-4f5f-9abe-3693722949df)', 3, '', 7, 1),
(28, '2025-08-15 12:34:54.551817', '12', 'Pantalones (3dd4b8ac-3fff-4fbe-b4f8-70c581a0a6dc)', 3, '', 7, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(7, 'AppTrinomia', 'producto'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'AppTrinomia', '0001_initial', '2025-08-11 02:52:35.430462'),
(2, 'contenttypes', '0001_initial', '2025-08-11 02:52:35.484812'),
(3, 'auth', '0001_initial', '2025-08-11 02:52:35.870203'),
(4, 'admin', '0001_initial', '2025-08-11 02:52:35.947317'),
(5, 'admin', '0002_logentry_remove_auto_add', '2025-08-11 02:52:35.953098'),
(6, 'admin', '0003_logentry_add_action_flag_choices', '2025-08-11 02:52:35.959309'),
(7, 'contenttypes', '0002_remove_content_type_name', '2025-08-11 02:52:36.015441'),
(8, 'auth', '0002_alter_permission_name_max_length', '2025-08-11 02:52:36.068589'),
(9, 'auth', '0003_alter_user_email_max_length', '2025-08-11 02:52:36.090918'),
(10, 'auth', '0004_alter_user_username_opts', '2025-08-11 02:52:36.097255'),
(11, 'auth', '0005_alter_user_last_login_null', '2025-08-11 02:52:36.128842'),
(12, 'auth', '0006_require_contenttypes_0002', '2025-08-11 02:52:36.130886'),
(13, 'auth', '0007_alter_validators_add_error_messages', '2025-08-11 02:52:36.138703'),
(14, 'auth', '0008_alter_user_username_max_length', '2025-08-11 02:52:36.175035'),
(15, 'auth', '0009_alter_user_last_name_max_length', '2025-08-11 02:52:36.197198'),
(16, 'auth', '0010_alter_group_name_max_length', '2025-08-11 02:52:36.218898'),
(17, 'auth', '0011_update_proxy_permissions', '2025-08-11 02:52:36.225894'),
(18, 'auth', '0012_alter_user_first_name_max_length', '2025-08-11 02:52:36.249271'),
(19, 'sessions', '0001_initial', '2025-08-11 02:52:36.283270'),
(20, 'AppTrinomia', '0002_remove_producto_accesorio_remove_producto_material', '2025-08-14 17:27:25.402836'),
(21, 'AppTrinomia', '0003_producto_qr_usado', '2025-08-15 03:36:19.676067');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('ct5bjun0lpr9uzzk04apwzjuub6oruk4', '.eJxVjEEOwiAQRe_C2hCQOhSX7nsGMsMMUjU0Ke3KeHfbpAvd_vfef6uI61Li2mSOI6ursur0uxGmp9Qd8APrfdJpqss8kt4VfdCmh4nldTvcv4OCrWy1QEcuGyD25MGYHPrkPQQm0xlxiYJnkgwOL8BnCs5SIN4ci5h7tOrzBfKgOJg:1umbiA:lHlbhIcQRVelV4WJlmBIbjXVYOhEJzGUwuG4637BqMo', '2025-08-28 17:25:58.711861');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `apptrinomia_producto`
--
ALTER TABLE `apptrinomia_producto`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_unico` (`id_unico`);

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `apptrinomia_producto`
--
ALTER TABLE `apptrinomia_producto`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
