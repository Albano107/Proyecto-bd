CREATE PROCEDURE sp_registrar_inventario
    @id_producto INT,
    @id_sucursal INT,
    @fecha_vencimiento DATE,
    @cantidad INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Inventario (
        id_producto,
        id_sucursal,
        fecha_vencimiento,
        cantidad
    )
    VALUES (
        @id_producto,
        @id_sucursal,
        @fecha_vencimiento,
        @cantidad
    );
END;
GO