-- =====================================================
-- CONSULTAS - PETCONNECT
-- Ficha: 3186628
-- =====================================================

USE petconnect;

-- 1. Todos los clientes
SELECT * FROM cliente;

-- 2. Mascotas con nombre del dueño
SELECT m.nombre AS Mascota, m.raza, c.nombre AS Dueño 
FROM mascota m 
JOIN cliente c ON m.id_cliente = c.id_cliente;

-- 3. Citas con detalles completos
SELECT 
    c.fecha, c.hora, c.estado,
    m.nombre AS Mascota,
    e.nombre AS Veterinaria
FROM cita c
JOIN mascota m ON c.id_mascota = m.id_mascota
JOIN establecimiento e ON c.id_establecimiento = e.id_establecimiento;

-- 4. Productos con stock bajo (menos de 20)
SELECT nombre, precio, stock FROM producto WHERE stock < 20;

-- 5. Total de citas por veterinaria
SELECT e.nombre, COUNT(c.id_cita) AS Total_Citas 
FROM establecimiento e
LEFT JOIN cita c ON e.id_establecimiento = c.id_establecimiento
GROUP BY e.nombre;

-- 6. Clientes que han hecho pedidos
SELECT DISTINCT c.nombre, p.total 
FROM cliente c
JOIN pedido p ON c.id_cliente = p.id_cliente;