DROP TABLE IF EXISTS tutores;
CREATE TABLE tutores (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    antiguedad  CHAR(4) NOT NULL,

    # DATOS AUDITORÍA
    usuario_alta      VARCHAR(255),
    ip_alta           CHAR(15),
    fecha_sis_alta    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    usuario_modi      VARCHAR(255),
    ip_modi           CHAR(15),
    fecha_modi        TIMESTAMP
);



INSERT INTO tutores(nombre,email,antiguedad) VALUES
('Pedro','pedro@gmail.com',2018);