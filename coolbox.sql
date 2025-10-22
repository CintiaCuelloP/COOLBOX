--  Crear base de datos
CREATE DATABASE Coolbox_Inventario;
USE Coolbox_Inventario;

-- TABLA 01: DISTRITO
CREATE TABLE Distrito (
    cod_distrito VARCHAR(4) PRIMARY KEY,
    nom_distrito VARCHAR(50) UNIQUE,
    provincia VARCHAR(50)
);

-- TABLA 02: PUNTO DE ALMACENAMIENTO / TIENDA
CREATE TABLE Punto_Almacenamiento (
    cod_punto VARCHAR(8) PRIMARY KEY,
    cod_distrito VARCHAR(4),
    nom_punto VARCHAR(100) UNIQUE,
    tip_punto VARCHAR(20), -- ('Almacén', 'Tienda Física')
    dir_punto VARCHAR(150),
    tel_punto VARCHAR(15)
);

-- TABLA 03: TIPO DE EMPLEADO / ROL
CREATE TABLE Tipo_Empleado (
    cod_tip_emp VARCHAR(8) PRIMARY KEY,
    nom_tip_emp VARCHAR(50) UNIQUE,
    des_rol VARCHAR(255)
);

-- TABLA 04: EMPLEADO
CREATE TABLE Empleado (
    cod_emp VARCHAR(8) PRIMARY KEY,
    cod_tip_emp VARCHAR(8),
    cod_distrito VARCHAR(4),
    nom_emp VARCHAR(50),
    ape_emp VARCHAR(50),
    dni_emp VARCHAR(8) UNIQUE,
    tel_emp VARCHAR(15),
    fec_contratacion DATE
);

-- TABLA 05: PROVEEDOR
CREATE TABLE Proveedor (
    cod_prov VARCHAR(8) PRIMARY KEY,
    cod_distrito VARCHAR(4),
    ruc_prov VARCHAR(11) UNIQUE,
    razon_social VARCHAR(100),
    tip_prov VARCHAR(50), -- ('Fabricante', 'Mayorista', 'Distribuidor')
    dir_prov VARCHAR(150),
    tel_prov VARCHAR(15),
    email_prov VARCHAR(100)
);

-- TABLA 06: CATEGORIA DE PRODUCTO
CREATE TABLE Categoria_Producto (
    cod_cat VARCHAR(8) PRIMARY KEY,
    nom_cat VARCHAR(50) UNIQUE,
    des_cat VARCHAR(255)
);

-- TABLA 07: MARCA
CREATE TABLE Marca (
    cod_mar VARCHAR(8) PRIMARY KEY,
    nom_mar VARCHAR(50) UNIQUE
);

-- TABLA 08: PRODUCTO (Maestría de Artículo)
CREATE TABLE Producto (
    cod_prod VARCHAR(8) PRIMARY KEY,
    cod_cat VARCHAR(8),
    cod_mar VARCHAR(8),
    cod_prov VARCHAR(8), -- Proveedor Habitual
    sku_prod VARCHAR(50) UNIQUE,
    nom_prod VARCHAR(100),
    modelo_prod VARCHAR(50),
    prc_venta DECIMAL(10, 2),
    prc_costo DECIMAL(10, 2),
    est_prod VARCHAR(20), -- ('Activo', 'Inactivo', 'Descontinuado')
    fec_reg DATE
);

-- TABLA 09: INVENTARIO (Control de Stock Actual)
CREATE TABLE Inventario (
    cod_inventario VARCHAR(8) PRIMARY KEY,
    cod_prod VARCHAR(8),
    cod_punto VARCHAR(8),
    can_stock INT,
    stock_min INT,
    stock_max INT,
    fec_ult_act DATETIME,
    UNIQUE KEY UQ_Inventario_Punto (cod_prod, cod_punto) 
);

-- TABLA 10: FACTURA DE COMPRA
CREATE TABLE Factura_Compra (
    cod_fact_compra VARCHAR(8) PRIMARY KEY,
    cod_prov VARCHAR(8),
    cod_emp VARCHAR(8),
    fec_emision DATE,
    monto_total_compra DECIMAL(10, 2),
    est_fact VARCHAR(20) -- ('Recibida', 'Pendiente', 'Cancelada')
);

-- TABLA 11: DETALLE FACTURA COMPRA
CREATE TABLE Detalle_Factura_Compra (
    cod_det_fact VARCHAR(8) PRIMARY KEY,
    cod_fact_compra VARCHAR(8),
    cod_prod VARCHAR(8),
    can_comprada INT,
    prc_costo_unidad DECIMAL(10, 2),
    subtotal DECIMAL(10, 2)
);

-- TABLA 12: MOVIMIENTO DE INVENTARIO
CREATE TABLE Movimiento_Inventario (
    cod_mov VARCHAR(8) PRIMARY KEY,
    cod_prod VARCHAR(8),
    cod_punto_origen VARCHAR(8),
    cod_punto_destino VARCHAR(8),
    cod_emp VARCHAR(8),
    tip_mov VARCHAR(50), -- ('Entrada por Compra', 'Traslado', 'Ajuste', 'Salida por Venta')
    can_movimiento INT,
    fec_mov DATETIME,
    ref_doc VARCHAR(50), 
    observaciones TEXT
);

-- 1. Relaciones de UBICACIÓN
ALTER TABLE Punto_Almacenamiento
ADD CONSTRAINT FK_PuntoAlmacenamiento_Distrito
FOREIGN KEY (cod_distrito) REFERENCES Distrito(cod_distrito);

-- 2. Relaciones de PERSONAS
ALTER TABLE Empleado
ADD CONSTRAINT FK_Empleado_Tipo
FOREIGN KEY (cod_tip_emp) REFERENCES Tipo_Empleado(cod_tip_emp);

ALTER TABLE Empleado
ADD CONSTRAINT FK_Empleado_Distrito
FOREIGN KEY (cod_distrito) REFERENCES Distrito(cod_distrito);

ALTER TABLE Proveedor
ADD CONSTRAINT FK_Proveedor_Distrito
FOREIGN KEY (cod_distrito) REFERENCES Distrito(cod_distrito);

-- 3. Relaciones de PRODUCTO
ALTER TABLE Producto
ADD CONSTRAINT FK_Producto_Categoria
FOREIGN KEY (cod_cat) REFERENCES Categoria_Producto(cod_cat);

ALTER TABLE Producto
ADD CONSTRAINT FK_Producto_Marca
FOREIGN KEY (cod_mar) REFERENCES Marca(cod_mar);

ALTER TABLE Producto
ADD CONSTRAINT FK_Producto_Proveedor
FOREIGN KEY (cod_prov) REFERENCES Proveedor(cod_prov);

-- 4. Relaciones de INVENTARIO
ALTER TABLE Inventario
ADD CONSTRAINT FK_Inventario_Producto
FOREIGN KEY (cod_prod) REFERENCES Producto(cod_prod);

ALTER TABLE Inventario
ADD CONSTRAINT FK_Inventario_Punto
FOREIGN KEY (cod_punto) REFERENCES Punto_Almacenamiento(cod_punto);

-- 5. Relaciones de PROCESO DE COMPRA (Facturación de Proveedores)
ALTER TABLE Factura_Compra
ADD CONSTRAINT FK_FactCompra_Proveedor
FOREIGN KEY (cod_prov) REFERENCES Proveedor(cod_prov);

ALTER TABLE Factura_Compra
ADD CONSTRAINT FK_FactCompra_Empleado
FOREIGN KEY (cod_emp) REFERENCES Empleado(cod_emp);

ALTER TABLE Detalle_Factura_Compra
ADD CONSTRAINT FK_DetalleFactCompra_Factura
FOREIGN KEY (cod_fact_compra) REFERENCES Factura_Compra(cod_fact_compra);

ALTER TABLE Detalle_Factura_Compra
ADD CONSTRAINT FK_DetalleFactCompra_Producto
FOREIGN KEY (cod_prod) REFERENCES Producto(cod_prod);

-- 6. Relaciones de MOVIMIENTOS
ALTER TABLE Movimiento_Inventario
ADD CONSTRAINT FK_MovInv_Producto
FOREIGN KEY (cod_prod) REFERENCES Producto(cod_prod);

ALTER TABLE Movimiento_Inventario
ADD CONSTRAINT FK_MovInv_Empleado
FOREIGN KEY (cod_emp) REFERENCES Empleado(cod_emp);

-- Origen y Destino deben ser Puntos de Almacenamiento
ALTER TABLE Movimiento_Inventario
ADD CONSTRAINT FK_MovInv_PuntoOrigen
FOREIGN KEY (cod_punto_origen) REFERENCES Punto_Almacenamiento(cod_punto);

ALTER TABLE Movimiento_Inventario
ADD CONSTRAINT FK_MovInv_PuntoDestino
FOREIGN KEY (cod_punto_destino) REFERENCES Punto_Almacenamiento(cod_punto);


-- insertar registros en tabla categoria_producto
INSERT INTO CATEGORIA_PRODUCTO (cod_cat, nom_cat, des_cat)
VALUES
('CELU', 'Celulares', 'Dispositivos de comunicación móvil.'),
('COMPU', 'Computadoras', 'Portátiles y de escritorio para uso personal o profesional.'),
('ACCES', 'Accesorios', 'Periféricos como mouses, teclados, fundas y cables.'),
('AUDIO', 'Audio', 'Auriculares, parlantes y equipos de sonido.'),
('VIDEO', 'Videojuegos', 'Consolas y accesorios para gaming.'),
('MONIT', 'Monitores', 'Pantallas para computadoras y estaciones de trabajo.'),
('ALMAC', 'Almacenamiento', 'Discos duros externos, SSD y memorias USB.'),
('IMPRE', 'Impresoras', 'Equipos para impresión y digitalización.'),
('REDES', 'Redes', 'Routers, módems y repetidores Wi-Fi.'),
('SMARTH', 'Smart Home', 'Dispositivos inteligentes para el hogar.');

--insertar registros en tabla marca
INSERT INTO MARCA (cod_mar, nom_mar) VALUES
('SAMS', 'Samsung'),
('APPL', 'Apple'),
('HP', 'HP'),
('DELL', 'Dell'),
('XIAO', 'Xiaomi'),
('SONY', 'Sony'),
('LOGI', 'Logitech'),
('RAZE', 'Razer'),
('ASUS', 'ASUS'),
('LG', 'LG');

-- insertar registros en tabla DISTRITO
INSERT INTO DISTRITO (cod_distrito, nom_distrito, provincia) VALUES
('LIMA', 'Lima', 'Lima'),
('SMI', 'San Miguel', 'Lima'),
('SURC', 'Santiago de Surco', 'Lima'),
('MIRA', 'Miraflores', 'Lima'),
('ATE', 'Ate', 'Lima'),
('CALL', 'Callao', 'Callao'),
('AQP', 'Arequipa', 'Arequipa'),
('TRUJ', 'Trujillo', 'La Libertad'),
('PIU', 'Piura', 'Piura'),
('CHIC', 'Chiclayo', 'Lambayeque');


-- insertar registros en tabla PROVEEDOR
INSERT INTO PROVEEDOR (cod_prov, cod_distrito, ruc_prov, razon_social_prov, tipo_prov, dir_prov, tel_prov, email_prov) VALUES
('PROV001', 'LIMA', '20100010001', 'Tech Global S.A.', 'NACIONAL', 'Av. Central 123', '987654321', 'contacto@techglobal.com'),
('PROV002', 'SMI', '20200020002', 'Digital World E.I.R.L.', 'NACIONAL', 'Calle Los Álamos 456', '912345678', 'ventas@digitalworld.pe'),
('PROV003', 'SURC', '20300030003', 'Importadora Asia Corp', 'INTERNAC', 'Jr. Unión 789', '998877665', 'import@asiacorp.com'),
('PROV004', 'MIRA', '20400040004', 'Componentes del Perú', 'NACIONAL', 'Av. Arequipa 101', '945612378', 'info@componentesperu.pe'),
('PROV005', 'ATE', '20500050005', 'Electro Abasto S.R.L.', 'NACIONAL', 'Calle Lima 202', '932165498', 'clientes@electroabasto.com'),
('PROV006', 'CALL', '20600060006', 'Global Supply SAC', 'INTERNAC', 'Av. Pardo 303', '965478123', 'supply@globalsac.com'),
('PROV007', 'AQP', '20700070007', 'Periféricos Express', 'NACIONAL', 'Jr. Cusco 404', '901234567', 'p.express@tech.com'),
('PROV008', 'TRUJ', '20800080008', 'Servicios de Tecnología RRR', 'NACIONAL', 'Calle El Sol 505', '954321098', 'tecnologia.rr@corp.com'),
('PROV009', 'PIU', '20900090009', 'Hardware Mayorista', 'NACIONAL', 'Av. Venezuela 606', '978901234', 'ventas@hardwaremayorista.pe'),
('PROV010', 'CHIC', '20100010010', 'Importadora K&G', 'INTERNAC', 'Jr. Huaraz 707', '923456789', 'contacto@kgyimport.com');

-- 
 
-- 

--

-- 