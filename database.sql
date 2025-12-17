-- =========================
-- SISTEMA ACADÉMICO
-- PostgreSQL 15+
-- =========================

-- ---------- TABLA: carreras ----------
CREATE TABLE carreras (
    id_carrera SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    duracion_semestres INT NOT NULL CHECK (duracion_semestres > 0),
    activo BOOLEAN DEFAULT TRUE
);

-- ---------- TABLA: estudiantes ----------
CREATE TABLE estudiantes (
    id_estudiante SERIAL PRIMARY KEY,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    fecha_nacimiento DATE NOT NULL,
    id_carrera INT NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_estudiante_carrera
        FOREIGN KEY (id_carrera)
        REFERENCES carreras(id_carrera)
);

-- ---------- TABLA: profesores ----------
CREATE TABLE profesores (
    id_profesor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    especialidad VARCHAR(100) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

-- ---------- TABLA: cursos ----------
CREATE TABLE cursos (
    id_curso SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    creditos INT NOT NULL CHECK (creditos > 0),
    id_profesor INT NOT NULL,
    id_carrera INT NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_curso_profesor
        FOREIGN KEY (id_profesor)
        REFERENCES profesores(id_profesor),
    CONSTRAINT fk_curso_carrera
        FOREIGN KEY (id_carrera)
        REFERENCES carreras(id_carrera)
);

-- ---------- TABLA: periodos ----------
CREATE TABLE periodos (
    id_periodo SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    CHECK (fecha_fin > fecha_inicio)
);

-- ---------- TABLA: inscripciones ----------
CREATE TABLE inscripciones (
    id_inscripcion SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL,
    id_curso INT NOT NULL,
    id_periodo INT NOT NULL,
    fecha_inscripcion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estatus VARCHAR(20) NOT NULL CHECK (estatus IN ('inscrito', 'baja', 'finalizado')),
    CONSTRAINT fk_inscripcion_estudiante
        FOREIGN KEY (id_estudiante)
        REFERENCES estudiantes(id_estudiante),
    CONSTRAINT fk_inscripcion_curso
        FOREIGN KEY (id_curso)
        REFERENCES cursos(id_curso),
    CONSTRAINT fk_inscripcion_periodo
        FOREIGN KEY (id_periodo)
        REFERENCES periodos(id_periodo),
    CONSTRAINT uk_inscripcion UNIQUE (id_estudiante, id_curso, id_periodo)
);

-- ---------- TABLA: calificaciones ----------
CREATE TABLE calificaciones (
    id_calificacion SERIAL PRIMARY KEY,
    id_inscripcion INT NOT NULL UNIQUE,
    calificacion NUMERIC(5,2) CHECK (calificacion BETWEEN 0 AND 100),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_calificacion_inscripcion
        FOREIGN KEY (id_inscripcion)
        REFERENCES inscripciones(id_inscripcion)
);
