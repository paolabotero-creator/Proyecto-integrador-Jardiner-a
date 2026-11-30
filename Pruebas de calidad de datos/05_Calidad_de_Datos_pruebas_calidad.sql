-- PRUEBAS DE CALIDAD
-- PRUEBA 1. PEDIDOS DUPLICADOS
USE jardineria;

SELECT ID_pedido, COUNT(*) AS cantidad
FROM pedido
GROUP BY ID_pedido
HAVING COUNT(*) > 1;
-- Como ID_pedido es una clave primaria, normalmente no debería haber duplicados

-- PRUEBA 2. PAGOS ANTERIORES AL PEDIDO
SELECT
    p.ID_pedido,
    p.fecha_pedido,
    pa.fecha_pago,
    pa.ID_transaccion
FROM pedido p
INNER JOIN pago pa
    ON p.ID_cliente = pa.ID_cliente
WHERE pa.fecha_pago < p.fecha_pedido;

-- PRUEBA 3. PEDIDOS ENTREGADOS SIN FECHA DE ENTREGA
SELECT ID_pedido, fecha_pedido, fecha_entrega, estado
FROM pedido
WHERE estado = 'Entregado'
AND fecha_entrega IS NULL;

-- PRUEBA 4. PRODUCTOS CON PRECIO NEGATIVO
SELECT
    ID_producto,
    nombre,
    precio_venta
FROM producto
WHERE precio_venta < 0;

-- PRUEBA 5. CONSISTENCIA ENTRE PEDIDOS Y CLIENTES
SELECT p.ID_pedido, p.ID_cliente
FROM pedido p
LEFT JOIN cliente c
    ON p.ID_cliente = c.ID_cliente
WHERE c.ID_cliente IS NULL;
-- No hay pedidos asociados a clientes inexistentes

-- PRUEBA 6. CONSISTENCIA ENTRE DETALLES Y PRODUCTOS
SELECT d.ID_pedido, d.ID_producto
FROM detalle_pedido d
LEFT JOIN producto p
    ON d.ID_producto = p.ID_producto
WHERE p.ID_producto IS NULL;

-- PRUEBA 7. PAÍSES CON DIFERENTES ESCRITURAS
SELECT
    pais,
    COUNT(*) AS cantidad
FROM oficina
GROUP BY pais
ORDER BY pais;

-- PRUEBA 8. PEDIDOS RECHAZADOS
SELECT
    estado,
    COUNT(*) AS cantidad
FROM pedido
GROUP BY estado;
-- Permite conocer cuántos pedidos fueron rechazados y diferenciarlos de los entregados