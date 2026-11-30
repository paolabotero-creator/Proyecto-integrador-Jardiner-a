-- EVIDENCIA 3 - PASO 3: CREACION Y CARGA DEL DATA MART
-- Modelo corregido: Dim_Tiempo, Dim_Producto (incluye categoria),
-- Dim_Cliente, Dim_Empleado, Dim_Oficina y Hecho_Ventas.
-- Grano: una fila por cada detalle de pedido entregado.

CREATE DATABASE IF NOT EXISTS jardineria_datamart
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE jardineria_datamart;

-- Reconstruccion controlada del Data Mart.
DROP TABLE IF EXISTS Hecho_Ventas;
DROP TABLE IF EXISTS Dim_Oficina;
DROP TABLE IF EXISTS Dim_Empleado;
DROP TABLE IF EXISTS Dim_Cliente;
DROP TABLE IF EXISTS Dim_Producto;
DROP TABLE IF EXISTS Dim_Tiempo;

CREATE TABLE Dim_Tiempo (
    id_tiempo INT NOT NULL AUTO_INCREMENT,
    fecha DATE NOT NULL,
    dia TINYINT NOT NULL,
    mes TINYINT NOT NULL,
    nombre_mes VARCHAR(15) NOT NULL,
    trimestre TINYINT NOT NULL,
    anio SMALLINT NOT NULL,
    PRIMARY KEY (id_tiempo),
    UNIQUE KEY uq_dim_tiempo_fecha (fecha)
) ENGINE=InnoDB;

CREATE TABLE Dim_Producto (
    id_producto INT NOT NULL AUTO_INCREMENT,
    id_producto_origen INT NOT NULL,
    codigo_producto VARCHAR(15) NOT NULL,
    nombre VARCHAR(70) NOT NULL,
    id_categoria_origen INT NOT NULL,
    nombre_categoria VARCHAR(50) NOT NULL,
    dimensiones VARCHAR(25),
    proveedor VARCHAR(50),
    precio_venta DECIMAL(15,2) NOT NULL,
    PRIMARY KEY (id_producto),
    UNIQUE KEY uq_dim_producto_origen (id_producto_origen)
) ENGINE=InnoDB;

CREATE TABLE Dim_Cliente (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    id_cliente_origen INT NOT NULL,
    nombre_cliente VARCHAR(50) NOT NULL,
    nombre_contacto VARCHAR(30),
    apellido_contacto VARCHAR(30),
    telefono VARCHAR(15),
    ciudad VARCHAR(50),
    region VARCHAR(50),
    pais VARCHAR(50),
    PRIMARY KEY (id_cliente),
    UNIQUE KEY uq_dim_cliente_origen (id_cliente_origen)
) ENGINE=InnoDB;

CREATE TABLE Dim_Empleado (
    id_empleado INT NOT NULL AUTO_INCREMENT,
    id_empleado_origen INT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    email VARCHAR(100) NOT NULL,
    puesto VARCHAR(50),
    PRIMARY KEY (id_empleado),
    UNIQUE KEY uq_dim_empleado_origen (id_empleado_origen)
) ENGINE=InnoDB;

CREATE TABLE Dim_Oficina (
    id_oficina INT NOT NULL AUTO_INCREMENT,
    id_oficina_origen INT NOT NULL,
    ciudad VARCHAR(30) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    region VARCHAR(50),
    codigo_postal VARCHAR(10),
    PRIMARY KEY (id_oficina),
    UNIQUE KEY uq_dim_oficina_origen (id_oficina_origen)
) ENGINE=InnoDB;

CREATE TABLE Hecho_Ventas (
    id_venta BIGINT NOT NULL AUTO_INCREMENT,
    id_tiempo INT NOT NULL,
    id_producto INT NOT NULL,
    id_cliente INT NOT NULL,
    id_empleado INT NULL,
    id_oficina INT NULL,
    id_pedido_origen INT NOT NULL,
    id_detalle_origen INT NOT NULL,
    cantidad_vendida INT NOT NULL,
    precio_unitario DECIMAL(15,2) NOT NULL,
    total_venta DECIMAL(17,2) NOT NULL,
    PRIMARY KEY (id_venta),
    UNIQUE KEY uq_hecho_detalle_origen (id_detalle_origen),
    KEY ix_hecho_tiempo (id_tiempo),
    KEY ix_hecho_producto (id_producto),
    KEY ix_hecho_cliente (id_cliente),
    KEY ix_hecho_empleado (id_empleado),
    KEY ix_hecho_oficina (id_oficina),
    CONSTRAINT fk_hecho_tiempo FOREIGN KEY (id_tiempo) REFERENCES Dim_Tiempo(id_tiempo),
    CONSTRAINT fk_hecho_producto FOREIGN KEY (id_producto) REFERENCES Dim_Producto(id_producto),
    CONSTRAINT fk_hecho_cliente FOREIGN KEY (id_cliente) REFERENCES Dim_Cliente(id_cliente),
    CONSTRAINT fk_hecho_empleado FOREIGN KEY (id_empleado) REFERENCES Dim_Empleado(id_empleado),
    CONSTRAINT fk_hecho_oficina FOREIGN KEY (id_oficina) REFERENCES Dim_Oficina(id_oficina)
) ENGINE=InnoDB;

-- 1. Dimensiones: se generan claves subrogadas AUTO_INCREMENT.
INSERT INTO Dim_Producto
(id_producto_origen, codigo_producto, nombre, id_categoria_origen,
 nombre_categoria, dimensiones, proveedor, precio_venta)
SELECT p.ID_producto, p.CodigoProducto, p.nombre, c.Id_Categoria,
       c.Desc_Categoria, p.dimensiones, p.proveedor, p.precio_venta
FROM jardineria_staging.stg_producto p
INNER JOIN jardineria_staging.stg_categoria_producto c
        ON c.Id_Categoria = p.Categoria;

INSERT INTO Dim_Cliente
(id_cliente_origen, nombre_cliente, nombre_contacto, apellido_contacto,
 telefono, ciudad, region, pais)
SELECT ID_cliente, nombre_cliente, nombre_contacto, apellido_contacto,
       telefono, ciudad, region, pais
FROM jardineria_staging.stg_cliente;

INSERT INTO Dim_Empleado
(id_empleado_origen, nombre, apellido1, apellido2, email, puesto)
SELECT ID_empleado, nombre, apellido1, apellido2, email, puesto
FROM jardineria_staging.stg_empleado;

INSERT INTO Dim_Oficina
(id_oficina_origen, ciudad, pais, region, codigo_postal)
SELECT ID_oficina, ciudad, pais, region, codigo_postal
FROM jardineria_staging.stg_oficina;

-- 2. Dim_Tiempo: solo fechas de pedidos entregados con detalle.
INSERT INTO Dim_Tiempo (fecha, dia, mes, nombre_mes, trimestre, anio)
SELECT DISTINCT
       p.fecha_pedido,
       DAY(p.fecha_pedido),
       MONTH(p.fecha_pedido),
       CASE MONTH(p.fecha_pedido)
         WHEN 1 THEN 'Enero' WHEN 2 THEN 'Febrero'
         WHEN 3 THEN 'Marzo' WHEN 4 THEN 'Abril'
         WHEN 5 THEN 'Mayo' WHEN 6 THEN 'Junio'
         WHEN 7 THEN 'Julio' WHEN 8 THEN 'Agosto'
         WHEN 9 THEN 'Septiembre' WHEN 10 THEN 'Octubre'
         WHEN 11 THEN 'Noviembre' WHEN 12 THEN 'Diciembre'
       END,
       QUARTER(p.fecha_pedido),
       YEAR(p.fecha_pedido)
FROM jardineria_staging.stg_pedido p
INNER JOIN jardineria_staging.stg_detalle_pedido d
        ON d.ID_pedido = p.ID_pedido
WHERE p.estado = 'Entregado'
  AND p.fecha_pedido IS NOT NULL;

-- 3. Hechos: una fila por detalle de pedido entregado.
-- El vendedor y la oficina se obtienen desde el representante del cliente.
INSERT INTO Hecho_Ventas
(id_tiempo, id_producto, id_cliente, id_empleado, id_oficina,
 id_pedido_origen, id_detalle_origen, cantidad_vendida,
 precio_unitario, total_venta)
SELECT
    dt.id_tiempo,
    dp.id_producto,
    dc.id_cliente,
    de.id_empleado,
    dof.id_oficina,
    p.ID_pedido,
    d.ID_detalle_pedido,
    d.cantidad,
    d.precio_unidad,
    ROUND(d.cantidad * d.precio_unidad, 2)
FROM jardineria_staging.stg_detalle_pedido d
INNER JOIN jardineria_staging.stg_pedido p
        ON p.ID_pedido = d.ID_pedido
INNER JOIN Dim_Tiempo dt
        ON dt.fecha = p.fecha_pedido
INNER JOIN Dim_Producto dp
        ON dp.id_producto_origen = d.ID_producto
INNER JOIN Dim_Cliente dc
        ON dc.id_cliente_origen = p.ID_cliente
LEFT JOIN jardineria_staging.stg_cliente c
       ON c.ID_cliente = p.ID_cliente
LEFT JOIN Dim_Empleado de
       ON de.id_empleado_origen = c.ID_empleado_rep_ventas
LEFT JOIN jardineria_staging.stg_empleado e
       ON e.ID_empleado = c.ID_empleado_rep_ventas
LEFT JOIN Dim_Oficina dof
       ON dof.id_oficina_origen = e.ID_oficina
WHERE p.estado = 'Entregado';

-- 4. Validaciones de carga.
SELECT 'Dim_Tiempo' AS tabla, COUNT(*) AS registros FROM Dim_Tiempo
UNION ALL SELECT 'Dim_Producto', COUNT(*) FROM Dim_Producto
UNION ALL SELECT 'Dim_Cliente', COUNT(*) FROM Dim_Cliente
UNION ALL SELECT 'Dim_Empleado', COUNT(*) FROM Dim_Empleado
UNION ALL SELECT 'Dim_Oficina', COUNT(*) FROM Dim_Oficina
UNION ALL SELECT 'Hecho_Ventas', COUNT(*) FROM Hecho_Ventas;

-- 5. Análisis: producto más vendido por unidades.
SELECT dp.nombre, dp.nombre_categoria,
       SUM(hv.cantidad_vendida) AS unidades_vendidas
FROM Hecho_Ventas hv
INNER JOIN Dim_Producto dp ON dp.id_producto = hv.id_producto
GROUP BY dp.id_producto, dp.nombre, dp.nombre_categoria
ORDER BY unidades_vendidas DESC
LIMIT 1;

-- 6. Análisis: año con mayor valor de ventas.
SELECT dt.anio, SUM(hv.total_venta) AS ventas_totales
FROM Hecho_Ventas hv
INNER JOIN Dim_Tiempo dt ON dt.id_tiempo = hv.id_tiempo
GROUP BY dt.anio
ORDER BY ventas_totales DESC;

-- 7. Control de integridad: cantidad de hechos y detalles entregados.
SELECT
  (SELECT COUNT(*)
   FROM jardineria_staging.stg_detalle_pedido d
   INNER JOIN jardineria_staging.stg_pedido p ON p.ID_pedido = d.ID_pedido
   WHERE p.estado = 'Entregado') AS detalles_entregados_staging,
  (SELECT COUNT(*) FROM Hecho_Ventas) AS hechos_cargados;

-- 8. Revisión de pedidos excluidos por estado.
SELECT estado, COUNT(*) AS cantidad_pedidos
FROM jardineria_staging.stg_pedido
GROUP BY estado
ORDER BY cantidad_pedidos DESC;