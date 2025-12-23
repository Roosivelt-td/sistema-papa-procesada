-- ================================
-- BASE DE DATOS
-- ================================
CREATE DATABASE IF NOT EXISTS papas_db;
USE papas_db;

-- ================================
-- TABLAS MAESTRAS
-- ================================

CREATE TABLE variedades_papa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE proveedores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20)
);

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    telefono VARCHAR(20)
);

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo ENUM('PRINCIPAL','SUBPRODUCTO') NOT NULL,
    variedad_id INT,
    FOREIGN KEY (variedad_id) REFERENCES variedades_papa(id)
);

-- ================================
-- COMPRAS DE PAPA CRUDA
-- ================================

CREATE TABLE compras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    proveedor_id INT,
    variedad_id INT NOT NULL,
    fecha DATE NOT NULL,
    cantidad_kg DECIMAL(10,2) NOT NULL,
    costo_total DECIMAL(10,2) NOT NULL,
    costo_transporte DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (proveedor_id) REFERENCES proveedores(id),
    FOREIGN KEY (variedad_id) REFERENCES variedades_papa(id)
);

-- ================================
-- INSUMOS
-- ================================

CREATE TABLE insumos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    stock DECIMAL(10,2) DEFAULT 0,
    unidad VARCHAR(20)
);

CREATE TABLE compra_insumos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    insumo_id INT NOT NULL,
    fecha DATE NOT NULL,
    cantidad DECIMAL(10,2),
    costo_total DECIMAL(10,2),
    FOREIGN KEY (insumo_id) REFERENCES insumos(id)
);

-- ================================
-- PRODUCCIÓN
-- ================================

CREATE TABLE producciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    variedad_id INT NOT NULL,
    cantidad_procesada_kg DECIMAL(10,2) NOT NULL,
    tipo_proceso ENUM('PELADO','PICADO','PELADO_PICADO') NOT NULL,
    costo_mano_obra DECIMAL(10,2) NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (variedad_id) REFERENCES variedades_papa(id)
);

CREATE TABLE rendimiento_produccion (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produccion_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad_kg DECIMAL(10,2) NOT NULL,
    tipo_resultado ENUM('PRODUCTO','SUBPRODUCTO','MERMA') NOT NULL,
    FOREIGN KEY (produccion_id) REFERENCES producciones(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- ================================
-- STOCK DE PRODUCTOS
-- ================================

CREATE TABLE stock_productos (
    producto_id INT PRIMARY KEY,
    cantidad_kg DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- ================================
-- VENTAS (CRÉDITO)
-- ================================

CREATE TABLE ventas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    estado ENUM('PENDIENTE','PAGADO') DEFAULT 'PENDIENTE',
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE detalle_venta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad_kg DECIMAL(10,2) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (venta_id) REFERENCES ventas(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- ================================
-- DELIVERY
-- ================================

CREATE TABLE delivery (
    id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT NOT NULL,
    fecha DATE NOT NULL,
    costo_transporte DECIMAL(10,2),
    estado_producto ENUM('BUENO','DANADO','PERDIDO') NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (venta_id) REFERENCES ventas(id)
);

-- ================================
-- COBRANZAS
-- ================================

CREATE TABLE cobranzas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    venta_id INT NOT NULL,
    fecha DATE NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    metodo_pago VARCHAR(50),
    FOREIGN KEY (venta_id) REFERENCES ventas(id)
);

-- ================================
-- GASTOS GENERALES
-- ================================

CREATE TABLE gastos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    descripcion VARCHAR(150),
    monto DECIMAL(10,2) NOT NULL
);

-- ================================
-- CAJA
-- ================================

CREATE TABLE caja_movimientos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    tipo ENUM('INGRESO','EGRESO') NOT NULL,
    concepto VARCHAR(150),
    monto DECIMAL(10,2) NOT NULL,
    referencia VARCHAR(100)
);
