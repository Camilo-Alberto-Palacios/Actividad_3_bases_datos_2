# GUÍA FINAL: PROYECTO BI TALENTCORP S.A.
**Asignatura: Bases de Datos 2**
**Entorno: MySQL + DBeaver**

---

## 1. ARQUITECTURA DEL SISTEMA
El siguiente diagrama describe el flujo de datos desde el origen (OLTP) hasta el destino analítico (DWH).

![Arquitectura BI](https://mermaid.ink/img/pako:eNqVUl1PgzAU_StNfW_GgBl8MRIDRjdNfNInA67YFqYd6MhKjP_udA9WBy_mXdvT0zn33GPrhLSaI8mX1_V_I0kll7MvK_7IJJY_zFIsH8wRIsFv0eKzC_uN4v7JLF_S1JvUnqH-TByf3PQF6t-E6fPd6Afo_8RMn67GD9D_iYk_HocfoP8TE388Gj9A_ydm_nS0BPrn_S63VAnE5yS5q0_a-Xg0P6W_z4-ZonmD8LzEit80mUnpW36LJJ9T3z6ZpVPqx0_G3R_oRk-q_wLzI1nshVjIeeE-7W2S_JHe_Lh-hA)

---

## 2. INSTRUCCIONES DE EJECUCIÓN (ORDEN ESTRICTO)

### FASE 1: BASE DE DATOS OPERACIONAL (OLTP)
1. **01_Crear_RRHH_OLTP_MYSQL.sql**: Define las 8 tablas en `talentcorp_oltp` usando motor InnoDB.
2. **02_Poblar_RRHH_OLTP_MYSQL.sql**: Inserta datos realistas (50+ empleados, 100+ ausencias). *Incluye limpieza automática para re-ejecuciones.*

### FASE 2: DATA WAREHOUSE (DWH)
3. **03_Crear_RRHH_DWH_MYSQL.sql**: Crea la base de datos `talentcorp_dwh` y tablas de auditoría.
4. **04_Crear_Dimensiones_MYSQL.sql**: Define el modelo estrella y lógica SCD Tipo 2.
5. **05_Crear_Hechos_MYSQL.sql**: Define las tablas de métricas (Ausencias, Evaluaciones, etc.).

### FASE 3: PROCESOS ETL (CARGA)
*Nota: En DBeaver usar Alt+X para ejecutar estos archivos con delimitadores procedimentales.*
6. **06_ETL_Poblar_DimTiempo_MYSQL.sql**: Genera el calendario 2022-2030 (Soporta fecha actual 2026).
7. **07_ETL_Cargar_Dimensiones_MYSQL.sql**: Carga dimensiones con historial de cambios.
8. **08_ETL_Cargar_Hechos_MYSQL.sql**: Carga todas las transacciones en las tablas de hechos.

### FASE 4: CALIDAD Y ANALÍTICA
9. **09_Validaciones_DWH_MYSQL.sql**: 10+ pruebas de integridad de datos.
10. **10_Consultas_Analiticas_MYSQL.sql**: 15 KPIs estratégicos para la gerencia.

---

## 3. ESQUEMA DEL INFORME (NORMAS APA)
1. **Introducción**: Contexto de TalentCorp S.A.
2. **Propuesta Técnica**: Explicación del modelo Estrella y SCD Tipo 2.
3. **Resultados**: Capturas de pantalla de las Consultas Analíticas (Script 10).
4. **Conclusiones**: Mejora en la toma de decisiones basada en datos.

---
**Generado por Antigravity para Camilo Palacios.**
