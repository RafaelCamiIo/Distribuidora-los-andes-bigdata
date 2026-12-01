----------Consulta directa-------------
USE datamartdistribuidora
GO
DECLARE @Inicio DATETIME2
DECLARE @Fin DATETIME2
DECLARE @i INT = 1
SET @Inicio = SYSDATETIME()
WHILE @i <= 100
BEGIN
    SELECT
        T.anio,
        P.categoria,
        COUNT(DISTINCT F.idPedido) AS total_pedidos,
        SUM(F.cantidad) AS unidades_vendidas,
        SUM(F.importeTotal) AS ventas_totales,
        AVG(F.importeTotal) AS ticket_promedio
    FROM fac_ventas F
    INNER JOIN dim_producto P
        ON F.id_producto = P.id_producto
    INNER JOIN dim_tiempo T
        ON F.fecha = T.fecha
    WHERE T.anio = 2025
      AND P.categoria = 'Hogar'
    GROUP BY T.anio, P.categoria

    SET @i = @i + 1
END
SET @Fin = SYSDATETIME()
SELECT
    DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin) AS tiempo_total_us,
    DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin) / 100.0 AS promedio_us

-----------Procesamiento almacenado-----------------
use datamartdistribuidora
go
CREATE OR ALTER PROCEDURE sp_ResumenComercial
    @Anio INT,
    @Categoria VARCHAR(100)
AS
BEGIN
    SELECT
        T.anio,
        P.categoria,
        COUNT(DISTINCT F.idPedido) AS total_pedidos,
        SUM(F.cantidad) AS unidades_vendidas,
        SUM(F.importeTotal) AS ventas_totales,
        AVG(F.importeTotal) AS ticket_promedio
    FROM fac_ventas F
    INNER JOIN dim_producto P
        ON F.id_producto = P.id_producto
    INNER JOIN dim_tiempo T
        ON F.fecha = T.fecha
    WHERE T.anio = @Anio
      AND P.categoria = @Categoria
    GROUP BY
        T.anio,
        P.categoria
END
GO
DECLARE @Inicio DATETIME2
DECLARE @Fin DATETIME2
DECLARE @i INT = 1
SET @Inicio = SYSDATETIME()
WHILE @i <= 100
BEGIN
    EXEC sp_ResumenComercial
        @Anio = 2025,
        @Categoria = 'Hogar'

    SET @i = @i + 1;
END
SET @Fin = SYSDATETIME()
SELECT
    DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin)
        AS tiempo_total_us,
    DATEDIFF_BIG(MICROSECOND, @Inicio, @Fin) / 100.0
        AS promedio_us




