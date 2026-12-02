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