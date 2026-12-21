/*
===============================================================================
PROYECTO: Práctica Módulo 3 - Unidad 1 (Diseño DDL y Tipos de Datos)
AUTOR:    Esteban Colombo
MOTOR:    Microsoft SQL Server
===============================================================================
*/

-- Creación y selección de la base de datos
CREATE DATABASE Modulo3_U1;
GO

USE Modulo3_U1;
GO

-- Creación de la tabla de Clientes
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,       -- Entero y PK: identificador único del cliente
    nombre VARCHAR(100) NOT NULL,     -- Texto variable (hasta 100 caracteres), obligatorio
    perfil_bio VARCHAR(MAX),          -- Texto largo en SQL Server (reemplaza al obsoleto TEXT)
    fecha_registro DATE               -- Solo fecha (AAAA-MM-DD), clave para jerarquías en Power BI
);

-- Creación de la tabla de Productos
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,      -- Entero y PK: identificador único del producto
    descripcion VARCHAR(255) NOT NULL,-- Texto corto de hasta 255 caracteres para el nombre/detalle
    precio DECIMAL(10, 2) NOT NULL,   -- Decimal exacto para dinero (evita errores de redondeo de FLOAT)
    esta_activo BIT DEFAULT 1         -- BIT: 1 (activo) / 0 (inactivo). Ocupa mínimo espacio
);
