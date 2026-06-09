USE ProyectoBD;
GO

-- =========================
-- ROLES
-- =========================
INSERT INTO Roles (nombre)
VALUES
('Administrador'),
('Operario');
GO

-- =========================
-- USUARIOS
-- =========================
INSERT INTO Usuarios
(nombre, email, password, pin, id_rol, activo, fecha_creacion)
VALUES
('Administrador', 'admin@gondolapro.com', '1234', '1111', 1, 1, GETDATE()),
('Juan Perez', 'juan@gondolapro.com', '1234', '2222', 2, 1, GETDATE()),
('Maria Gomez', 'maria@gondolapro.com', '1234', '3333', 2, 1, GETDATE()),
('Carlos Lopez', 'carlos@gondolapro.com', '1234', '4444', 2, 0, GETDATE()),
('Laura Martinez', 'laura@gondolapro.com', '1234', '5555', 2, 1, GETDATE()),
('Ana Rodriguez', 'ana@gondolapro.com', '1234', '6666', 2, 1, GETDATE());
GO

-- =========================
-- SUCURSALES
-- =========================
INSERT INTO Sucursales (nombre)
VALUES
('Sucursal Centro'),
('Sucursal Norte'),
('Sucursal Sur');
GO

-- =========================
-- PRODUCTOS
-- =========================
INSERT INTO Productos (codigo_barras, nombre, id_departamento)
VALUES
('779100000001','Leche Entera 1L',1),
('779100000002','Yogur Vainilla',1),
('779100000003','Carne Picada',2),
('779100000004','Bife de Chorizo',2),
('779100000005','Jamon Cocido',3),
('779100000006','Queso Cremoso',3),
('779100000007','Pan Frances',4),
('779100000008','Facturas',4),
('779100000009','Huevos Blancos x12',5),
('779100000010','Huevos Colorados x12',5),
('779100000011','Leche Larga Vida',6),
('779100000012','Leche Chocolatada Tetra',6),
('779100000013','Hamburguesas Congeladas',7),
('779100000014','Papas Fritas Congeladas',7),
('779100000015','Arroz Largo Fino',8),
('779100000016','Fideos Spaghetti',8),
('779100000017','Gaseosa Cola 2.25L',9),
('779100000018','Jugo Naranja 1L',9),
('779100000019','Papas Fritas Clasicas',10),
('779100000020','Palitos Salados',10),
('779100000021','Chocolate con Leche',11),
('779100000022','Caramelos Surtidos',11),
('779100000023','Tapas para Empanadas',12),
('779100000024','Salchichas Viena',12),
('779100000025','Torta Chocolate',13),
('779100000026','Bizcochuelo Vainilla',13);
GO

-- =========================
-- INVENTARIO
-- =========================
INSERT INTO Inventario
(id_producto, id_sucursal, fecha_vencimiento, cantidad, fecha_registro)
VALUES
(1,1,'2026-06-05',10,GETDATE()),
(2,1,'2026-06-10',8,GETDATE()),
(3,1,'2026-06-04',5,GETDATE()),
(4,1,'2026-06-15',12,GETDATE()),
(5,1,'2026-06-03',6,GETDATE()),
(6,1,'2026-06-20',7,GETDATE()),
(7,1,'2026-06-09',15,GETDATE()),
(8,1,'2026-06-08',20,GETDATE()),
(9,1,'2026-06-25',18,GETDATE()),
(10,1,'2026-06-24',16,GETDATE()),
(11,1,'2026-07-10',25,GETDATE()),
(12,1,'2026-07-05',12,GETDATE()),
(13,1,'2026-08-15',30,GETDATE()),
(14,1,'2026-08-20',22,GETDATE()),
(15,1,'2026-12-10',40,GETDATE()),
(16,1,'2026-11-20',35,GETDATE()),
(17,1,'2026-09-15',28,GETDATE()),
(18,1,'2026-09-10',24,GETDATE()),
(19,1,'2026-08-01',18,GETDATE()),
(20,1,'2026-08-05',15,GETDATE()),
(21,1,'2026-07-20',25,GETDATE()),
(22,1,'2026-07-25',30,GETDATE()),
(23,1,'2026-06-09',10,GETDATE()),
(24,1,'2026-06-07',14,GETDATE()),
(25,1,'2026-06-06',5,GETDATE()),
(26,1,'2026-06-11',8,GETDATE());
GO

-- =========================
-- RETIROS DE PRUEBA
-- =========================
INSERT INTO Retiros
(id_inventario, cantidad, motivo, fecha_retiro, id_usuario)
VALUES
(1, 2, 'Vencimiento', GETDATE(), 1),
(2, 1, 'Producto dañado', GETDATE(), 2),
(3, 3, 'Vencimiento', GETDATE(), 1);
GO