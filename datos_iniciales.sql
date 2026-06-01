SELECT
    i.id_inventario,
    p.nombre AS producto,
    s.nombre AS sucursal,
    i.cantidad,
    i.fecha_vencimiento
FROM Inventario i
INNER JOIN Productos p
    ON i.id_producto = p.id_producto
INNER JOIN Sucursales s
    ON i.id_sucursal = s.id_sucursal;