CREATE PROCEDURE sp_mermas_por_sucursal
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        s.nombre AS sucursal,
        SUM(r.cantidad) AS total_merma
    FROM Retiros r
    INNER JOIN Inventario i ON r.id_inventario = i.id_inventario
    INNER JOIN Sucursales s ON i.id_sucursal = s.id_sucursal
    GROUP BY s.nombre;
END;
GO