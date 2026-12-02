CREATE DATABASE IF NOT EXISTS audio_dash_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE audio_dash_db;

CREATE TABLE usuarios (
  id INT NOT NULL AUTO_INCREMENT,
  nombre_usuario VARCHAR(30) NOT NULL,
  contrasena VARCHAR(100) NOT NULL,
  rol VARCHAR(20) NOT NULL DEFAULT 'usuario',
  monedas INT NOT NULL DEFAULT 0,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT uq_nombre_usuario UNIQUE (nombre_usuario),
  CONSTRAINT chk_monedas_no_negativas CHECK (monedas >= 0)
);

CREATE TABLE desbloqueos (
  id INT NOT NULL AUTO_INCREMENT,
  usuario_id INT NOT NULL,
  item VARCHAR(30) NOT NULL,
  fecha_desbloqueo TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT fk_desbloqueos_usuario
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
    ON DELETE CASCADE,
  CONSTRAINT uq_usuario_item UNIQUE (usuario_id, item)
);

CREATE TABLE puntuaciones (
  id INT NOT NULL AUTO_INCREMENT,
  usuario_id INT NOT NULL,
  tiempo_sobrevivido INT NOT NULL DEFAULT 0,
  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT chk_tiempo_no_negativo CHECK (tiempo_sobrevivido >= 0),
  CONSTRAINT fk_puntuaciones_usuario
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
    ON DELETE CASCADE
);