CREATE PROCEDURE sp_registrar_retiro
    @id_inventario INT,
    @cantidad INT,
    @id_usuario INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Registrar retiro
    INSERT INTO Retiros (
        id_inventario,
        cantidad,
        id_usuario
    )
    VALUES (
        @id_inventario,
        @cantidad,
        @id_usuario
    );

    -- Descontar del inventario (opcional pero recomendable)
    UPDATE Inventario
    SET cantidad = ISNULL(cantidad,0) - @cantidad
    WHERE id_inventario = @id_inventario;
END;
GO