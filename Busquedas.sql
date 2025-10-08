--CONSULTAS BASICAS
SELECT * FROM usuarios;

SELECT nombre, email
FROM usuarios
WHERE ciudad = 'Madrid';

SELECT nombre, precio
FROM productos
WHERE precio > 100000;

SELECT u.nombre, e.puesto, e.salario
FROM empleados e
INNER JOIN usuarios u ON e.usuario_id = u.usuario_id
WHERE e.salario > 2500000;

SELECT nombre
FROM productos
WHERE categoria LIKE '%Electrónica%'
ORDER BY nombre ASC;

SELECT pedido_id, cliente_id, fecha_pedido
FROM pedidos
WHERE estado = 'Pendiente';

SELECT nombre, precio
FROM productos
ORDER BY precio DESC
LIMIT 1;

SELECT cliente_id, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY cliente_id;

SELECT AVG(salario) AS promedio_salario
FROM empleados;

SELECT categoria, COUNT(*) AS total_productos
FROM productos
GROUP BY categoria;

SELECT nombre, precio, ROUND(precio / 4000, 2) AS precio_usd
FROM productos
WHERE precio > 75 * 4000;

SELECT * FROM proveedores;


--CONSULTAS MULTITABLA (JOINS)
SELECT u.nombre AS cliente, p.pedido_id, p.fecha_pedido, p.estado
FROM pedidos p
INNER JOIN usuarios u ON p.cliente_id = u.usuario_id;

SELECT pr.nombre AS producto, dp.precio_unitario
FROM detalles_pedidos dp
INNER JOIN productos pr ON dp.producto_id = pr.producto_id;

SELECT c.nombre AS cliente, e.nombre AS empleado, p.fecha_pedido
FROM pedidos p
INNER JOIN usuarios c ON p.cliente_id = c.usuario_id
INNER JOIN empleados em ON p.empleado_id = em.empleado_id
INNER JOIN usuarios e ON em.usuario_id = e.usuario_id;

SELECT p.pedido_id, pr.nombre AS producto, dp.cantidad
FROM pedidos p
LEFT JOIN detalles_pedidos dp ON p.pedido_id = dp.pedido_id
LEFT JOIN productos pr ON dp.producto_id = pr.producto_id;

SELECT pr.nombre AS producto, dp.detalle_id
FROM detalles_pedidos dp
RIGHT JOIN productos pr ON dp.producto_id = pr.producto_id
WHERE dp.detalle_id IS NULL;

SELECT u.nombre AS empleado, p.pedido_id, p.estado
FROM empleados e
INNER JOIN usuarios u ON e.usuario_id = u.usuario_id
LEFT JOIN pedidos p ON e.empleado_id = p.empleado_id;

SELECT u.nombre AS empleado
FROM empleados e
INNER JOIN usuarios u ON e.usuario_id = u.usuario_id
LEFT JOIN pedidos p ON e.empleado_id = p.empleado_id
WHERE p.pedido_id IS NULL;

SELECT p.pedido_id, SUM(dp.cantidad * dp.precio_unitario) AS total_gastado
FROM pedidos p
INNER JOIN detalles_pedidos dp ON p.pedido_id = dp.pedido_id
GROUP BY p.pedido_id;

SELECT u.nombre AS cliente, pr.nombre AS producto
FROM usuarios u
CROSS JOIN productos pr
WHERE u.tipo_id = 1;

SELECT c.nombre AS cliente, pr.nombre AS producto
FROM usuarios c
LEFT JOIN pedidos p ON c.usuario_id = p.cliente_id
LEFT JOIN detalles_pedidos dp ON p.pedido_id = dp.pedido_id
LEFT JOIN productos pr ON dp.producto_id = pr.producto_id
WHERE c.tipo_id = 1;

SELECT pr.nombre AS producto, prov.nombre AS proveedor
FROM proveedores_productos pp
INNER JOIN productos pr ON pp.producto_id = pr.producto_id
INNER JOIN proveedores prov ON pp.proveedor_id = prov.proveedor_id
ORDER BY pr.nombre;
