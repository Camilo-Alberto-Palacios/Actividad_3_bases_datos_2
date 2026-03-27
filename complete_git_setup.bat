@echo off
echo === INICIANDO CONFIGURACION DE GIT PARA EL PROYECTO BI ===
echo.

:: 1. Inicializar repositorio
echo [1/5] Inicializando repositorio local...
git init

:: 2. Configurar .gitignore y primer commit
echo [2/5] Configurando archivos base...
git add .gitignore
git commit -m "Configuracion inicial: Ignorar archivos no esenciales"

:: 3. Commits por Roles
echo [3/5] Registrando avance por Roles (Estudiantes)...
git add 01_Crear_RRHH_OLTP_MYSQL.sql 02_Poblar_RRHH_OLTP_MYSQL.sql
git commit -m "Rol 1: Creacion y poblamiento del modelo transaccional (OLTP) de TalentCorp"

git add 03_Crear_RRHH_DWH_MYSQL.sql 04_Crear_Dimensiones_MYSQL.sql 05_Crear_Hechos_MYSQL.sql 06_ETL_Poblar_DimTiempo_MYSQL.sql 07_ETL_Cargar_Dimensiones_MYSQL.sql 08_ETL_Cargar_Hechos_MYSQL.sql 09_Validaciones_DWH_MYSQL.sql
git commit -m "Rol 2: Diseno del DWH (Modelo Estrella), procesos ETL y validacion de calidad de datos"

git add 10_Consultas_Analiticas_MYSQL.sql
git commit -m "Rol 3: Implementacion de consultas analiticas y KPIs estrategicos para la toma de decisiones"

:: 4. Configurar Remoto
echo [4/5] Conectando con el repositorio de GitHub...
git remote add origin "https://github.com/Camilo-Alberto-Palacios/Actividad_3_BI_TalentCorp.git"
git branch -M main

:: 5. Push final
echo.
echo [5/5] Subiendo proyecto a la nube...
echo (Es posible que se abra una ventana para que inicies sesion en GitHub)
git push -u origin main

echo.
echo === PROCESO COMPLETADO EXITOSAMENTE ===
pause
