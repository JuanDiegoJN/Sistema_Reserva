
CREATE DATABASE IF NOT EXISTS sistema_reservas;
USE sistema_reservas;


DROP TABLE IF EXISTS reservas, eventos, usuarios;


CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    contraseña VARCHAR(255) NOT NULL,
    es_admin BOOLEAN DEFAULT FALSE, -- Campo para identificar administradores
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO usuarios (nombre, email, contraseña, es_admin) 
VALUES 
    ('Juan Jimenez', 'juanN@gmail.com', '1234', FALSE),  -- Usuario normal
    ('Maria Lopez', 'maria2@gmail.com', 'password123', FALSE),  -- Usuario normal
    ('Carlos Perez', 'carlos@gmail.com', 'carlos2024', FALSE),  -- Usuario normal
    ('Admin User', 'admin@gmail.com', 'admin123', TRUE);  -- Usuario administrador


CREATE TABLE IF NOT EXISTS eventos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT NOT NULL,
    fecha DATETIME NOT NULL,
    foto VARCHAR(1000),
    ubicacion VARCHAR(255) NOT NULL,
    entradas_disponibles INT NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO eventos (nombre, descripcion, fecha, foto, ubicacion, entradas_disponibles, fecha_creacion) 
VALUES 
    ('Concierto de Rock', 'Un concierto de rock en vivo.', '2024-12-15 20:00:00', 'https://c.wallhere.com/photos/ec/29/2048x1365_px_Concerts-539292.jpg!d', 'Auditorio Nacional', 500, CURRENT_TIMESTAMP),
    ('Obra de Teatro', 'Una obra de teatro clásica.', '2024-12-20 18:00:00', 'https://media.timeout.com/images/105263151/image.jpg', 'Teatro Nacional', 200, CURRENT_TIMESTAMP),
    ('Festival de Música Electrónica', 'Un festival de música electrónica al aire libre.', '2024-12-25 22:00:00', 'https://midnightdancemusic.com/wp-content/uploads/2023/07/gathering-stage-tomorrowland-2023-esencial-info.webp', 'Parque Central', 1000, CURRENT_TIMESTAMP);


CREATE TABLE IF NOT EXISTS reservas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    evento_id INT,
    num_entradas INT NOT NULL,
    fecha_reserva TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (evento_id) REFERENCES eventos(id) ON DELETE CASCADE
);


INSERT INTO reservas (usuario_id, evento_id, num_entradas) 
VALUES 
    (1, 1, 2),  -- Juan Jimenez, Concierto de Rock
    (2, 2, 4),  -- Maria Lopez, Obra de Teatro
    (3, 3, 1);  -- Carlos Perez, Festival de Música Electrónica




