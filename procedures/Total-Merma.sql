CREATE PROCEDURE sp_total_mermas
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        SUM(cantidad) AS total_merma
    FROM Retiros;
END;
GO