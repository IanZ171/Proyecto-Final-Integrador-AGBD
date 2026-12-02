CREATE OR REPLACE VIEW vista_ranking_global AS
SELECT
  p.id AS puntuacion_id,
  u.nombre_usuario,
  p.tiempo_sobrevivido,
  p.fecha_registro
FROM puntuaciones p
INNER JOIN usuarios u ON p.usuario_id = u.id
ORDER BY p.tiempo_sobrevivido DESC, p.fecha_registro ASC;