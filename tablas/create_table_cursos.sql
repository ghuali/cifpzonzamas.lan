DROP TABLE IF EXISTS modulos;
DROP TABLE IF EXISTS aulas;
DROP TABLE IF EXISTS cursos;
DROP TABLE IF EXISTS personas;
DROP TABLE IF EXISTS horarios;

# 1. TABLA PERSONAS 
CREATE TABLE personas (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    apellidos   VARCHAR(100) NOT NULL,
    email       VARCHAR(150) UNIQUE,
    tipo        CHAR(01) NOT NULL,        # [P]rofesor, [A]lumno
    creado_en   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    # DATOS AUDITORÍA
    usuario_alta      VARCHAR(255),
    ip_alta           CHAR(15),
    fecha_sis_alta    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    usuario_modi      VARCHAR(255),
    ip_modi           CHAR(15),
    fecha_modi        TIMESTAMP
);

# 2. TABLA CURSOS
CREATE TABLE cursos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    nombre_grado    VARCHAR(50) NOT NULL,           # Ej: "DAW", "SMR"
    curso_numero    INT NOT NULL,                   # Ej: 1, 2
    letra           CHAR(1) NOT NULL,               # Ej: 'A'
    id_tutor        INT NULL,
    UNIQUE(nombre_grado, curso_numero, letra),

    # DATOS AUDITORÍA
    usuario_alta      VARCHAR(255),
    ip_alta           CHAR(15),
    fecha_sis_alta    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    usuario_modi      VARCHAR(255),
    ip_modi           CHAR(15),
    fecha_modi        TIMESTAMP
);

# 3. TABLA MÓDULOS 
CREATE TABLE modulos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    siglas          VARCHAR(10) NOT NULL,
    color           VARCHAR(7) NOT NULL UNIQUE,
    curso_asignado  INT NOT NULL,
    FOREIGN KEY (curso_asignado) REFERENCES cursos(id),

    # DATOS AUDITORÍA
    usuario_alta      VARCHAR(255),
    ip_alta           CHAR(15),
    fecha_sis_alta    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    usuario_modi      VARCHAR(255),
    ip_modi           CHAR(15),
    fecha_modi        TIMESTAMP
);

# 5. TABLA AULAS (Corregido PK)
CREATE TABLE aulas(
    id      INT AUTO_INCREMENT PRIMARY KEY,
    nombre  VARCHAR(100) NOT NULL,
    letra   CHAR(1) NOT NULL,
    numero  INT NOT NULL UNIQUE,
    planta  CHAR(1), # [P]rimera, [S]egunda, [T]ercera,
    fecha_alta    DATE DEFAULT (CURRENT_DATE),
    fecha_baja    DATE DEFAULT ("99991231"),

    # DATOS AUDITORÍA
    usuario_alta      VARCHAR(255),
    ip_alta           CHAR(15),
    fecha_sis_alta    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    usuario_modi      VARCHAR(255),
    ip_modi           CHAR(15),
    fecha_modi        TIMESTAMP
);

INSERT INTO aulas (id, nombre, letra, numero, planta, usuario_alta, ip_alta) VALUES
(1, 'Aula Informática 1', 'A', 101, 'P', 'ADMIN', '127.0.0.1'), # Para 1 DAW
(2, 'Aula Informática 2', 'B', 102, 'P', 'ADMIN', '127.0.0.1'), # Para 2 DAW
(3, 'Taller Hardware 1', 'C', 201, 'S', 'ADMIN', '127.0.0.1'),  # Para 1 SMR
(4, 'Taller Redes 1', 'D', 202, 'S', 'ADMIN', '127.0.0.1');     # Para 2 SMR

# #############################
# 2.2 CURSOS
# #############################
INSERT INTO cursos (id, nombre_grado, curso_numero, letra, usuario_alta, ip_alta) VALUES
(1, 'DAW', 1, 'A', 'ADMIN', '127.0.0.1'),
(2, 'DAW', 2, 'A', 'ADMIN', '127.0.0.1'),
(3, 'SMR', 1, 'A', 'ADMIN', '127.0.0.1'),
(4, 'SMR', 2, 'A', 'ADMIN', '127.0.0.1');

# #############################
# 2.3 PERSONAS (Profesores y algunos alumnos)
# #############################
INSERT INTO personas (id, nombre, apellidos, email, tipo, usuario_alta, ip_alta) VALUES
# PROFESORES (IDs 1-10)
(1, 'Alan', 'Turing', 'alan@instituto.com', 'P', 'ADMIN', '127.0.0.1'),      # Prog/Backend
(2, 'Ada', 'Lovelace', 'ada@instituto.com', 'P', 'ADMIN', '127.0.0.1'),      # BD/Sistemas
(3, 'Grace', 'Hopper', 'grace@instituto.com', 'P', 'ADMIN', '127.0.0.1'),    # Marcas/Frontend
(4, 'Linus', 'Torvalds', 'linus@instituto.com', 'P', 'ADMIN', '127.0.0.1'),  # Sistemas/Redes (SMR)
(5, 'Tim', 'Berners-Lee', 'tim@instituto.com', 'P', 'ADMIN', '127.0.0.1'),  # Servicios Red/Web
(6, 'Steve', 'Wozniak', 'steve@instituto.com', 'P', 'ADMIN', '127.0.0.1'),   # Hardware (SMR)
(7, 'Margaret', 'Hamilton', 'margaret@instituto.com', 'P', 'ADMIN', '127.0.0.1'), # FOL/EIE

# ALUMNOS (IDs 11+)
(11, 'Juan', 'Pérez', 'juan.p@alumno.com', 'A', 'ADMIN', '127.0.0.1'),
(12, 'Maria', 'García', 'maria.g@alumno.com', 'A', 'ADMIN', '127.0.0.1');

# #############################
# 2.4 MÓDULOS (Asignando IDs fijos para facilitar horarios)
# #############################
INSERT INTO modulos (id, nombre, siglas, color, curso_asignado, usuario_alta, ip_alta) VALUES
# 1 DAW (Curso ID 1)
(1, 'Programación', 'PROG', '#FF5733', 1, 'ADMIN', '127.0.0.1'),
(2, 'Bases de Datos', 'BD', '#33FF57', 1, 'ADMIN', '127.0.0.1'),
(3, 'Lenguajes de Marcas', 'LMSGI', '#3357FF', 1, 'ADMIN', '127.0.0.1'),
(4, 'Sistemas Informáticos', 'SI', '#F333FF', 1, 'ADMIN', '127.0.0.1'),
(5, 'Entornos de Desarrollo', 'ED', '#33FFF5', 1, 'ADMIN', '127.0.0.1'),
(6, 'Formación y Orientación Laboral', 'FOL', '#FF33A8', 1, 'ADMIN', '127.0.0.1'),

# 2 DAW (Curso ID 2)
(7, 'Desarrollo Web en Entorno Servidor', 'DWES', '#A833FF', 2, 'ADMIN', '127.0.0.1'),
(8, 'Desarrollo Web en Entorno Cliente', 'DWEC', '#FF8C33', 2, 'ADMIN', '127.0.0.1'),
(9, 'Diseño de Interfaces Web', 'DIW', '#33FF8C', 2, 'ADMIN', '127.0.0.1'),
(10, 'Despliegue de Aplicaciones Web', 'DAW', '#8C33FF', 2, 'ADMIN', '127.0.0.1'),
(11, 'Empresa e Iniciativa Emprendedora', 'EIE', '#FF3333', 2, 'ADMIN', '127.0.0.1'),

# 1 SMR (Curso ID 3)
(12, 'Montaje y Mantenimiento de Equipos', 'MME', '#338CFF', 3, 'ADMIN', '127.0.0.1'),
(13, 'Sistemas Operativos Monopuesto', 'SOM', '#FFC300', 3, 'ADMIN', '127.0.0.1'),
(14, 'Aplicaciones Ofimáticas', 'AO', '#DAF7A6', 3, 'ADMIN', '127.0.0.1'),
(15, 'Redes Locales', 'RL', '#581845', 3, 'ADMIN', '127.0.0.1'),
(16, 'Formación y Orientación Laboral', 'FOL-S', '#C70039', 3, 'ADMIN', '127.0.0.1'),

# 2 SMR (Curso ID 4)
(17, 'Sistemas Operativos en Red', 'SOR', '#900C3F', 4, 'ADMIN', '127.0.0.1'),
(18, 'Seguridad Informática', 'S-INF', '#2E86C1', 4, 'ADMIN', '127.0.0.1'),
(19, 'Servicios de Red', 'SER', '#138D75', 4, 'ADMIN', '127.0.0.1'),
(20, 'Aplicaciones Web', 'AW', '#D35400', 4, 'ADMIN', '127.0.0.1'),
(21, 'Empresa e Iniciativa Emprendedora', 'EIE-S', '#7D3C98', 4, 'ADMIN', '127.0.0.1');

