-- =====================================================
-- INSERTS DE PRUEBA - PETCONNECT
-- Estudiantes: Alejandro Puerto, Daniel Mejia, David Yaya
-- Ficha: 3186628
-- =====================================================

USE petconnect;

-- Clientes
INSERT INTO cliente (nombre, correo, contraseña) VALUES 
('Alejandro Puerto', 'alejandro@gmail.com', '123456'),
('David Yaya', 'david@gmail.com', '123456'),
('Daniel Mejia', 'daniel@gmail.com', '123456');

-- Establecimientos
INSERT INTO establecimiento (nombre, tipo, direccion, telefono) VALUES 
('Veterinaria San Juan', 'veterinaria', 'Calle 15 #23-45 Tunja', '3204567890'),
('Pet Shop Amigos', 'petshop', 'Carrera 10 #8-20 Tunja', '3109876543'),
('Groomer Happy Pets', 'mixto', 'Av. Oriental #45-67 Tunja', '3187654321');

-- Mascotas
INSERT INTO mascota (raza, nombre, id_cliente) VALUES 
('Labrador', 'Max', 1),
('Siamese', 'Luna', 2),
('Golden Retriever', 'Rocky', 1);

-- Servicios
INSERT INTO servicio (tipo, nombre) VALUES 
('Consulta', 'Vacunación'),
('Baño y corte', 'Grooming completo'),
('Cirugía', 'Esterilización');

-- Citas
INSERT INTO cita (fecha, hora, estado, id_mascota, id_establecimiento) VALUES 
('2026-04-20', '10:00:00', 'confirmada', 1, 1),
('2026-04-22', '14:30:00', 'pendiente', 2, 1),
('2026-04-25', '09:00:00', 'pendiente', 3, 2);

-- Productos
INSERT INTO producto (nombre, descripcion, precio, stock, id_establecimiento) VALUES 
('Croquetas Pedigree Adulto 10kg', 'Alimento premium', 45000.00, 30, 2),
('Shampoo para perros', 'Antipulgas', 18000.00, 50, 3),
('Juguete kong', 'Resistente', 25000.00, 15, 2);

-- Pedidos (ejemplo)
INSERT INTO pedido (fecha, total, estado, cantidad, id_cliente, id_establecimiento) VALUES 
('2026-03-15', 68000.00, 'completado', 2, 1, 2);