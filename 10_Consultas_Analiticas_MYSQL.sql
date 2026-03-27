-- ==========================================================
-- SCRIPT 10: Consultas Analíticas y KPIs Estratégicos
-- Proyecto: TalentCorp S.A. - Business Intelligence
-- Motor: MySQL (Compatible con DBeaver)
-- ==========================================================

USE talentcorp_dwh;

-- 1. Headcount por Departamento
SELECT NombreDepartamento, CiudadOficina, COUNT(EmpleadoKey) as NumeroEmpleados FROM Dim_Empleado WHERE EsActual = TRUE GROUP BY NombreDepartamento, CiudadOficina;

-- 2. Salario Promedio por Puesto
SELECT NombrePuesto, AVG(SalarioActual) as SalarioPromedio FROM Dim_Empleado WHERE EsActual = TRUE GROUP BY NombrePuesto;

-- 3. Top 5 Ausentismo
SELECT de.NombreCompleto, SUM(fa.DiasAusentes) as TotalDias FROM Fact_Ausencias fa JOIN Dim_Empleado de ON fa.EmpleadoKey = de.EmpleadoKey GROUP BY de.EmpleadoID, de.NombreCompleto ORDER BY TotalDias DESC LIMIT 5;

-- 4. Tasa por Tipo de Ausencia
SELECT dta.NombreTipoAusencia, SUM(fa.DiasAusentes) as DiasTotales FROM Fact_Ausencias fa JOIN Dim_TipoAusencia dta ON fa.TipoAusenciaKey = dta.TipoAusenciaKey GROUP BY dta.NombreTipoAusencia;

-- 5. Inversion por Depto
SELECT dd.NombreDepartamento, SUM(fc.CostoCapacitacion) as InversionTotal FROM Fact_Capacitaciones fc JOIN Dim_Departamento dd ON fc.DepartamentoKey = dd.DepartamentoKey GROUP BY dd.NombreDepartamento ORDER BY InversionTotal DESC;

-- 6. Desempeño por Ciudad
SELECT do.Ciudad, AVG(fe.Calificacion) as DesempenoPromedio FROM Fact_Evaluaciones fe JOIN Dim_Oficina do ON fe.OficinaKey = do.OficinaKey GROUP BY do.Ciudad;

-- 7. Correlacion Notas
SELECT de.NombreCompleto, AVG(fc.CalificacionObtenida) as NotaCapacitacion, AVG(fe.Calificacion) as NotaDesempeno FROM Dim_Empleado de LEFT JOIN Fact_Capacitaciones fc ON de.EmpleadoKey = fc.EmpleadoKey LEFT JOIN Fact_Evaluaciones fe ON de.EmpleadoKey = fe.EmpleadoKey WHERE de.EsActual = TRUE GROUP BY de.NombreCompleto HAVING NotaCapacitacion IS NOT NULL;

-- 8. Estacionalidad
SELECT dt.NombreMes, SUM(fa.DiasAusentes) as TotalDias FROM Fact_Ausencias fa JOIN Dim_Tiempo dt ON fa.TiempoKey = dt.TiempoKey GROUP BY dt.Mes, dt.NombreMes ORDER BY dt.Mes;

-- 9. Evolucion Headcount
SELECT dt.Anio, dt.NombreMes, SUM(frm.Headcount) as TotalFuerza FROM Fact_Resumen_Mensual frm JOIN Dim_Tiempo dt ON frm.TiempoKey = dt.TiempoKey GROUP BY dt.Anio, dt.Mes, dt.NombreMes ORDER BY dt.Anio, dt.Mes;

-- 11. Genero por Puesto
SELECT de.NombrePuesto, de.Genero, COUNT(*) as Cantidad FROM Dim_Empleado de WHERE EsActual = TRUE GROUP BY de.NombrePuesto, de.Genero;

-- 12. Costo Impacto Ausencias
SELECT de.NombreCompleto, SUM((de.SalarioActual / 30) * fa.DiasAusentes) as CostoImpacto FROM Fact_Ausencias fa JOIN Dim_Empleado de ON fa.EmpleadoKey = de.EmpleadoKey GROUP BY de.NombreCompleto ORDER BY CostoImpacto DESC LIMIT 10;

-- 13. Indice Eficiencia
SELECT de.NombreDepartamento, AVG(fe.Calificacion) / NULLIF((SUM(fa.DiasAusentes) / COUNT(DISTINCT de.EmpleadoID)), 0) as IndiceEficiencia FROM Dim_Empleado de JOIN Fact_Evaluaciones fe ON de.EmpleadoKey = fe.EmpleadoKey JOIN Fact_Ausencias fa ON de.EmpleadoKey = fa.EmpleadoKey WHERE de.EsActual = TRUE GROUP BY de.NombreDepartamento ORDER BY IndiceEficiencia DESC;
