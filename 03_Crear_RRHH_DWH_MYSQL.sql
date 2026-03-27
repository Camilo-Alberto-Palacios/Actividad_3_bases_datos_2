-- ==========================================================
-- SCRIPT 03: Creación del Data Warehouse (DWH)
-- Proyecto: TalentCorp S.A. - Business Intelligence
-- Motor: MySQL (Compatible con DBeaver)
-- ==========================================================

DROP DATABASE IF EXISTS talentcorp_dwh;
CREATE DATABASE talentcorp_dwh;
USE talentcorp_dwh;

-- Tabla de Control de Procesos ETL
CREATE TABLE Control_ETL (
    ETL_ID INT AUTO_INCREMENT PRIMARY KEY,
    NombreProceso VARCHAR(100) NOT NULL,
    FechaInicio DATETIME DEFAULT CURRENT_TIMESTAMP,
    FechaFin DATETIME,
    Estado ENUM('Exitoso', 'Fallido', 'En Proceso') DEFAULT 'En Proceso',
    RegistrosProcesados INT DEFAULT 0,
    MensajeError TEXT
);

-- Tabla de Auditoría de Calidad
CREATE TABLE Auditoria_Calidad (
    AuditoriaID INT AUTO_INCREMENT PRIMARY KEY,
    TablaOrigen VARCHAR(50),
    CampoOrigen VARCHAR(50),
    ValorErroneo TEXT,
    ReglaNegocioIncumpida VARCHAR(100),
    AccionTomada VARCHAR(100),
    FechaHallazgo TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
