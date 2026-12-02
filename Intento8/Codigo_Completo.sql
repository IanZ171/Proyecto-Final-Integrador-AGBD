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

CREATE OR REPLACE VIEW vista_ranking_global AS
SELECT
  p.id AS puntuacion_id,
  u.nombre_usuario,
  p.tiempo_sobrevivido,
  p.fecha_registro
FROM puntuaciones p
INNER JOIN usuarios u ON p.usuario_id = u.id
ORDER BY p.tiempo_sobrevivido DESC, p.fecha_registro ASC;

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_verificar_login $$
CREATE PROCEDURE sp_verificar_login(
  IN p_usuario VARCHAR(30),
  IN p_contrasena VARCHAR(100)
)
BEGIN
  SELECT
    u.id,
    u.nombre_usuario,
    u.rol,
    u.monedas,
    EXISTS(SELECT 1 FROM desbloqueos d WHERE d.usuario_id = u.id AND d.item = 'skin3') AS skin3_desbloqueada,
    EXISTS(SELECT 1 FROM desbloqueos d WHERE d.usuario_id = u.id AND d.item = 'skin4') AS skin4_desbloqueada,
    EXISTS(SELECT 1 FROM desbloqueos d WHERE d.usuario_id = u.id AND d.item = 'skin5') AS skin5_desbloqueada,
    EXISTS(SELECT 1 FROM desbloqueos d WHERE d.usuario_id = u.id AND d.item = 'estilo_nieve') AS estilo_nieve_desbloqueado
  FROM usuarios u
  WHERE u.nombre_usuario = p_usuario
    AND u.contrasena = p_contrasena
  LIMIT 1;
END $$

DROP PROCEDURE IF EXISTS sp_actualizar_progreso_usuario $$
CREATE PROCEDURE sp_actualizar_progreso_usuario(
  IN p_usuario VARCHAR(30),
  IN p_monedas INT,
  IN p_skin3 TINYINT(1),
  IN p_skin4 TINYINT(1),
  IN p_skin5 TINYINT(1)
)
BEGIN
  DECLARE v_uid INT;

  SELECT id INTO v_uid
  FROM usuarios
  WHERE nombre_usuario = p_usuario
  LIMIT 1;

  IF v_uid IS NOT NULL THEN
    UPDATE usuarios
    SET monedas = p_monedas
    WHERE id = v_uid;

    IF p_skin3 = 1 THEN
      INSERT IGNORE INTO desbloqueos (usuario_id, item) VALUES (v_uid, 'skin3');
    END IF;

    IF p_skin4 = 1 THEN
      INSERT IGNORE INTO desbloqueos (usuario_id, item) VALUES (v_uid, 'skin4');
    END IF;

    IF p_skin5 = 1 THEN
      INSERT IGNORE INTO desbloqueos (usuario_id, item) VALUES (v_uid, 'skin5');
    END IF;
  END IF;
END $$

DROP PROCEDURE IF EXISTS sp_registrar_puntuacion $$
CREATE PROCEDURE sp_registrar_puntuacion(
  IN p_usuario VARCHAR(30),
  IN p_tiempo INT
)
BEGIN
  DECLARE v_uid INT;

  SELECT id INTO v_uid
  FROM usuarios
  WHERE nombre_usuario = p_usuario
  LIMIT 1;

  IF v_uid IS NOT NULL THEN
    INSERT INTO puntuaciones (usuario_id, tiempo_sobrevivido)
    VALUES (v_uid, p_tiempo);
  END IF;
END $$

DELIMITER ;

INSERT INTO usuarios (nombre_usuario, contrasena, rol, monedas)
VALUES
  ('admin', 'mine1767', 'admin', 9999),
  ('ian_dash', 'clave1234', 'usuario', 450),
  ('lucas_pro', 'pass9876', 'usuario', 120),
  ('sofia_rt', 'sofia2026', 'usuario', 820),
  ('mateo_test', 'mateo123', 'usuario', 0)
ON DUPLICATE KEY UPDATE
  monedas = VALUES(monedas);

INSERT IGNORE INTO desbloqueos (usuario_id, item)
SELECT id, 'skin3' FROM usuarios WHERE nombre_usuario IN ('admin', 'ian_dash', 'lucas_pro', 'sofia_rt')
UNION ALL
SELECT id, 'skin4' FROM usuarios WHERE nombre_usuario IN ('admin', 'ian_dash', 'sofia_rt')
UNION ALL
SELECT id, 'skin5' FROM usuarios WHERE nombre_usuario IN ('admin', 'sofia_rt')
UNION ALL
SELECT id, 'estilo_nieve' FROM usuarios WHERE nombre_usuario IN ('admin', 'ian_dash');

INSERT INTO puntuaciones (usuario_id, tiempo_sobrevivido)
SELECT id, 145 FROM usuarios WHERE nombre_usuario = 'ian_dash'
UNION ALL
SELECT id, 210 FROM usuarios WHERE nombre_usuario = 'ian_dash'
UNION ALL
SELECT id, 98 FROM usuarios WHERE nombre_usuario = 'lucas_pro'
UNION ALL
SELECT id, 320 FROM usuarios WHERE nombre_usuario = 'sofia_rt'
UNION ALL
SELECT id, 54 FROM usuarios WHERE nombre_usuario = 'mateo_test';