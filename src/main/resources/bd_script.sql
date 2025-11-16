-- ===========================================
--   CREACIÓN DE TABLAS DEL SISTEMA
-- ===========================================

-- Tabla de Roles
CREATE TABLE roles (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

-- Tabla de Usuarios
CREATE TABLE usuarios (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    enabled BOOLEAN DEFAULT TRUE
);

-- Relación Usuario - Rol (Many-to-Many)
CREATE TABLE usuario_roles (
    usuario_id BIGINT NOT NULL,
    rol_id BIGINT NOT NULL,
    PRIMARY KEY (usuario_id, rol_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (rol_id) REFERENCES roles(id) ON DELETE CASCADE
);

-- Tabla Instructor
CREATE TABLE instructores (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- Tabla Empleado (vinculado a Usuario)
CREATE TABLE empleados (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    usuario_id BIGINT,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL
);

-- Tabla Curso
CREATE TABLE cursos (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT,
    cupos INT NOT NULL,
    instructor_id BIGINT,
    FOREIGN KEY (instructor_id) REFERENCES instructores(id) ON DELETE SET NULL
);

-- Tabla Inscripciones (Empleado → Curso)
CREATE TABLE inscripciones (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    empleado_id BIGINT NOT NULL,
    curso_id BIGINT NOT NULL,
    fecha_inscripcion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (empleado_id, curso_id),
    FOREIGN KEY (empleado_id) REFERENCES empleados(id) ON DELETE CASCADE,
    FOREIGN KEY (curso_id) REFERENCES cursos(id) ON DELETE CASCADE
);

-- ===========================================
--   DATOS INICIALES
-- ===========================================

-- Roles
INSERT INTO roles (nombre) VALUES ('ADMIN'), ('EMPLEADO');

-- Usuario Admin
INSERT INTO usuarios (username, password, enabled)
VALUES ('admin', '{bcrypt}$2a$10$xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx', TRUE);

INSERT INTO usuario_roles (usuario_id, rol_id)
VALUES (1, 1); -- admin → ADMIN

-- Instructor inicial
INSERT INTO instructores (nombre, email)
VALUES ('Juan Pérez', 'jperez@empresa.com');

-- Empleado inicial
INSERT INTO empleados (nombre, email)
VALUES ('Empleado Demo', 'empleado@empresa.com');
