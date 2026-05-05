CREATE PROCEDURE sp_inventario_por_sucursal
    @id_sucursal INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        i.id_inventario,
        p.nombre AS producto,
        d.nombre AS departamento,
        i.fecha_vencimiento,
        i.cantidad,
        i.fecha_registro
    FROM Inventario i
    INNER JOIN Productos p ON i.id_producto = p.id_producto
    INNER JOIN Departamentos d ON p.id_departamento = d.id_departamento
    WHERE i.id_sucursal = @id_sucursal;
END;
GO