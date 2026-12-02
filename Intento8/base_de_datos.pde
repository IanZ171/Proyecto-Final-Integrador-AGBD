class PuntajeFila {
  int id;
  float x, y, w, h;
  PuntajeFila(int id, float x, float y, float w, float h) {
    this.id = id;
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }
  boolean clickEn(float mx, float my) {
    return mx >= x && mx <= x + w && my >= y && my <= y + h;
  }
}

void activarModoInvitado() {
  usuarioLogueado = "Invitado";
  rolLogueado = "invitado";
  modoInvitado = true;
  mensajeErrorLogin = "";
  monedas = 0;
  skin3Desbloqueada = false;
  skin4Desbloqueada = false;
  skin5Desbloqueada = false;
  estiloNieveDesbloqueado = false;
  skinSeleccionada = 0;
}

String sanitizarSQL(String texto) {
  if (texto == null) return "";
  return texto.replace("'", "").replace("\"", "").replace(";", "");
}

void verificarYCrearAdminPorDefecto() {
  if (!bdConectada || msql == null) return;
  try {
    msql.query("SELECT id FROM usuarios WHERE nombre_usuario = 'admin'");
    if (!msql.next()) {
      msql.execute("INSERT INTO usuarios (nombre_usuario, contrasena, rol, monedas, skin3_desbloqueada, skin4_desbloqueada, skin5_desbloqueada) VALUES ('admin', 'mine1767', 'admin', 9999, 1, 1, 1)");
    }
    try {
      msql.execute("ALTER TABLE usuarios ADD COLUMN estilo_nieve_desbloqueado TINYINT(1) NOT NULL DEFAULT 0");
    } catch (Exception eAlter) {
      // La columna ya existe
    }
    try {
      msql.execute("UPDATE usuarios SET estilo_nieve_desbloqueado = 1 WHERE nombre_usuario = 'admin'");
    } catch (Exception eAdm) {
      // Ignora si no aplica
    }
  } catch (Exception e) {
    println("Error al verificar admin: " + e.getMessage());
  }
}

void cargarProgresoUsuarioBD(String user) {
  if (!bdConectada || msql == null || modoInvitado || user.equals("")) return;
  String uLimpio = sanitizarSQL(user);

  try {
    msql.query("SELECT monedas, skin3_desbloqueada, skin4_desbloqueada, skin5_desbloqueada FROM usuarios WHERE nombre_usuario = '" + uLimpio + "'");
    if (msql.next()) {
      monedas = msql.getInt("monedas");
      skin3Desbloqueada = (msql.getInt("skin3_desbloqueada") == 1);
      skin4Desbloqueada = (msql.getInt("skin4_desbloqueada") == 1);
      skin5Desbloqueada = (msql.getInt("skin5_desbloqueada") == 1);
    }

    try {
      msql.query("SELECT estilo_nieve_desbloqueado FROM usuarios WHERE nombre_usuario = '" + uLimpio + "'");
      if (msql.next()) {
        estiloNieveDesbloqueado = (msql.getInt("estilo_nieve_desbloqueado") == 1);
      }
    } catch (Exception eCol) {
      // Si aun no existe la columna en la tabla, mantiene el estado actual
    }
  } catch (Exception e) {
    println("Error al cargar progreso del usuario: " + e.getMessage());
  }
}

void guardarProgresoUsuarioBD() {
  if (usuarioLogueado.equals("") || modoInvitado || rolLogueado.equals("invitado")) return;
  if (!bdConectada || msql == null) return;

  String uLimpio = sanitizarSQL(usuarioLogueado);
  int s3 = skin3Desbloqueada ? 1 : 0;
  int s4 = skin4Desbloqueada ? 1 : 0;
  int s5 = skin5Desbloqueada ? 1 : 0;
  int nieve = estiloNieveDesbloqueado ? 1 : 0;

  try {
    msql.execute("CALL sp_actualizar_progreso_usuario('" + uLimpio + "', " + monedas + ", " + s3 + ", " + s4 + ", " + s5 + ")");
    try {
      msql.execute("UPDATE usuarios SET estilo_nieve_desbloqueado = " + nieve + " WHERE nombre_usuario = '" + uLimpio + "'");
    } catch (Exception eUpd) {
      // Ignora si aun no se creo la columna en MySQL
    }
  } catch (Exception e) {
    println("Error al guardar progreso del usuario: " + e.getMessage());
  }
}

boolean iniciarSesionBD(String user, String pass) {
  if (!bdConectada || msql == null) return false;
  String uLimpio = sanitizarSQL(user);
  String pLimpio = sanitizarSQL(pass);
  
  try {
    msql.query("CALL sp_verificar_login('" + uLimpio + "', '" + pLimpio + "')");
    if (msql.next()) {
      usuarioLogueado = msql.getString("nombre_usuario");
      rolLogueado = msql.getString("rol");
      modoInvitado = false;
      cargarProgresoUsuarioBD(usuarioLogueado);
      return true;
    }
  } catch (Exception e) {
    println("Error en iniciarSesionBD: " + e.getMessage());
  }
  return false;
}

String registrarUsuarioBD(String user, String pass) {
  String uLimpio = sanitizarSQL(user);
  String pLimpio = sanitizarSQL(pass);
  
  if (uLimpio.length() < 3) return "El usuario debe tener al menos 3 caracteres";
  if (!bdConectada || msql == null) return "Error de conexion con la base de datos";
  
  try {
    msql.query("SELECT id FROM usuarios WHERE nombre_usuario = '" + uLimpio + "'");
    if (msql.next()) {
      return "El usuario ya existe";
    } else {
      msql.execute("INSERT INTO usuarios (nombre_usuario, contrasena, rol, monedas, skin3_desbloqueada, skin4_desbloqueada, skin5_desbloqueada) VALUES ('" + uLimpio + "', '" + pLimpio + "', 'usuario', 0, 0, 0, 0)");
      usuarioLogueado = uLimpio;
      rolLogueado = "usuario";
      modoInvitado = false;
      monedas = 0;
      skin3Desbloqueada = false;
      skin4Desbloqueada = false;
      skin5Desbloqueada = false;
      estiloNieveDesbloqueado = false;
      guardarProgresoUsuarioBD();
      return "OK";
    }
  } catch (Exception e) {
    println("Error en registrarUsuarioBD: " + e.getMessage());
    return "Error al registrar usuario";
  }
}

void guardarPuntajeGameOver() {
  if (usuarioLogueado.equals("") || modoInvitado || rolLogueado.equals("invitado")) {
    println("Modo invitado activo: puntaje no guardado en BD.");
    return;
  }
  if (!bdConectada || msql == null) return;

  int tiempoPartidaSegundos = max(0, (millis() - tiempoInicioPartida - tiempoPausaAcumulado) / 1000);
  String uLimpio = sanitizarSQL(usuarioLogueado);
  
  try {
    msql.execute("CALL sp_registrar_puntuacion('" + uLimpio + "', " + tiempoPartidaSegundos + ")");
    guardarProgresoUsuarioBD();
    println("Puntaje y progreso registrados para " + uLimpio + ": " + tiempoPartidaSegundos + "s, monedas: " + monedas);
  } catch (Exception e) {
    println("Error en guardarPuntajeGameOver: " + e.getMessage());
  }
}

void eliminarPuntajeBD(int idPuntaje) {
  if (!bdConectada || msql == null || modoInvitado) return;
  try {
    msql.execute("DELETE FROM puntuaciones WHERE id = " + idPuntaje);
    println("Puntuacion ID " + idPuntaje + " eliminada correctamente.");
  } catch (Exception e) {
    println("Error en eliminarPuntajeBD: " + e.getMessage());
  }
}
