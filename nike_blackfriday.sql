CREATE database nike_blackfriday;
USE nike_blackfriday;

CREATE TABLE deporte (
    id_deporte INT AUTO_INCREMENT PRIMARY KEY,
    nombre_deporte VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE genero (
    id_genero INT AUTO_INCREMENT PRIMARY KEY,
    nombre_genero VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(50) UNIQUE NOT NULL
);


INSERT INTO deporte (nombre_deporte) VALUES
('Basket'), ('Football'), ('Gym'), ('Running'),
('Tennis'), ('Yoga'), ('Golf');

INSERT INTO genero (nombre_genero) VALUES
('Hombre'), ('Mujer'), ('Unisex'), ('Niño/a');

INSERT INTO categoria (nombre_categoria) VALUES
('Calzado'), ('Ropa'), ('Accesorios');

CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    producto VARCHAR(255),
    subtitulo VARCHAR(255),
    numero_colores INT CHECK (numero_colores >= 0),
    precio_actual FLOAT CHECK (precio_actual >= 0),
    precio_original FLOAT CHECK (precio_original >= 0),
    descuento DECIMAL(10,2),
    gama ENUM('Premium','Alta','Media','Economica'),

    id_deporte INT,
    id_genero INT,
    id_categoria INT,
    
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
    FOREIGN KEY (id_genero) REFERENCES genero(id_genero),
    FOREIGN KEY (id_deporte) REFERENCES deporte(id_deporte)
);


-- Productos con mayor precio actual
SELECT * FROM producto
ORDER BY precio_actual DESC
LIMIT 20;

-- Productos con menor precio actual
SELECT * FROM producto
ORDER BY precio_actual ASC
LIMIT 20;

-- Productos con mayor descuento
SELECT * FROM producto
ORDER BY descuento DESC
LIMIT 20;

-- Productos con menor descuento
SELECT * FROM producto
ORDER BY descuento ASC
LIMIT 20;

-- Productos de gama alta con mayor numero colores
SELECT * FROM producto
WHERE gama = 'alta'
ORDER BY numero_colores DESC
LIMIT 20;

-- Productos de gama economica con mayor numero colores
SELECT * FROM producto
WHERE gama = 'economica'
ORDER BY numero_colores DESC
LIMIT 20;

-- Promedio de precio_actual por categoría
SELECT c.nombre_categoria, 
AVG(p.precio_actual) AS avg_precio
FROM producto AS p
JOIN categoria AS c 
ON p.id_categoria = c.id_categoria
GROUP BY c.nombre_categoria;

-- Promedio de precio_actual por género
SELECT g.nombre_genero,
AVG(p.precio_actual) AS avg_precio
FROM producto AS p
JOIN genero AS g
ON p.id_genero = g.id_genero
GROUP BY g.nombre_genero;

-- Promedio de precio_actual por deporte
SELECT d.nombre_deporte, AVG(p.precio_actual) AS avg_precio
FROM producto AS p
JOIN deporte AS d
ON p.id_deporte = d.id_deporte
GROUP BY d.nombre_deporte;

-- Promedio de descuento por categoría
SELECT c.nombre_categoria,
AVG(p.descuento) AS avg_descuento
FROM producto AS p
JOIN categoria AS c
ON p.id_categoria = c.id_categoria
GROUP BY c.nombre_categoria;

-- Promedio de descuento por género
SELECT g.nombre_genero,
AVG(p.descuento) AS avg_descuento
FROM producto AS p
JOIN genero AS g
ON p.id_genero = g.id_genero
GROUP BY g.nombre_genero;

-- Promedio de descuento por deporte
SELECT d.nombre_deporte,
AVG(p.descuento) AS avg_descuento
FROM producto AS p
JOIN deporte AS d
ON p.id_deporte = d.id_deporte
GROUP BY d.nombre_deporte;

-- Número de productos por gama
SELECT gama,
COUNT(*) AS total_productos
FROM producto
GROUP BY gama;

-- Número de productos por gama y categoría
SELECT c.nombre_categoria, p.gama,
COUNT(*) AS total_productos
FROM producto AS p
JOIN categoria AS c
ON p.id_categoria = c.id_categoria
GROUP BY c.nombre_categoria, p.gama;

-- Número de productos por gama y género
SELECT g.nombre_genero, p.gama,
COUNT(*) AS total_productos
FROM producto AS p
JOIN genero AS g
ON p.id_genero = g.id_genero
GROUP BY g.nombre_genero, p.gama;

-- Número de productos por gama y deporte
SELECT d.nombre_deporte, p.gama,
COUNT(*) AS total_productos
FROM producto AS p
JOIN deporte AS d
ON p.id_deporte = d.id_deporte
GROUP BY d.nombre_deporte, p.gama;

-- Promedio de numero_colores por categoría
SELECT c.nombre_categoria,
AVG(p.numero_colores) AS avg_colores
FROM producto AS p
JOIN categoria AS c
ON p.id_categoria = c.id_categoria
GROUP BY c.nombre_categoria;

-- Promedio de numero_colores por género
SELECT g.nombre_genero,
AVG(p.numero_colores) AS avg_colores
FROM producto AS p
JOIN genero AS g
ON p.id_genero = g.id_genero
GROUP BY g.nombre_genero;

-- Promedio de numero_colores por deporte
SELECT d.nombre_deporte,
AVG(p.numero_colores) AS avg_colores
FROM producto AS p
JOIN deporte AS d
ON p.id_deporte = d.id_deporte
GROUP BY d.nombre_deporte;

-- Productos con más de 5 colores por categoría
SELECT c.nombre_categoria, p.producto, p.subtitulo, p.numero_colores
FROM producto AS p
JOIN categoria AS c
ON p.id_categoria = c.id_categoria
WHERE p.numero_colores > 5;

-- Productos con menos de 2 colores por categoría
SELECT c.nombre_categoria, p.producto, p.subtitulo, p.numero_colores
FROM producto AS p
JOIN categoria AS c
ON p.id_categoria = c.id_categoria
WHERE p.numero_colores < 2;

-- Productos con descuento del 50% y gama premium
SELECT * FROM producto
WHERE descuento = 50 AND gama = 'premium'
ORDER BY precio_actual DESC;

-- Categorías con más productos de gama alta y premium
SELECT c.nombre_categoria,
COUNT(*) AS total_gama_alta
FROM producto AS p
JOIN categoria AS c
ON p.id_categoria = c.id_categoria
WHERE p.gama IN ('alta', 'premium')
GROUP BY c.nombre_categoria
ORDER BY total_gama_alta DESC;

-- Categorías con más productos de gama economica y media
SELECT c.nombre_categoria,
COUNT(*) AS total_gama_baja
FROM producto AS p
JOIN categoria AS c
ON p.id_categoria = c.id_categoria
WHERE p.gama IN ('economica', 'baja')
GROUP BY c.nombre_categoria
ORDER BY total_gama_baja DESC;

-- Géneros con más productos en descuento
SELECT g.nombre_genero,
COUNT(*) AS total_descuento
FROM producto AS p
JOIN genero AS g
ON p.id_genero = g.id_genero
WHERE p.descuento > 0
GROUP BY g.nombre_genero
ORDER BY total_descuento DESC;

-- Deportes con mayor cantidad de productos disponibles
SELECT d.nombre_deporte,
COUNT(*) AS total_productos
FROM producto AS p
JOIN deporte AS d
ON p.id_deporte = d.id_deporte
GROUP BY d.nombre_deporte
ORDER BY total_productos DESC;


