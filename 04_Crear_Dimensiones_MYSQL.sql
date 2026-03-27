-- ==========================================================
-- SCRIPT 04: Dimensiones (Modelo Estrella)
-- Proyecto: TalentCorp S.A. - Business Intelligence
-- Motor: MySQL (Compatible con DBeaver)
-- ==========================================================

USE talentcorp_dwh;

-- 1. Dimensión Tiempo
CREATE TABLE Dim_Tiempo (
    TiempoKey INT PRIMARY KEY,
    Fecha DATE NOT NULL,
    Anio INT NOT NULL,
    Trimestre INT NOT NULL,
    Mes INT NOT NULL,
    NombreMes VARCHAR(20) NOT NULL,
    SemanaAnio INT NOT NULL,
    Dia INT NOT NULL,
    NombreDia VARCHAR(20) NOT NULL,
    EsFinDeSemana BOOLEAN NOT NULL
);

-- 2. Dimensión Oficina
CREATE TABLE Dim_Oficina (
    OficinaKey INT AUTO_INCREMENT PRIMARY KEY,
    CodigoOficina VARCHAR(20) UNIQUE NOT NULL,
    Ciudad VARCHAR(100),
    Pais VARCHAR(100),
    Region VARCHAR(100)
);

-- 3. Dimensión Departamento
CREATE TABLE Dim_Departamento (
    DepartamentoKey INT AUTO_INCREMENT PRIMARY KEY,
    DepartamentoID INT UNIQUE NOT NULL,
    NombreDepartamento VARCHAR(100),
    Descripcion TEXT
);

-- 4. Dimensión Puesto
CREATE TABLE Dim_Puesto (
    PuestoKey INT AUTO_INCREMENT PRIMARY KEY,
    PuestoID INT UNIQUE NOT NULL,
    NombrePuesto VARCHAR(100),
    NivelSalarial VARCHAR(20)
);

-- 5. Dimensión Empleado (SCD Tipo 2)
CREATE TABLE Dim_Empleado (
    EmpleadoKey INT AUTO_INCREMENT PRIMARY KEY,
    EmpleadoID INT NOT NULL,
    Identificacion VARCHAR(20) NOT NULL,
    NombreCompleto VARCHAR(255) NOT NULL,
    Email VARCHAR(150),
    Genero VARCHAR(20),
    FechaContratacion DATE,
    NombrePuesto VARCHAR(100),
    NombreDepartamento VARCHAR(100),
    SalarioActual DECIMAL(12, 2),
    CiudadOficina VARCHAR(100),
    FechaInicioValidez DATETIME NOT NULL,
    FechaFinValidez DATETIME DEFAULT '9999-12-31',
    EsActual BOOLEAN DEFAULT TRUE,
    UltimaActualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_scd_empleado (EmpleadoID, EsActual)
);

-- Dimensiones Adicionales
CREATE TABLE Dim_TipoAusencia (
    TipoAusenciaKey INT AUTO_INCREMENT PRIMARY KEY,
    NombreTipoAusencia VARCHAR(50) UNIQUE NOT NULL
);

INSERT IGNORE INTO Dim_TipoAusencia (NombreTipoAusencia) VALUES 
('Vacaciones'), ('Enfermedad'), ('Permiso Personal'), ('Licencia Médica');
