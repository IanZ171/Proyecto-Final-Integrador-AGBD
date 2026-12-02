class FondoAnimado {
  float desplazamientoFondo = 0;
  float desplazamientoSuelo = 0;

  void actualizarYMostrar(int tiempoMs, boolean mover) {
    int segundos = tiempoMs / 1000;

    if (estiloActual == 1) {
      dibujarFondoNivelMinecraft(mover, segundos);
    } else if (esEstiloNieve()) {
      dibujarFondoNivelNieve(mover, segundos);
    } else {
      if (mover) {
        desplazamientoFondo += 1.2;
        desplazamientoSuelo += 3.5;
      }

      color cFondo = color(0, 100, 200);
      color cBloque = color(0, 130, 230);
      color cSueloBase = color(0, 80, 200);

      if (segundos >= 270) {
        cFondo = color(15, 15, 20);
        cBloque = color(30, 30, 35);
        cSueloBase = color(10, 10, 15);
      } else if (segundos >= 180) {
        cFondo = color(180, 20, 20);
        cBloque = color(220, 40, 40);
        cSueloBase = color(140, 10, 10);
      } else if (segundos >= 90) {
        cFondo = color(200, 180, 0);
        cBloque = color(240, 210, 0);
        cSueloBase = color(160, 140, 0);
      }

      background(cFondo);

      pushMatrix();
      translate(-desplazamientoFondo % 150, 0);
      for (int x = -150; x < width + 300; x += 150) {
        stroke(max(0, red(cBloque) - 30), max(0, green(cBloque) - 30), max(0, blue(cBloque) - 30));
        strokeWeight(2);
        fill(cBloque);
        rect(x + 20, 70, 60, 180, 4);
        rect(x + 90, 70, 35, 75, 4);
        rect(x + 90, 155, 35, 75, 4);
        rect(x + 20, 260, 105, 220, 4);
      }
      popMatrix();

      noStroke();
      fill(cSueloBase);
      rect(0, 500, width, 100);
      rect(0, 50, width, 50);

      pushMatrix();
      translate(-desplazamientoSuelo % 120, 0);
      for (int x = -120; x < width + 240; x += 120) {
        stroke(min(255, red(cSueloBase) + 40), min(255, green(cSueloBase) + 40), min(255, blue(cSueloBase) + 40));
        strokeWeight(2);
        fill(cSueloBase);
        rect(x, 505, 115, 40, 6);
        rect(x, 50, 115, 45, 6);
      }
      popMatrix();
    }
  }

  void mostrarFondoMenu() {
    desplazamientoFondo += 0.8;
    desplazamientoSuelo += 2.0;

    color cFondo = color(0, 100, 200);
    color cBloque = color(0, 130, 230);
    color cSueloBase = color(0, 80, 200);

    background(cFondo);

    pushMatrix();
    translate(-desplazamientoFondo % 150, 0);
    for (int x = -150; x < width + 300; x += 150) {
      stroke(max(0, red(cBloque) - 30), max(0, green(cBloque) - 30), max(0, blue(cBloque) - 30));
      strokeWeight(2);
      fill(cBloque);
      rect(x + 20, 70, 60, 180, 4);
      rect(x + 90, 70, 35, 75, 4);
      rect(x + 90, 155, 35, 75, 4);
      rect(x + 20, 260, 105, 220, 4);
    }
    popMatrix();

    noStroke();
    fill(cSueloBase);
    rect(0, 500, width, 100);
    rect(0, 50, width, 50);

    pushMatrix();
    translate(-desplazamientoSuelo % 120, 0);
    for (int x = -120; x < width + 240; x += 120) {
      stroke(min(255, red(cSueloBase) + 40), min(255, green(cSueloBase) + 40), min(255, blue(cSueloBase) + 40));
      strokeWeight(2);
      fill(cSueloBase);
      rect(x, 505, 115, 40, 6);
      rect(x, 50, 115, 45, 6);
    }
    popMatrix();
  }

  void mostrarFondoEstiloMenu() {
    if (estiloActual == 1) {
      dibujarFondoMenuMinecraft();
      fill(0, 0, 0, 45);
      noStroke();
      rect(0, 0, width, height);
    } else if (esEstiloNieve()) {
      dibujarFondoMenuNieve();
      fill(20, 45, 75, 35);
      noStroke();
      rect(0, 0, width, height);
    } else {
      mostrarFondoMenu();
    }
  }
}

void dibujarMenuPrincipal() {
  fondoJuego.mostrarFondoEstiloMenu();

  stroke(esEstiloNieve() ? color(220, 245, 255) : color(255));
  line(0, 500, width, 500);

  jugadorMenu.actualizar();
  jugadorMenu.mostrar();

  textAlign(CENTER, CENTER);
  textSize(54);
  fill(esEstiloNieve() ? color(120, 225, 255) : color(0, 255, 200));
  text("DASH AUDIO", width / 2 + 3, 82);
  fill(255);
  text("DASH AUDIO", width / 2, 79);

  fill(255);
  textSize(14);
  textAlign(LEFT, TOP);
  if (!usuarioLogueado.equals("")) {
    text("Sesion: " + usuarioLogueado + " (" + rolLogueado + ")", 20, 20);
  } else {
    text("No has iniciado sesion", 20, 20);
  }
  
  dibujarBoton(width / 2 - 120, 126, 240, 32, "COMENZAR", color(0, 200, 100));
  dibujarBoton(width / 2 - 120, 164, 240, 32, "CONFIGURACION", color(200, 150, 0));
  dibujarBoton(width / 2 - 120, 202, 240, 32, "SKINS", color(0, 150, 220));
  dibujarBoton(width / 2 - 120, 240, 240, 32, "ESTILOS", color(90, 170, 70));
  dibujarBoton(width / 2 - 120, 278, 240, 32, "RANKING", color(150, 0, 220));
  dibujarBoton(width / 2 - 120, 316, 240, 32, usuarioLogueado.equals("") ? "INICIAR SESION" : "CAMBIAR CUENTA", color(100, 100, 100));
  dibujarBoton(width / 2 - 120, 354, 240, 32, "INVITADO", color(0, 170, 180));
  dibujarBoton(width / 2 - 120, 392, 240, 32, "SALIR DEL JUEGO", color(200, 50, 50));

  dibujarCuadradoSecretoInicio();
}

void dibujarPantallaEstilos() {
  fondoJuego.mostrarFondoEstiloMenu();

  textAlign(CENTER, CENTER);
  textSize(40);
  fill(255);
  text("ESTILOS", width / 2, 80);

  // Tarjeta 1: DEFAULT
  stroke(estiloActual == 0 ? color(0, 255, 200) : color(120));
  strokeWeight(estiloActual == 0 ? 4 : 2);
  fill(25, 30, 50, 220);
  rect(width / 2 - 335, 180, 205, 210, 12);
  fill(255);
  textSize(22);
  text("DEFAULT", width / 2 - 232, 250);
  textSize(14);
  fill(200);
  text("Fondo clasico del juego", width / 2 - 232, 290);
  if (estiloActual == 0) {
    fill(0, 255, 160);
    text("ACTIVO", width / 2 - 232, 340);
  }

  // Tarjeta 2: MINECRAFT
  stroke(estiloActual == 1 ? color(120, 220, 90) : color(120));
  strokeWeight(estiloActual == 1 ? 4 : 2);
  fill(25, 30, 50, 220);
  rect(width / 2 - 102, 180, 205, 210, 12);
  fill(255);
  textSize(22);
  text("MINECRAFT", width / 2, 250);
  textSize(14);
  fill(200);
  text("Bosque y nivel en codigo", width / 2, 290);
  if (estiloActual == 1) {
    fill(120, 255, 100);
    text("ACTIVO", width / 2, 340);
  }

  // Tarjeta 3: NIEVE (requiere haber ganado el nivel FNF / Lost Silver)
  boolean nieveActiva = esEstiloNieve();
  stroke(nieveActiva ? color(130, 225, 255) : (estiloNieveDesbloqueado ? color(170, 215, 240) : color(90)));
  strokeWeight(nieveActiva ? 4 : 2);
  fill(22, 34, 54, estiloNieveDesbloqueado ? 225 : 165);
  rect(width / 2 + 130, 180, 205, 210, 12);
  fill(estiloNieveDesbloqueado ? color(225, 246, 255) : color(150, 165, 180));
  textSize(22);
  text("NIEVE", width / 2 + 232, 245);
  textSize(14);
  fill(estiloNieveDesbloqueado ? color(195, 225, 245) : color(135, 145, 160));
  text("Bosque nevado y hielo", width / 2 + 232, 282);
  textSize(12);
  if (!estiloNieveDesbloqueado) {
    fill(255, 120, 120);
    text("BLOQUEADO: Gana el nivel FNF", width / 2 + 232, 335);
  } else if (nieveActiva) {
    fill(130, 235, 255);
    text("ACTIVO", width / 2 + 232, 335);
  } else {
    fill(160, 245, 190);
    text("DESBLOQUEADO (CLIC PARA USAR)", width / 2 + 232, 335);
  }

  strokeWeight(1);
  dibujarBotonX(width - 70, 30);
}

void dibujarPantallaSkins() {
  background(esEstiloNieve() ? color(18, 32, 52) : color(18, 22, 34));
  textAlign(CENTER, CENTER);
  textSize(34);
  fill(255);
  text("SELECCION DE SKINS", width / 2, 52);

  fill(255, 215, 60);
  textSize(18);
  text("Monedas: " + monedas, width / 2, 92);

  // Fila 1: Skin 0, Skin 1 y Skin 5 (Creeper - 150 monedas)
  stroke(skinSeleccionada == 0 ? color(0, 255, 255) : color(100));
  strokeWeight(skinSeleccionada == 0 ? 4 : 2);
  fill(30, 34, 54);
  rect(110, 125, 170, 185, 12);
  if (imgSkin0 != null) image(imgSkin0, 160, 145, 70, 70);
  fill(255);
  textSize(14);
  text("Skin Clasica", 195, 238);
  textSize(12);
  fill(skinSeleccionada == 0 ? color(0, 255, 180) : color(190));
  text(skinSeleccionada == 0 ? "EQUIPADA" : "ELEGIR", 195, 272);

  stroke(skinSeleccionada == 1 ? color(255, 255, 0) : color(100));
  strokeWeight(skinSeleccionada == 1 ? 4 : 2);
  fill(30, 34, 54);
  rect(315, 125, 170, 185, 12);
  if (imgSkin1 != null) image(imgSkin1, 365, 145, 70, 70);
  fill(255);
  textSize(14);
  text("Skin Amarilla", 400, 238);
  textSize(12);
  fill(skinSeleccionada == 1 ? color(0, 255, 180) : color(190));
  text(skinSeleccionada == 1 ? "EQUIPADA" : "ELEGIR", 400, 272);

  // Skin 5: Creeper (150 monedas)
  stroke(skinSeleccionada == 5 ? color(110, 255, 110) : color(100));
  strokeWeight(skinSeleccionada == 5 ? 4 : 2);
  fill(30, 34, 54);
  rect(520, 125, 170, 185, 12);
  if (imgSkin5 != null) image(imgSkin5, 570, 145, 70, 70);
  fill(255);
  textSize(14);
  text("Creeper", 605, 238);
  textSize(12);
  if (skin5Desbloqueada) {
    fill(skinSeleccionada == 5 ? color(0, 255, 180) : color(150, 255, 150));
    text(skinSeleccionada == 5 ? "EQUIPADA" : "ELEGIR", 605, 272);
  } else {
    fill(255, 210, 70);
    text("150 MONEDAS", 605, 272);
  }

  // Fila 2: Skin 3 (Mascara - 750 monedas) y Skin 4 (Gato - Huevo de pascua)
  stroke(skinSeleccionada == 3 ? color(255, 90, 90) : color(100));
  strokeWeight(skinSeleccionada == 3 ? 4 : 2);
  fill(30, 34, 54);
  rect(195, 335, 190, 195, 12);
  if (imgSkin3 != null) image(imgSkin3, 255, 355, 70, 70);
  fill(255);
  textSize(14);
  text("Mascara", 290, 450);
  textSize(12);
  if (skin3Desbloqueada) {
    fill(skinSeleccionada == 3 ? color(0, 255, 180) : color(150, 255, 150));
    text(skinSeleccionada == 3 ? "EQUIPADA" : "ELEGIR", 290, 488);
  } else {
    fill(255, 210, 70);
    text("750 MONEDAS", 290, 488);
  }

  stroke(skinSeleccionada == 4 ? color(255, 165, 50) : color(100));
  strokeWeight(skinSeleccionada == 4 ? 4 : 2);
  fill(30, 34, 54);
  rect(415, 335, 190, 195, 12);
  if (imgSkin4 != null) image(imgSkin4, 475, 355, 70, 70);
  fill(255);
  textSize(14);
  text("Gato", 510, 450);
  textSize(12);
  if (skin4Desbloqueada) {
    fill(skinSeleccionada == 4 ? color(0, 255, 180) : color(255, 180, 80));
    text(skinSeleccionada == 4 ? "EQUIPADA" : "EQUIPIR", 510, 488);
  } else {
    fill(220, 140, 255);
    text("HUEVO DE PASCUA", 510, 488);
  }

  if (!mensajeTiendaSkins.equals("")) {
    fill(255, 130, 130);
    textSize(14);
    text(mensajeTiendaSkins, width / 2, 558);
  }

  strokeWeight(1);
  dibujarBotonX(width - 70, 30);
}

void dibujarPantallaConfiguracion() {
  textAlign(CENTER, CENTER);
  textSize(40);
  fill(255);
  text("CONFIGURACION", width / 2, 80);

  textSize(20);
  textAlign(LEFT, CENTER);
  text("Control de Salto:", 150, 200);
  String txtSalto = (modoTeclaSalto == 0) ? "TECLA ESPACIO" : (modoTeclaSalto == 1) ? "FLECHA ARRIBA" : "CLICK MOUSE";
  dibujarBoton(400, 175, 250, 50, txtSalto, color(0, 120, 200));

  text("Tecla Reinicio (R):", 150, 300);
  String txtReinicio = (modoTeclaReinicio == 0) ? "TECLA 'R'" : "TECLA ENTER";
  dibujarBoton(400, 275, 250, 50, txtReinicio, color(180, 100, 0));

  dibujarBotonX(width - 70, 30);
}

void dibujarPantallaSeleccionNivel() {
  textAlign(CENTER, CENTER);
  textSize(40);
  fill(255);
  text("SELECCION DE NIVEL", width / 2, 80);

  stroke(esEstiloNieve() ? color(130, 225, 255) : color(0, 255, 200));
  strokeWeight(3);
  fill(20, 20, 40);
  rect(width / 2 - 200, 160, 400, 280, 15);
  strokeWeight(1);

  fill(255);
  textSize(32);
  text("Stereo Madness", width / 2, 220);

  fill(0, 255, 150);
  textSize(18);
  textAlign(RIGHT, CENTER);
  text("Nivel Infinito", width / 2 + 170, 400);

  dibujarBoton(width / 2 - 100, 300, 200, 50, "¡JUGAR!", color(0, 200, 100));
  dibujarBotonX(width - 70, 30);
}

void dibujarPantallaRanking() {
  textAlign(CENTER, CENTER);
  textSize(40);
  fill(255);
  text("RANKING (TOP 10)", width / 2, 50);

  filaRanking.clear();

  if (modoInvitado || rolLogueado.equals("invitado")) {
    fill(255, 220, 80);
    textSize(18);
    text("Modo Invitado: el ranking y guardado en BD estan desactivados.", width / 2, 220);
    dibujarBotonX(width - 70, 30);
  } else if (!bdConectada || msql == null) {
    fill(255, 120, 120);
    textSize(18);
    text("Sin conexion con la base de datos.", width / 2, 220);
    dibujarBotonX(width - 70, 30);
  } else {
    fill(50, 50, 80);
    stroke(150);
    rect(width / 2 - 250, 110, 500, 40, 8);
    fill(255);
    textSize(16);
    textAlign(LEFT, CENTER);
    text("Puesto / Usuario", width / 2 - 230, 130);
    textAlign(RIGHT, CENTER);
    text("Tiempo", width / 2 + (rolLogueado.equals("admin") ? 140 : 230), 130);

    if (rolLogueado.equals("admin")) {
      textAlign(RIGHT, CENTER);
      text("Accion", width / 2 + 235, 130);
    }

    try {
      msql.query("SELECT * FROM vista_ranking_global LIMIT 10");
      
      float startY = 170;
      int puesto = 1;
      while (msql.next()) {
        String nombre = msql.getString("nombre_usuario");
        int segundos = msql.getInt("tiempo_sobrevivido");
        int idPuntaje = msql.getInt("puntuacion_id");

        fill(30, 30, 45);
        stroke(100);
        rect(width / 2 - 250, startY, 500, 32, 6);

        fill(255);
        textAlign(LEFT, CENTER);
        text(puesto + ". " + nombre, width / 2 - 230, startY + 16);

        textAlign(RIGHT, CENTER);
        text(segundos + " segundos", width / 2 + (rolLogueado.equals("admin") ? 140 : 230), startY + 16);

        if (rolLogueado.equals("admin")) {
          float btnX = width / 2 + 160;
          float btnY = startY + 2;
          boolean sobreBtn = mouseX >= btnX && mouseX <= btnX + 70 && mouseY >= btnY && mouseY <= btnY + 28;
          
          fill(sobreBtn ? color(250, 60, 60) : color(180, 40, 40));
          noStroke();
          rect(btnX, btnY, 70, 26, 4);
          
          fill(255);
          textSize(13);
          textAlign(CENTER, CENTER);
          text("Borrar", btnX + 35, btnY + 13);

          filaRanking.add(new PuntajeFila(idPuntaje, btnX, btnY, 70, 26));
        }

        startY += 38;
        puesto++;
      }
    } catch (Exception e) {
      println("Error al cargar ranking: " + e.getMessage());
    }

    dibujarBotonX(width - 70, 30);
  }
}

void dibujarPantallaLogin() {
  textAlign(CENTER, CENTER);
  textSize(40);
  fill(255);
  text("INICIAR SESION", width / 2, 90);

  fill(255);
  textSize(16);
  text("Usuario:", width / 2 - 150, 180);
  stroke(escribiendoUser ? color(0, 200, 255) : color(100));
  fill(30, 30, 50);
  rect(width / 2 - 150, 200, 300, 45, 8);
  fill(255);
  textAlign(LEFT, CENTER);
  text(inputUser + (escribiendoUser ? "_" : ""), width / 2 - 140, 222);

  textAlign(CENTER, CENTER);
  text("Contrasena:", width / 2 - 150, 270);
  stroke(!escribiendoUser ? color(0, 200, 255) : color(100));
  fill(30, 30, 50);
  rect(width / 2 - 150, 290, 300, 45, 8);
  fill(255);
  textAlign(LEFT, CENTER);
  String passOculta = "";
  for (int i = 0; i < inputPass.length(); i++) passOculta += "*";
  text(passOculta + (!escribiendoUser ? "_" : ""), width / 2 - 140, 312);

  fill(255, 100, 100);
  textSize(14);
  textAlign(CENTER, CENTER);
  text(mensajeErrorLogin, width / 2, 410);

  dibujarBoton(width / 2 - 125, 340, 120, 40, "Ingresar", color(0, 180, 100));
  dibujarBoton(width / 2 + 5, 340, 120, 40, "Registrarse", color(0, 120, 200));
  dibujarBotonX(width - 70, 30);
}

void dibujarPantallaRegistro() {
  textAlign(CENTER, CENTER);
  textSize(40);
  fill(255);
  text("REGISTRO DE USUARIO", width / 2, 90);

  fill(255);
  textSize(16);
  text("Nuevo Usuario:", width / 2 - 150, 180);
  stroke(escribiendoUser ? color(0, 200, 255) : color(100));
  fill(30, 30, 50);
  rect(width / 2 - 150, 200, 300, 45, 8);
  fill(255);
  textAlign(LEFT, CENTER);
  text(inputUser + (escribiendoUser ? "_" : ""), width / 2 - 140, 222);

  textAlign(CENTER, CENTER);
  text("Nueva Contrasena:", width / 2 - 150, 270);
  stroke(!escribiendoUser ? color(0, 200, 255) : color(100));
  fill(30, 30, 50);
  rect(width / 2 - 150, 290, 300, 45, 8);
  fill(255);
  textAlign(LEFT, CENTER);
  String passOculta = "";
  for (int i = 0; i < inputPass.length(); i++) passOculta += "*";
  text(passOculta + (!escribiendoUser ? "_" : ""), width / 2 - 140, 312);

  fill(255, 100, 100);
  textSize(14);
  textAlign(CENTER, CENTER);
  text(mensajeErrorLogin, width / 2, 410);

  dibujarBoton(width / 2 - 100, 340, 200, 40, "Crear Cuenta", color(0, 180, 100));
  dibujarBotonX(width - 70, 30);
}

void dibujarVentanaAdvertencia() {
  if (confirmarEntradaSilver) return;

  fill(0, 0, 0, 180);
  rect(0, 0, width, height);

  fill(30, 30, 50);
  stroke(255);
  strokeWeight(2);
  rect(width / 2 - 200, height / 2 - 120, 400, 240, 15);
  strokeWeight(1);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(22);
  text("¿Estas seguro de salir?", width / 2, height / 2 - 50);

  dibujarBoton(width / 2 - 160, height / 2 + 20, 130, 45, "Continuar", color(0, 180, 80));
  dibujarBoton(width / 2 + 30, height / 2 + 20, 130, 45, "Salir", color(200, 50, 50));
}

void dibujarBotonX(float x, float y) {
  boolean mouseSobre = mouseX >= x && mouseX <= x + 40 && mouseY >= y && mouseY <= y + 40;
  String idBtn = "btnX_" + int(x) + "_" + int(y);

  if (mouseSobre) {
    algunoHoverEsteFrame = true;
    if (!botonHoverActual.equals(idBtn)) {
      botonHoverActual = idBtn;
      reproducirSFX(sfxHover);
    }
  }

  fill(mouseSobre ? color(250, 70, 70) : color(200, 40, 40));
  stroke(255);
  rect(x, y, 40, 40, 8);
  
  fill(255);
  textSize(22);
  textAlign(CENTER, CENTER);
  text("X", x + 20, y + 18);
}

void dibujarBoton(float x, float y, float w, float h, String texto, color c) {
  boolean mouseSobre = mouseX >= x && mouseX <= x + w && mouseY >= y && mouseY <= y + h;
  String idBtn = "btn_" + texto + "_" + int(x) + "_" + int(y);

  if (mouseSobre) {
    algunoHoverEsteFrame = true;
    if (!botonHoverActual.equals(idBtn)) {
      botonHoverActual = idBtn;
      reproducirSFX(sfxHover);
    }
  }

  if (mouseSobre) {
    fill(min(255, red(c) + 30), min(255, green(c) + 30), min(255, blue(c) + 30));
    stroke(255);
    strokeWeight(2);
  } else {
    fill(c);
    stroke(0);
    strokeWeight(1);
  }
  rect(x, y, w, h, 10);

  fill(255);
  textSize(18);
  textAlign(CENTER, CENTER);
  text(texto, x + w / 2, y + h / 2 - 2);
  strokeWeight(1);
}

void dibujarPantallaGameOver() {
  fill(255, 0, 0);
  textAlign(CENTER, CENTER);
  textSize(50);
  text("GAME OVER", width / 2, height / 2 - 20);
  
  fill(255);
  textSize(20);
  String txtKeyR = (modoTeclaReinicio == 0) ? "'R'" : "'ENTER'";
  text("Presiona " + txtKeyR + " para reiniciar", width / 2, height / 2 + 40);
}

void dibujarCoposNieve(float velocidadScroll, int cantidad) {
  int cantidadFinal = esEstiloNieve() ? cantidad : max(12, cantidad / 2);
  noStroke();
  for (int i = 0; i < cantidadFinal; i++) {
    float tam = 4 + (i % 3) * 3;
    float cx = ((i * 89) - (velocidadScroll * (0.25 + (i % 4) * 0.12)) + sin(frameCount * 0.03 + i) * 14) % width;
    if (cx < 0) cx += width;
    float cy = ((i * 53) + (frameCount * (1.2 + (i % 3) * 0.55))) % 500;

    fill(238, 249, 255, esEstiloNieve() ? 205 : 150);
    rect(cx, cy, tam, tam);
  }
}

void dibujarFondoMenuNieve() {
  noStroke();

  background(132, 188, 232);
  fill(164, 210, 244);
  rect(0, 0, width, 165);

  float solX = width * 0.52;
  float solY = 82;
  fill(235, 248, 255, 95);
  rect(solX - 42, solY - 42, 84, 84);
  fill(250, 254, 255);
  rect(solX - 24, solY - 24, 48, 48);

  float despNubes = (frameCount * 0.25) % 240;
  fill(238, 248, 255, 200);
  for (float nx = -despNubes - 240; nx < width + 240; nx += 240) {
    rect(nx + 20, 68, 72, 18);
    rect(nx + 36, 54, 42, 14);
    rect(nx + 140, 102, 62, 16);
  }

  float despLejos = (frameCount * 0.5) % 200;
  for (float lx = -despLejos - 200; lx < width + 200; lx += 200) {
    fill(178, 212, 238);
    rect(lx, 230, 200, 175);
    fill(222, 238, 250);
    rect(lx + 18, 202, 92, 34);
    rect(lx + 122, 212, 62, 28);
  }

  float despMedio = (frameCount * 1.05) % 220;
  for (float mx = -despMedio - 220; mx < width + 220; mx += 220) {
    dibujarArbolNieve(mx + 60, 445, 1.15, 0);
    dibujarArbolNieve(mx + 165, 455, 0.88, 0);
  }

  float despRio = (frameCount * 1.35) % 160;
  fill(86, 134, 186);
  rect(0, 432, width, 34);
  for (float rx = -despRio - 160; rx < width + 160; rx += 160) {
    fill(132, 186, 232);
    rect(rx + 25, 438, 68, 12);
    fill(228, 246, 255, 190);
    rect(rx + 42, 442, 34, 8);
  }

  float despSuelo = (frameCount * 1.8) % 80;
  fill(158, 198, 228);
  rect(0, 465, width, height - 465);

  for (float sx = -despSuelo - 80; sx < width + 80; sx += 80) {
    fill(222, 240, 252);
    rect(sx, 445, 80, 22);
    fill(245, 251, 255);
    rect(sx, 445, 80, 9);
    fill(130, 172, 208);
    rect(sx + 10, 472, 24, 16);
    rect(sx + 46, 480, 26, 18);
  }

  dibujarCoposNieve(frameCount * 1.4, 34);
}

void dibujarArbolNieve(float xBase, float ySuelo, float escalaArbol, int fase) {
  noStroke();
  float u = 10 * escalaArbol;

  float troncoW = 2 * u;
  float troncoH = 6 * u;

  color troncoClaro = color(128, 152, 178);
  color troncoOscuro = color(94, 118, 146);
  color nieveOscura = color(166, 202, 232);
  color nieveMedia = color(214, 234, 248);
  color nieveClara = color(246, 252, 255);

  if (fase == 1) {
    troncoClaro = color(136, 118, 126);
    troncoOscuro = color(98, 84, 96);
    nieveOscura = color(184, 142, 152);
    nieveMedia = color(232, 184, 168);
    nieveClara = color(255, 226, 196);
  } else if (fase == 2) {
    troncoClaro = color(54, 74, 102);
    troncoOscuro = color(34, 48, 72);
    nieveOscura = color(58, 92, 132);
    nieveMedia = color(96, 138, 182);
    nieveClara = color(152, 194, 232);
  }

  fill(troncoClaro);
  rect(xBase - troncoW * 0.5, ySuelo - troncoH, troncoW, troncoH);
  fill(troncoOscuro);
  rect(xBase, ySuelo - troncoH, troncoW * 0.5, troncoH);

  float baseCopaY = ySuelo - troncoH;
  fill(nieveOscura);
  rect(xBase - 4 * u, baseCopaY - 2 * u, 8 * u, 2.5 * u);
  fill(nieveMedia);
  rect(xBase - 3 * u, baseCopaY - 4 * u, 6 * u, 2.2 * u);
  fill(nieveClara);
  rect(xBase - 2 * u, baseCopaY - 5.5 * u, 4 * u, 1.8 * u);
}

void dibujarFondoNivelNieve(boolean enMovimiento, int segundos) {
  noStroke();

  if (enMovimiento) {
    scrollFondoNivelM += 2.4 * factorDificultadTiempo;
  }

  if (segundos >= 270) {
    dibujarCuevaMinecraft();
    dibujarCoposNieve(scrollFondoNivelM * 0.5, 20);
  } else {
    int fase = 0;
    if (segundos >= 180) fase = 2;
    else if (segundos >= 90) fase = 1;

    if (fase == 0) {
      background(132, 194, 238);
      fill(168, 214, 246);
      rect(0, 0, width, 155);

      fill(248, 254, 255);
      rect(width * 0.5 - 24, 52, 48, 48);
    } else if (fase == 1) {
      background(196, 128, 138);
      fill(236, 168, 126);
      rect(0, 0, width, 175);
      fill(255, 208, 132, 135);
      rect(width * 0.72 - 42, 105, 84, 84);
    } else {
      background(14, 24, 48);
      fill(24, 38, 72);
      rect(0, 0, width, 180);

      fill(235, 248, 255);
      for (int i = 0; i < 24; i++) {
        float sx = ((i * 97) - (scrollFondoNivelM * 0.12)) % width;
        if (sx < 0) sx += width;
        float sy = 25 + ((i * 43) % 150);
        rect(sx, sy, 4, 4);
      }
    }

    float pasoNube = 260;
    float offNube = -((scrollFondoNivelM * 0.35) % pasoNube);
    if (fase == 0) fill(245, 252, 255);
    else if (fase == 1) fill(255, 205, 182);
    else fill(72, 96, 138);

    for (float nx = offNube - pasoNube; nx < width + pasoNube; nx += pasoNube) {
      rect(nx + 20, 75, 24, 24);
      rect(nx + 44, 55, 48, 44);
      rect(nx + 92, 75, 24, 24);

      rect(nx + 155, 115, 20, 18);
      rect(nx + 175, 102, 36, 31);
      rect(nx + 211, 115, 20, 18);
    }

    float lineaSueloNivel = 500;
    float pasoArbol = 220;
    float offArbol = -(scrollFondoNivelM % pasoArbol);
    for (float ax = offArbol - pasoArbol; ax < width + pasoArbol; ax += pasoArbol) {
      dibujarArbolNieve(ax + 55, lineaSueloNivel, 1.15, fase);
      dibujarArbolNieve(ax + 155, lineaSueloNivel, 0.85, fase);
    }

    color hieloClaro = color(174, 212, 238);
    color hieloOscuro = color(136, 178, 212);
    color nieveSuperficie = color(228, 244, 254);
    color nieveBrillo = color(248, 253, 255);

    if (fase == 1) {
      hieloClaro = color(158, 146, 174);
      hieloOscuro = color(118, 110, 138);
      nieveSuperficie = color(238, 198, 184);
      nieveBrillo = color(255, 228, 204);
    } else if (fase == 2) {
      hieloClaro = color(44, 68, 102);
      hieloOscuro = color(30, 48, 76);
      nieveSuperficie = color(92, 134, 178);
      nieveBrillo = color(144, 188, 228);
    }

    int tamBloque = 20;
    float offSuelo = -(scrollFondoNivelM % (tamBloque * 6));
    for (float bx = offSuelo - tamBloque * 6; bx < width + tamBloque * 6; bx += tamBloque) {
      int col = int((bx - offSuelo) / tamBloque);
      int escalon = (abs(col) % 3 == 0) ? 6 : 0;

      fill(hieloClaro);
      rect(bx, 500 + escalon, tamBloque, height - (500 + escalon));
      fill(hieloOscuro);
      rect(bx, 540 + escalon, tamBloque, height - (540 + escalon));

      fill(nieveSuperficie);
      rect(bx, 500 + escalon, tamBloque, 14);
      fill(nieveBrillo);
      rect(bx, 500 + escalon, tamBloque, 6);
    }

    int cantidadCopos = (fase == 2) ? 46 : 36;
    float velViento = scrollFondoNivelM * (0.9 + (factorDificultadTiempo - 1.0) * 0.35);
    dibujarCoposNieve(velViento, cantidadCopos);
  }
}

void dibujarFondoMenuMinecraft() {
  noStroke();

  background(126, 198, 242);

  float despNubes = (frameCount * 0.25) % 240;
  fill(245, 252, 255, 190);
  for (float nx = -despNubes - 240; nx < width + 240; nx += 240) {
    rect(nx + 20, 65, 70, 18);
    rect(nx + 35, 52, 42, 14);
    rect(nx + 135, 95, 60, 16);
  }

  float despLejos = (frameCount * 0.55) % 180;
  for (float lx = -despLejos - 180; lx < width + 180; lx += 180) {
    fill(42, 108, 46);
    rect(lx, 210, 180, 190);
    fill(54, 128, 56);
    rect(lx + 24, 185, 84, 40);
    rect(lx + 115, 195, 55, 35);
  }

  float despMedio = (frameCount * 1.1) % 220;
  for (float mx = -despMedio - 220; mx < width + 220; mx += 220) {
    dibujarArbolMinecraft(mx + 60, 445, 1.15, 0);
    dibujarArbolMinecraft(mx + 165, 455, 0.88, 0);
  }

  float despSuelo = (frameCount * 1.8) % 80;
  fill(96, 60, 32);
  rect(0, 465, width, height - 465);

  for (float sx = -despSuelo - 80; sx < width + 80; sx += 80) {
    fill(68, 148, 52);
    rect(sx, 445, 80, 22);
    fill(92, 178, 64);
    rect(sx, 445, 80, 9);
    fill(118, 76, 42);
    rect(sx + 10, 472, 22, 16);
    rect(sx + 46, 480, 26, 18);
  }
}

void dibujarArbolMinecraft(float xBase, float ySuelo, float escalaArbol, int fase) {
  noStroke();
  float u = 10 * escalaArbol;

  float troncoW = 2 * u;
  float troncoH = 6 * u;

  color troncoClaro = color(104, 66, 34);
  color troncoOscuro = color(78, 48, 24);
  color copaOscura = color(32, 102, 36);
  color copaMedia = color(46, 132, 46);
  color copaClara = color(64, 158, 56);

  if (fase == 1) {
    troncoClaro = color(118, 68, 36);
    troncoOscuro = color(86, 46, 24);
    copaOscura = color(58, 86, 32);
    copaMedia = color(94, 112, 36);
    copaClara = color(142, 128, 42);
  } else if (fase == 2) {
    troncoClaro = color(46, 32, 22);
    troncoOscuro = color(30, 20, 14);
    copaOscura = color(14, 34, 28);
    copaMedia = color(20, 48, 38);
    copaClara = color(28, 64, 48);
  }

  fill(troncoClaro);
  rect(xBase - troncoW * 0.5, ySuelo - troncoH, troncoW, troncoH);
  fill(troncoOscuro);
  rect(xBase, ySuelo - troncoH, troncoW * 0.5, troncoH);

  float baseCopaY = ySuelo - troncoH;
  fill(copaOscura);
  rect(xBase - 4 * u, baseCopaY - 2 * u, 8 * u, 2.5 * u);
  fill(copaMedia);
  rect(xBase - 3 * u, baseCopaY - 4 * u, 6 * u, 2.2 * u);
  fill(copaClara);
  rect(xBase - 2 * u, baseCopaY - 5.5 * u, 4 * u, 1.8 * u);
}

void dibujarFondoNivelMinecraft(boolean enMovimiento, int segundos) {
  noStroke();

  if (enMovimiento) {
    scrollFondoNivelM += 2.4 * factorDificultadTiempo;
  }

  if (segundos >= 270) {
    dibujarCuevaMinecraft();
  } else {
    int fase = 0;
    if (segundos >= 180) fase = 2;
    else if (segundos >= 90) fase = 1;

    if (fase == 0) {
      background(128, 206, 248);
      fill(152, 218, 252);
      rect(0, 0, width, 150);
    } else if (fase == 1) {
      background(224, 118, 66);
      fill(242, 158, 82);
      rect(0, 0, width, 170);
      fill(255, 205, 110, 120);
      ellipse(width * 0.75, 145, 130, 130);
    } else {
      background(14, 22, 46);
      fill(22, 34, 68);
      rect(0, 0, width, 180);

      fill(235, 245, 255);
      for (int i = 0; i < 24; i++) {
        float sx = ((i * 97) - (scrollFondoNivelM * 0.12)) % width;
        if (sx < 0) sx += width;
        float sy = 25 + ((i * 43) % 150);
        rect(sx, sy, 4, 4);
      }
    }

    float pasoNube = 260;
    float offNube = -((scrollFondoNivelM * 0.35) % pasoNube);
    if (fase == 0) fill(255);
    else if (fase == 1) fill(255, 196, 150);
    else fill(65, 82, 125);

    for (float nx = offNube - pasoNube; nx < width + pasoNube; nx += pasoNube) {
      rect(nx + 20, 75, 24, 24);
      rect(nx + 44, 55, 48, 44);
      rect(nx + 92, 75, 24, 24);

      rect(nx + 155, 115, 20, 18);
      rect(nx + 175, 102, 36, 31);
      rect(nx + 211, 115, 20, 18);
    }

    float lineaSueloNivel = 500;
    float pasoArbol = 220;
    float offArbol = -(scrollFondoNivelM % pasoArbol);
    for (float ax = offArbol - pasoArbol; ax < width + pasoArbol; ax += pasoArbol) {
      dibujarArbolMinecraft(ax + 55, lineaSueloNivel, 1.15, fase);
      dibujarArbolMinecraft(ax + 155, lineaSueloNivel, 0.85, fase);
    }

    color tierraClaro = color(122, 78, 42);
    color tierraOscuro = color(98, 60, 32);
    color pastoClaro = color(82, 168, 56);
    color pastoBrillo = color(112, 198, 68);

    if (fase == 1) {
      tierraClaro = color(112, 66, 38);
      tierraOscuro = color(84, 48, 28);
      pastoClaro = color(118, 126, 44);
      pastoBrillo = color(168, 146, 52);
    } else if (fase == 2) {
      tierraClaro = color(44, 30, 22);
      tierraOscuro = color(30, 20, 16);
      pastoClaro = color(26, 62, 48);
      pastoBrillo = color(38, 86, 66);
    }

    int tamBloque = 20;
    float offSuelo = -(scrollFondoNivelM % (tamBloque * 6));
    for (float bx = offSuelo - tamBloque * 6; bx < width + tamBloque * 6; bx += tamBloque) {
      int col = int((bx - offSuelo) / tamBloque);
      int escalon = (abs(col) % 3 == 0) ? 6 : 0;

      fill(tierraClaro);
      rect(bx, 500 + escalon, tamBloque, height - (500 + escalon));
      fill(tierraOscuro);
      rect(bx, 540 + escalon, tamBloque, height - (540 + escalon));

      fill(pastoClaro);
      rect(bx, 500 + escalon, tamBloque, 14);
      fill(pastoBrillo);
      rect(bx, 500 + escalon, tamBloque, 6);
    }
  }
}

void dibujarCuevaMinecraft() {
  noStroke();
  background(14, 15, 20);

  int bloque = 24;
  float offFondo = -(scrollFondoNivelM * 0.45) % (bloque * 8);
  for (float fx = offFondo - bloque * 8; fx < width + bloque * 8; fx += bloque) {
    int cIdx = int((fx - offFondo) / bloque);
    int hTecho = 90 + ((abs(cIdx * 37) % 5) * bloque);

    fill(32, 34, 42);
    rect(fx, 0, bloque, hTecho);

    fill(46, 48, 58);
    rect(fx, hTecho - bloque, bloque, bloque);

    if (abs(cIdx) % 14 == 4) {
      float pulsoLava = sin(frameCount * 0.08 + cIdx) * 20;
      fill(min(255, 245 + pulsoLava), min(255, 110 + pulsoLava), 20);
      rect(fx + 4, hTecho, bloque - 8, 170);
      fill(255, 200, 60);
      rect(fx + 8, hTecho + 12, max(4, bloque - 16), 140);
    }

    if (abs(cIdx) % 14 == 9) {
      fill(28, 78, 156, 200);
      rect(fx + 3, hTecho, bloque - 6, 220);
      fill(64, 132, 215, 180);
      rect(fx + 7, hTecho + 10, max(4, bloque - 14), 190);
    }
  }

  float offFrente = -(scrollFondoNivelM * 0.9) % 320;
  for (float px = offFrente - 320; px < width + 320; px += 320) {
    fill(24, 25, 32);
    rect(px + 40, 120, 48, 220);
    fill(54, 56, 68);
    rect(px + 40, 120, 14, 220);

    fill(20, 21, 28);
    rect(px + 210, 260, 36, 240);
    fill(48, 50, 62);
    rect(px + 210, 260, 10, 240);
  }

  float offSueloCueva = -(scrollFondoNivelM % 48);
  fill(22, 23, 30);
  rect(0, 500, width, height - 500);

  for (float sx = offSueloCueva - 48; sx < width + 48; sx += 24) {
    fill(58, 60, 72);
    rect(sx, 500, 24, 12);
    fill(38, 40, 50);
    rect(sx, 512, 24, 28);
  }
}
