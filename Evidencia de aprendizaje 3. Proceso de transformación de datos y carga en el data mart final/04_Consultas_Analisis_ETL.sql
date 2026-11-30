-- CONSULTAS Y ANALISIS ETL 

-- Consulta 1, detalles de los pedidos entregados
-- Los pedidos entregados del origen 61
-- Los pedidos entregados en staging 61
-- Los detalles de venta cargados en el Data Mart 174
SELECT
    (SELECT COUNT(*)
     FROM jardineria.pedido
     WHERE estado = 'Entregado') AS pedidos_entregados,

    (SELECT COUNT(*)
     FROM jardineria_staging.stg_pedido
     WHERE estado = 'Entregado') AS pedidos_entregados_staging,

    (SELECT COUNT(*)
     FROM jardineria_datamart.Hecho_Ventas) AS registros_hechos;
     
     -- Consulta 2, validar la integridad del Data Mart
     -- Detalles de los pedidos entregados 
     SELECT
    COUNT(*) AS detalles_entregados,
    SUM(cantidad) AS unidades_vendidas,
    ROUND(SUM(cantidad * precio_unidad), 2) AS valor_total_ventas
FROM jardineria_staging.stg_detalle_pedido d
INNER JOIN jardineria_staging.stg_pedido p
    ON d.ID_pedido = p.ID_pedido
WHERE p.estado = 'Entregado';

-- Consulta 3, integrida del Data Mart
-- Comprobar que los 174 registros correspondan exactamente a los detalles de los pedidos entregados
SELECT
    COUNT(*) AS registros_hechos,
    SUM(cantidad_vendida) AS unidades_vendidas,
    ROUND(SUM(total_venta), 2) AS valor_total_ventas
FROM jardineria_datamart.Hecho_Ventas;

-- ANALISIS ETL/EMPRESARIALES
-- Producto más vendido en orden de mayor a menor
USE jardineria_datamart;

SELECT
    p.codigo_producto,
    p.nombre AS producto,
    p.nombre_categoria AS categoria,
    SUM(h.cantidad_vendida) AS unidades_vendidas,
    COUNT(DISTINCT h.id_pedido_origen) AS pedidos,
    ROUND(SUM(h.total_venta), 2) AS valor_total_ventas
FROM Hecho_Ventas h
INNER JOIN Dim_Producto p
    ON h.id_producto = p.id_producto
GROUP BY
    p.id_producto,
    p.codigo_producto,
    p.nombre,
    p.nombre_categoria
ORDER BY
    unidades_vendidas DESC,
    valor_total_ventas DESC;
    
    -- Producto más vendido
    SELECT
    p.nombre AS producto_mas_vendido,
    p.nombre_categoria AS categoria,
    SUM(h.cantidad_vendida) AS unidades_vendidas
FROM Hecho_Ventas h
INNER JOIN Dim_Producto p
    ON h.id_producto = p.id_producto
GROUP BY
    p.id_producto,
    p.nombre,
    p.nombre_categoria
ORDER BY unidades_vendidas DESC
LIMIT 1;

-- ANALISIS EMPRESARIALES
-- Categoria que más genera ventas
SELECT
    p.nombre_categoria AS categoria,
    SUM(h.cantidad_vendida) AS unidades_vendidas,
    COUNT(DISTINCT h.id_pedido_origen) AS pedidos,
    ROUND(SUM(h.total_venta), 2) AS ingresos
FROM Hecho_Ventas h
INNER JOIN Dim_Producto p
    ON h.id_producto = p.id_producto
GROUP BY p.nombre_categoria
ORDER BY ingresos DESC;

-- Paises que generan mayor ingresos
SELECT
    c.pais,
    COUNT(DISTINCT h.id_pedido_origen) AS pedidos,
    SUM(h.cantidad_vendida) AS unidades_vendidas,
    ROUND(SUM(h.total_venta), 2) AS ingresos
FROM Hecho_Ventas h
INNER JOIN Dim_Cliente c
    ON h.id_cliente = c.id_cliente
GROUP BY c.pais
ORDER BY ingresos DESC;

-- Año con mayor ingreso
USE jardineria_datamart;

SELECT
    t.anio,
    t.nombre_mes,
    SUM(h.cantidad_vendida) AS unidades_vendidas,
    COUNT(DISTINCT h.id_pedido_origen) AS pedidos,
    ROUND(SUM(h.total_venta), 2) AS ingresos
FROM Hecho_Ventas h
INNER JOIN Dim_Tiempo t
    ON h.id_tiempo = t.id_tiempo
GROUP BY
    t.anio,
    t.mes,
    t.nombre_mes
ORDER BY
    t.anio,
    t.mes;
    
    -- Validacion del Data Mart
    USE jardineria_datamart;

SELECT 'Dim_Tiempo' AS tabla, COUNT(*) AS registros
FROM Dim_Tiempo

UNION ALL
SELECT 'Dim_Producto', COUNT(*) FROM Dim_Producto

UNION ALL
SELECT 'Dim_Cliente', COUNT(*) FROM Dim_Cliente

UNION ALL
SELECT 'Dim_Empleado', COUNT(*) FROM Dim_Empleado

UNION ALL
SELECT 'Dim_Oficina', COUNT(*) FROM Dim_Oficina

UNION ALL
SELECT 'Hecho_Ventas', COUNT(*) FROM Hecho_Ventas;

-- Validar que no exista registros huerfanos
SELECT COUNT(*) AS hechos_sin_producto
FROM Hecho_Ventas h
LEFT JOIN Dim_Producto p
ON h.id_producto = p.id_producto
WHERE p.id_producto IS NULL;

-- Relaciones del modelo estrella
USE jardineria_datamart;

SELECT
    COUNT(*) AS total_hechos,
    COUNT(DISTINCT id_tiempo) AS tiempos,
    COUNT(DISTINCT id_producto) AS productos,
    COUNT(DISTINCT id_cliente) AS clientes,
    COUNT(DISTINCT id_empleado) AS empleados,
    COUNT(DISTINCT id_oficina) AS oficinas
FROM Hecho_Ventas;

-- Comprobar empleados y oficinas sin asignación
SELECT
    COUNT(*) AS total_hechos,
    SUM(id_empleado IS NULL) AS hechos_sin_empleado,
    SUM(id_oficina IS NULL) AS hechos_sin_oficina
FROM Hecho_Ventas;

-- Estructura real de todas las tablas de Staging y del Data Mart
SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    GROUP_CONCAT(
        COLUMN_NAME
        ORDER BY ORDINAL_POSITION
        SEPARATOR ', '
    ) AS columnas
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA IN (
    'jardineria_staging',
    'jardineria_datamart'
)
GROUP BY TABLE_SCHEMA, TABLE_NAME
ORDER BY TABLE_SCHEMA, TABLE_NAME;

-- Verificar duplicados
SELECT
    'dim_producto' AS tabla,
    COUNT(*) AS total,
    COUNT(DISTINCT id_producto_origen) AS registros_unicos
FROM dim_producto

UNION ALL

SELECT
    'dim_cliente',
    COUNT(*),
    COUNT(DISTINCT id_cliente_origen)
FROM dim_cliente

UNION ALL

SELECT
    'dim_empleado',
    COUNT(*),
    COUNT(DISTINCT id_empleado_origen)
FROM dim_empleado

UNION ALL

SELECT
    'dim_oficina',
    COUNT(*),
    COUNT(DISTINCT id_oficina_origen)
FROM dim_oficina;

-- Integridad referencial
USE jardineria_datamart;

SELECT
    COUNT(*) AS total_hechos,
    SUM(id_tiempo IS NULL) AS sin_tiempo,
    SUM(id_producto IS NULL) AS sin_producto,
    SUM(id_cliente IS NULL) AS sin_cliente,
    SUM(id_empleado IS NULL) AS sin_empleado,
    SUM(id_oficina IS NULL) AS sin_oficina
FROM hecho_ventas;