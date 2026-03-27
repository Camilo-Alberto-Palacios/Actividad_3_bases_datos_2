-- ==========================================================
-- SCRIPT 09: Validaciones de Calidad de Datos (DWH)
-- Proyecto: TalentCorp S.A. - Business Intelligence
-- Motor: MySQL (Compatible con DBeaver)
-- ==========================================================

USE talentcorp_dwh;

TRUNCATE TABLE Auditoria_Calidad;

-- Validaciones masivas
INSERT INTO Auditoria_Calidad (TablaOrigen, CampoOrigen, ValorErroneo, ReglaNegocioIncumpida, AccionTomada)
SELECT 'Dim_Empleado', 'SalarioActual', SalarioActual, 'Salario debe ser > 0', 'Revisar en OLTP' FROM Dim_Empleado WHERE SalarioActual <= 0
UNION ALL
SELECT 'Dim_Empleado', 'EmpleadoID', EmpleadoID, 'Solo un registro EsActual=TRUE por empleado', 'Corregir SCD' FROM Dim_Empleado WHERE EsActual = TRUE GROUP BY EmpleadoID HAVING COUNT(*) > 1
UNION ALL
SELECT 'Fact_Ausencias', 'EmpleadoKey', EmpleadoKey, 'EmpleadoKey huerfano', 'Revisar FK' FROM Fact_Ausencias WHERE EmpleadoKey NOT IN (SELECT EmpleadoKey FROM Dim_Empleado)
UNION ALL
SELECT 'Fact_Ausencias', 'TiempoKey', TiempoKey, 'TiempoKey huerfano', 'Cargar Dim_Tiempo' FROM Fact_Ausencias WHERE TiempoKey NOT IN (SELECT TiempoKey FROM Dim_Tiempo)
UNION ALL
SELECT 'Fact_Capacitaciones', 'CalificacionObtenida', CalificacionObtenida, 'Calificacion fuera de 0-100', 'Revisar Notas' FROM Fact_Capacitaciones WHERE CalificacionObtenida < 0 OR CalificacionObtenida > 100;

-- Reporte resumen en consola DBeaver
SELECT ReglaNegocioIncumpida as Validacion, COUNT(*) as TotalHallazgos FROM Auditoria_Calidad GROUP BY ReglaNegocioIncumpida;
