-- =====================================================
-- BASE DE DATOS COMPLETA - PETCONNECT
-- Ficha: 3186628
-- Estudiantes: Alejandro Puerto, Juan Alejo, Daniel Mejia, David Yaya
-- Nota: Juan Alejo NO participó en esta evidencia
-- =====================================================
-- Orden recomendado:
-- 1. Ejecutar todo el archivo de una vez
-- 2. Al final verás los resultados de las consultas
-- =====================================================

CREATE DATABASE IF NOT EXISTS petconnect 
    DEFAULT CHARACTER SET utf8mb4 
    DEFAULT COLLATE utf8mb4_general_ci;

USE petconnect;

-- =====================================================
-- 1. MODELO FÍSICO (Estructura de tablas)
-- =====================================================

CREATE TABLE IF NOT EXISTS cliente (
    id_cliente          INT AUTO_INCREMENT PRIMARY KEY,
    nombre              VARCHAR(50)  NOT NULL,
    correo              VARCHAR(50)  NOT NULL UNIQUE,
    contraseña          VARCHAR(255) NOT NULL,
    fecha_registro      DATETIME     DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS establecimiento (
    id_establecimiento  INT AUTO_INCREMENT PRIMARY KEY,
    nombre              VARCHAR(50)  NOT NULL,
    tipo                VARCHAR(20)  NOT NULL CHECK (tipo IN ('petshop', 'veterinaria', 'mixto')),
    direccion           VARCHAR(100) NOT NULL,
    telefono            VARCHAR(15)  NOT NULL,
    fecha_registro      DATETIME     DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS servicio (
    id_servicio         INT AUTO_INCREMENT PRIMARY KEY,
    tipo                VARCHAR(30) NOT NULL,
    nombre              VARCHAR(30) NOT NULL,
    id_mascota          INT NULL
);

CREATE TABLE IF NOT EXISTS mascota (
    id_mascota          INT AUTO_INCREMENT PRIMARY KEY,
    raza                VARCHAR(30) NOT NULL,
    nombre              VARCHAR(30) NOT NULL,
    id_cliente          INT NOT NULL,
    id_servicio         INT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_servicio) REFERENCES servicio(id_servicio) ON DELETE SET NULL
);

ALTER TABLE servicio 
    ADD FOREIGN KEY (id_mascota) REFERENCES mascota(id_mascota) 
    ON DELETE SET NULL ON UPDATE CASCADE;

CREATE TABLE IF NOT EXISTS cita (
    id_cita             INT AUTO_INCREMENT PRIMARY KEY,
    fecha               DATE        NOT NULL,
    hora                TIME        NOT NULL,
    estado              VARCHAR(20) DEFAULT 'pendiente' 
                        CHECK (estado IN ('pendiente', 'confirmada', 'cancelada', 'completada')),
    id_mascota          INT NOT NULL,
    id_establecimiento  INT NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES mascota(id_mascota) ON DELETE CASCADE,
    FOREIGN KEY (id_establecimiento) REFERENCES establecimiento(id_establecimiento) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS pedido (
    id_pedido           INT AUTO_INCREMENT PRIMARY KEY,
    fecha               DATE            NOT NULL,
    total               DECIMAL(10,2)   NOT NULL,
    estado              VARCHAR(20)     DEFAULT 'pendiente',
    cantidad            INT             DEFAULT 1,
    id_cliente          INT NOT NULL,
    id_establecimiento  INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_establecimiento) REFERENCES establecimiento(id_establecimiento) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS producto (
    id_producto         INT AUTO_INCREMENT PRIMARY KEY,
    nombre              VARCHAR(50)   NOT NULL,
    descripcion         TEXT,
    precio              DECIMAL(10,2) NOT NULL,
    estado              VARCHAR(20)   DEFAULT 'disponible',
    stock               INT           DEFAULT 0,
    id_establecimiento  INT NOT NULL,
    id_cliente          INT NULL,
    FOREIGN KEY (id_establecimiento) REFERENCES establecimiento(id_establecimiento) ON DELETE CASCADE,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS pago (
    id_pago             INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente          INT NOT NULL,
    monto               DECIMAL(10,2) NOT NULL,
    fecha               DATETIME      DEFAULT CURRENT_TIMESTAMP,
    metodo_pago         VARCHAR(20),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS inventario_movimiento (
    id_movimiento       INT AUTO_INCREMENT PRIMARY KEY,
    id_producto         INT NOT NULL,
    tipo_movimiento     ENUM('entrada', 'salida') NOT NULL,
    cantidad            INT NOT NULL,
    fecha               DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto) ON DELETE CASCADE
);

-- =====================================================
-- 2. INSERTS DE PRUEBA (Datos reales)
-- =====================================================

-- Clientes
INSERT INTO cliente (nombre, correo, contraseña) VALUES 
('Alejandro Puerto', 'alejandro@gmail.com', '123456'),
('Daniel Mejia', 'daniel@gmail.com', '123456'),
('David Yaya', 'david@gmail.com', '123456');

-- Establecimientos
INSERT INTO establecimiento (nombre, tipo, direccion, telefono) VALUES 
('Veterinaria San Juan', 'veterinaria', 'Calle 15 #23-45 Tunja', '3204567890'),
('Pet Shop Amigos', 'petshop', 'Carrera 10 #8-20 Tunja', '3109876543'),
('Groomer Happy Pets', 'mixto', 'Av. Oriental #45-67 Tunja', '3187654321');

-- Mascotas
INSERT INTO mascota (raza, nombre, id_cliente) VALUES 
('Labrador', 'Max', 1),
('Siamés', 'Luna', 2),
('Golden Retriever', 'Rocky', 1),
('Pastor Alemán', 'Thor', 3);

-- Servicios
INSERT INTO servicio (tipo, nombre) VALUES 
('Consulta', 'Vacunación antirrábica'),
('Baño y corte', 'Grooming completo'),
('Cirugía', 'Esterilización');

-- Citas
INSERT INTO cita (fecha, hora, estado, id_mascota, id_establecimiento) VALUES 
('2026-04-20', '10:00:00', 'confirmada', 1, 1),
('2026-04-22', '14:30:00', 'pendiente', 2, 1),
('2026-04-25', '09:00:00', 'pendiente', 3, 2),
('2026-04-28', '11:00:00', 'confirmada', 4, 3);

-- Productos
INSERT INTO producto (nombre, descripcion, precio, stock, id_establecimiento) VALUES 
('Croquetas Pedigree Adulto 10kg', 'Alimento premium', 45000.00, 30, 2),
('Shampoo para perros', 'Antipulgas', 18000.00, 50, 3),
('Juguete Kong', 'Resistente', 25000.00, 15, 2),
('Arena para gatos', '10kg', 22000.00, 40, 2);

-- Pedidos
INSERT INTO pedido (fecha, total, estado, cantidad, id_cliente, id_establecimiento) VALUES 
('2026-03-15', 68000.00, 'completado', 2, 1, 2);

-- =====================================================
-- 3. CONSULTAS (Resultados que verá el instructor)
-- =====================================================

-- 1. Todos los clientes registrados
SELECT * FROM cliente;

-- 2. Mascotas con nombre del dueño
SELECT m.nombre AS Mascota, m.raza, c.nombre AS Dueño 
FROM mascota m 
JOIN cliente c ON m.id_cliente = c.id_cliente;

-- 3. Citas completas con mascota y veterinaria
SELECT 
    c.fecha, c.hora, c.estado,
    m.nombre AS Mascota,
    e.nombre AS Veterinaria
FROM cita c
JOIN mascota m ON c.id_mascota = m.id_mascota
JOIN establecimiento e ON c.id_establecimiento = e.id_establecimiento;

-- 4. Productos con stock bajo
SELECT nombre, precio, stock 
FROM producto 
WHERE stock < 20;

-- 5. Total de citas por establecimiento
SELECT e.nombre AS Veterinaria, COUNT(c.id_cita) AS Total_Citas 
FROM establecimiento e
LEFT JOIN cita c ON e.id_establecimiento = c.id_establecimiento
GROUP BY e.nombre;

-- 6. Clientes que han hecho pedidos
SELECT DISTINCT c.nombre, p.total 
FROM cliente c
JOIN pedido p ON c.id_cliente = p.id_cliente;

-- =====================================================
-- FIN DEL ARCHIVO
-- =====================================================