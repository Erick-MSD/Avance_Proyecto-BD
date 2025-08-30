USE dark_kitchen;

CREATE TABLE `Marca` (
  `id_marca` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(80) NOT NULL UNIQUE,
  `cocina_fusion` VARCHAR(120) NOT NULL,
  `activa` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY(`id_marca`)
);

CREATE TABLE `Local` (
  `id_local` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(80) NOT NULL,
  `ciudad` VARCHAR(80) NOT NULL,
  `direccion` VARCHAR(180) NOT NULL,
  `activa` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY(`id_local`)
);

CREATE TABLE `Plataforma` (
  `id_plataforma` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(60) NOT NULL UNIQUE,
  PRIMARY KEY(`id_plataforma`)
);

CREATE TABLE `Categoria` (
  `id_categoria` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(60) NOT NULL UNIQUE,
  PRIMARY KEY(`id_categoria`)
);

CREATE TABLE `Cliente` (
  `id_cliente` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `email` VARCHAR(120),
  `telefono` VARCHAR(20) NOT NULL,
  PRIMARY KEY(`id_cliente`)
);

CREATE TABLE `Platillo` (
  `id_platillo` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_marca` INT UNSIGNED NOT NULL,
  `id_categoria` INT UNSIGNED NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `precio` DECIMAL(10,2) NOT NULL,
  `activo` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY(`id_platillo`),
  FOREIGN KEY(`id_marca`) REFERENCES `Marca`(`id_marca`),
  FOREIGN KEY(`id_categoria`) REFERENCES `Categoria`(`id_categoria`)
);

CREATE TABLE `Ingrediente` (
  `id_ingrediente` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL UNIQUE,
  `unidad` ENUM('g', 'kg', 'ml', 'l', 'pz') NOT NULL,
  PRIMARY KEY(`id_ingrediente`)
);

CREATE TABLE `Receta` (
  `id_platillo` INT UNSIGNED NOT NULL,
  `id_ingrediente` INT UNSIGNED NOT NULL,
  `cantidad` DECIMAL(10,3) NOT NULL,
  PRIMARY KEY(`id_platillo`, `id_ingrediente`),
  FOREIGN KEY(`id_platillo`) REFERENCES `Platillo`(`id_platillo`),
  FOREIGN KEY(`id_ingrediente`) REFERENCES `Ingrediente`(`id_ingrediente`)
);

CREATE TABLE `Promocion` (
  `id_promocion` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `tipo` ENUM('PCT', 'MONTO', 'ENVIO') NOT NULL,
  `valor` DECIMAL(10,2) NOT NULL,
  `codigo` VARCHAR(40) NOT NULL,
  `vigente_desde` DATE NOT NULL,
  `vigente_hasta` DATE NOT NULL,
  `activa` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY(`id_promocion`)
);

CREATE TABLE `Repartidor` (
  `id_repartidor` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_plataforma` INT UNSIGNED NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `externo_id` VARCHAR(60) NOT NULL,
  PRIMARY KEY(`id_repartidor`),
  FOREIGN KEY(`id_plataforma`) REFERENCES `Plataforma`(`id_plataforma`)
);

CREATE TABLE `Pedido` (
  `id_pedido` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_plataforma` INT UNSIGNED NOT NULL,
  `id_local` INT UNSIGNED NOT NULL,
  `id_cliente` INT UNSIGNED NOT NULL,
  `id_repartidor` INT UNSIGNED NOT NULL,
  `fecha_hora` DATETIME NOT NULL,
  `estatus` ENUM('CREADO', 'ACEPTADO', 'EN_PREPARACION', 'EN_CAMINO', 'ENTREGADO', 'CANCELADO') NOT NULL,
  PRIMARY KEY(`id_pedido`),
  FOREIGN KEY(`id_plataforma`) REFERENCES `Plataforma`(`id_plataforma`),
  FOREIGN KEY(`id_local`) REFERENCES `Local`(`id_local`),
  FOREIGN KEY(`id_cliente`) REFERENCES `Cliente`(`id_cliente`),
  FOREIGN KEY(`id_repartidor`) REFERENCES `Repartidor`(`id_repartidor`)
);

CREATE TABLE `Pedido_item` (
  `id_pedido_item` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_pedido` INT UNSIGNED NOT NULL,
  `id_platillo` INT UNSIGNED NOT NULL,
  `cantidad` INT UNSIGNED NOT NULL,
  `precio_unitario` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY(`id_pedido_item`),
  FOREIGN KEY(`id_pedido`) REFERENCES `Pedido`(`id_pedido`),
  FOREIGN KEY(`id_platillo`) REFERENCES `Platillo`(`id_platillo`)
);

CREATE TABLE `Pedido_promocion` (
  `id_pedido` INT UNSIGNED NOT NULL,
  `id_promocion` INT UNSIGNED NOT NULL,
  PRIMARY KEY(`id_pedido`, `id_promocion`),
  FOREIGN KEY(`id_promocion`) REFERENCES `Promocion`(`id_promocion`),
  FOREIGN KEY(`id_pedido`) REFERENCES `Pedido`(`id_pedido`)
);

CREATE TABLE `Pago` (
  `id_pago` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_pedido` INT UNSIGNED NOT NULL,
  `metodo` ENUM('TARJETA', 'EFECTIVO', 'WALLET', 'TRANSFERENCIA') NOT NULL,
  `monto` DECIMAL(10,2) NOT NULL,
  `autorizado` TINYINT(1) NOT NULL DEFAULT 1,
  `referencia` VARCHAR(80) NOT NULL,
  `fecha_hora` DATETIME NOT NULL,
  PRIMARY KEY(`id_pago`),
  FOREIGN KEY(`id_pedido`) REFERENCES `Pedido`(`id_pedido`)
);
