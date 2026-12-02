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