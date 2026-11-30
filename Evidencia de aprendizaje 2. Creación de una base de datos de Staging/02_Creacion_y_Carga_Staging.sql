-- EVIDENCIA 3 - PASO 2: CREACION Y CARGA DE STAGING
-- Las tablas stg_ se crean sin claves foraneas y con fecha_carga.

CREATE DATABASE IF NOT EXISTS jardineria_staging
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Reconstruccion limpia de las ocho tablas de staging.
DROP TABLE IF EXISTS jardineria_staging.stg_detalle_pedido;
DROP TABLE IF EXISTS jardineria_staging.stg_pago;
DROP TABLE IF EXISTS jardineria_staging.stg_pedido;
DROP TABLE IF EXISTS jardineria_staging.stg_producto;
DROP TABLE IF EXISTS jardineria_staging.stg_cliente;
DROP TABLE IF EXISTS jardineria_staging.stg_empleado;
DROP TABLE IF EXISTS jardineria_staging.stg_categoria_producto;
DROP TABLE IF EXISTS jardineria_staging.stg_oficina;

-- LIKE copia columnas e indices, pero no las restricciones FK.
CREATE TABLE jardineria_staging.stg_oficina LIKE jardineria.oficina;
CREATE TABLE jardineria_staging.stg_empleado LIKE jardineria.empleado;
CREATE TABLE jardineria_staging.stg_categoria_producto LIKE jardineria.categoria_producto;
CREATE TABLE jardineria_staging.stg_cliente LIKE jardineria.cliente;
CREATE TABLE jardineria_staging.stg_pedido LIKE jardineria.pedido;
CREATE TABLE jardineria_staging.stg_producto LIKE jardineria.producto;
CREATE TABLE jardineria_staging.stg_detalle_pedido LIKE jardineria.detalle_pedido;
CREATE TABLE jardineria_staging.stg_pago LIKE jardineria.pago;

ALTER TABLE jardineria_staging.stg_oficina ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE jardineria_staging.stg_empleado ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE jardineria_staging.stg_categoria_producto ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE jardineria_staging.stg_cliente ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE jardineria_staging.stg_pedido ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE jardineria_staging.stg_producto ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE jardineria_staging.stg_detalle_pedido ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE jardineria_staging.stg_pago ADD COLUMN fecha_carga DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

-- EXTRACCION Y CARGA: primero tablas padre y luego tablas dependientes.
TRUNCATE TABLE jardineria_staging.stg_detalle_pedido;
TRUNCATE TABLE jardineria_staging.stg_pago;
TRUNCATE TABLE jardineria_staging.stg_pedido;
TRUNCATE TABLE jardineria_staging.stg_producto;
TRUNCATE TABLE jardineria_staging.stg_cliente;
TRUNCATE TABLE jardineria_staging.stg_empleado;
TRUNCATE TABLE jardineria_staging.stg_categoria_producto;
TRUNCATE TABLE jardineria_staging.stg_oficina;

INSERT INTO jardineria_staging.stg_oficina
(ID_oficina,codigo_oficina,ciudad,pais,region,codigo_postal,telefono,linea_direccion1,linea_direccion2)
SELECT ID_oficina,codigo_oficina,ciudad,pais,region,codigo_postal,telefono,linea_direccion1,linea_direccion2
FROM jardineria.oficina;

INSERT INTO jardineria_staging.stg_empleado
(ID_empleado,nombre,apellido1,apellido2,extension,email,ID_oficina,ID_jefe,puesto)
SELECT ID_empleado,nombre,apellido1,apellido2,extension,email,ID_oficina,ID_jefe,puesto
FROM jardineria.empleado;

INSERT INTO jardineria_staging.stg_categoria_producto
(Id_Categoria,Desc_Categoria,descripcion_texto,descripcion_html,imagen)
SELECT Id_Categoria,Desc_Categoria,descripcion_texto,descripcion_html,imagen
FROM jardineria.categoria_producto;

INSERT INTO jardineria_staging.stg_cliente
(ID_cliente,nombre_cliente,nombre_contacto,apellido_contacto,telefono,fax,linea_direccion1,linea_direccion2,ciudad,region,pais,codigo_postal,ID_empleado_rep_ventas,limite_credito)
SELECT ID_cliente,nombre_cliente,nombre_contacto,apellido_contacto,telefono,fax,linea_direccion1,linea_direccion2,ciudad,region,pais,codigo_postal,ID_empleado_rep_ventas,limite_credito
FROM jardineria.cliente;

INSERT INTO jardineria_staging.stg_pedido
(ID_pedido,fecha_pedido,fecha_esperada,fecha_entrega,estado,comentarios,ID_cliente)
SELECT ID_pedido,fecha_pedido,fecha_esperada,fecha_entrega,estado,comentarios,ID_cliente
FROM jardineria.pedido;

INSERT INTO jardineria_staging.stg_producto
(ID_producto,CodigoProducto,nombre,Categoria,dimensiones,proveedor,descripcion,cantidad_en_stock,precio_venta,precio_proveedor)
SELECT ID_producto,CodigoProducto,nombre,Categoria,dimensiones,proveedor,descripcion,cantidad_en_stock,precio_venta,precio_proveedor
FROM jardineria.producto;

INSERT INTO jardineria_staging.stg_detalle_pedido
(ID_detalle_pedido,ID_pedido,ID_producto,cantidad,precio_unidad,numero_linea)
SELECT ID_detalle_pedido,ID_pedido,ID_producto,cantidad,precio_unidad,numero_linea
FROM jardineria.detalle_pedido;

INSERT INTO jardineria_staging.stg_pago
(ID_pago,ID_cliente,forma_pago,id_transaccion,fecha_pago,total)
SELECT ID_pago,ID_cliente,forma_pago,id_transaccion,fecha_pago,total
FROM jardineria.pago;

-- VALIDACION: conteos de origen y staging deben coincidir.
SELECT 'oficina' AS tabla,
       (SELECT COUNT(*) FROM jardineria.oficina) AS origen,
       (SELECT COUNT(*) FROM jardineria_staging.stg_oficina) AS staging
UNION ALL SELECT 'empleado',
       (SELECT COUNT(*) FROM jardineria.empleado),
       (SELECT COUNT(*) FROM jardineria_staging.stg_empleado)
UNION ALL SELECT 'categoria_producto',
       (SELECT COUNT(*) FROM jardineria.categoria_producto),
       (SELECT COUNT(*) FROM jardineria_staging.stg_categoria_producto)
UNION ALL SELECT 'cliente',
       (SELECT COUNT(*) FROM jardineria.cliente),
       (SELECT COUNT(*) FROM jardineria_staging.stg_cliente)
UNION ALL SELECT 'pedido',
       (SELECT COUNT(*) FROM jardineria.pedido),
       (SELECT COUNT(*) FROM jardineria_staging.stg_pedido)
UNION ALL SELECT 'producto',
       (SELECT COUNT(*) FROM jardineria.producto),
       (SELECT COUNT(*) FROM jardineria_staging.stg_producto)
UNION ALL SELECT 'detalle_pedido',
       (SELECT COUNT(*) FROM jardineria.detalle_pedido),
       (SELECT COUNT(*) FROM jardineria_staging.stg_detalle_pedido)
UNION ALL SELECT 'pago',
       (SELECT COUNT(*) FROM jardineria.pago),
       (SELECT COUNT(*) FROM jardineria_staging.stg_pago);

-- Verificar que fecha_carga se haya diligenciado.
SELECT 'stg_oficina' AS tabla, COUNT(*) AS registros, MIN(fecha_carga) AS primera_carga, MAX(fecha_carga) AS ultima_carga FROM jardineria_staging.stg_oficina
UNION ALL SELECT 'stg_empleado', COUNT(*), MIN(fecha_carga), MAX(fecha_carga) FROM jardineria_staging.stg_empleado
UNION ALL SELECT 'stg_categoria_producto', COUNT(*), MIN(fecha_carga), MAX(fecha_carga) FROM jardineria_staging.stg_categoria_producto
UNION ALL SELECT 'stg_cliente', COUNT(*), MIN(fecha_carga), MAX(fecha_carga) FROM jardineria_staging.stg_cliente
UNION ALL SELECT 'stg_pedido', COUNT(*), MIN(fecha_carga), MAX(fecha_carga) FROM jardineria_staging.stg_pedido
UNION ALL SELECT 'stg_producto', COUNT(*), MIN(fecha_carga), MAX(fecha_carga) FROM jardineria_staging.stg_producto
UNION ALL SELECT 'stg_detalle_pedido', COUNT(*), MIN(fecha_carga), MAX(fecha_carga) FROM jardineria_staging.stg_detalle_pedido
UNION ALL SELECT 'stg_pago', COUNT(*), MIN(fecha_carga), MAX(fecha_carga) FROM jardineria_staging.stg_pago;
