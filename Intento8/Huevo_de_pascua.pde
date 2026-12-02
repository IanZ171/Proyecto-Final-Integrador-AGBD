boolean minijuegoFNAF3Activo = false;

float eeBtnX = 24;
float eeBtnY = 62;
float eeBtnTam = 34;

boolean eeUp = false;
boolean eeDown = false;
boolean eeLeft = false;
boolean eeRight = false;

// Mapa amplio con habitaciones y pasillos (44 columnas x 30 filas)
int eeCols = 44;
int eeFilas = 30;
float eeCeldaTam = 34;

// 0 = piso, 1 = pared azul oscuro, 2 = escenario / mesa / mueble retro
int[][] mapaPizzeria = {
  {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1},
  {1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,2,2,0,0,0,1},
  {1,0,0,0,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,0,0,0,1,1,1,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,2,2,2,2,2,2,2,2,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,2,2,2,2,2,2,2,2,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,1,1,1,1,1,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,0,0,1,1,1,1,1,1,0,0,1,1,1,1},
  {1,0,0,0,0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,2,2,0,0,0,0,0,0,0,0,0,0,2,2,0,0,0,0,2,2,0,0,0,0,0,0,0,0,0,0,0,2,2,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,0,0,1,1,1,1,1,1,1,1,1,1,0,0,1,1,1,1,1,1,0,0,1,1,1,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,2,2,2,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,0,0,2,2,2,2,0,0,0,0,0,1,0,0,2,2,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,1,1,1,1,1,1,0,0,1,1,1,1},
  {1,1,1,1,1,1,0,0,1,1,1,1,0,0,1,1,1,1,0,0,1,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,1,1,1,1,1,0,0,1,1,1,0,0,1,1,1,0,0,1,1,1,1,1,1,1,1,0,0,1,1,1,1,0,0,1,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,2,2,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,2,2,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1},
  {1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,1},
  {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}
};

// Estado del jugador
float eePx = 0;
float eePy = 0;
float eeVel = 1.65;
int eeTamPixel = 3;

// Camara cercana
float eeCamX = 0;
float eeCamY = 0;
float eeZoom = 1.45;

// Animacion de paso y sonido de pasos
int eeUltimoPaso = 0;
int eePasoFase = 0;
int eeUltimoAudioPaso = 0;

// Mision: 10 pizzas + ir con Puppet
int eeMetaPizzas = 10;
int eePizzasAgarradas = 0;
float eePizzaX = 0;
float eePizzaY = 0;
boolean eePizzaActiva = false;

// Ubicacion de Puppet en una habitacion del mapa (fila 18, col 13)
float eePuppetX = 0;
float eePuppetY = 0;
boolean eeMisionGanada = false;
boolean eeGameOver = false;
String eeMotivoMuerte = "";

// 4 Enemigos: 0 = Freddy (marron), 1 = Chica, 2 = Bonnie, 3 = Foxy
int eeNumEnemigos = 4;
float[] eeEnX = new float[4];
float[] eeEnY = new float[4];
float[] eeEnVel = {0.72, 0.78, 0.75, 0.92};
int[] eeEnUltimoPaso = new int[4];

int[][] spriteOsoFNAF3 = {
  {0, 1, 1, 0, 0, 1, 1, 0},
  {0, 1, 1, 1, 1, 1, 1, 0},
  {0, 1, 3, 1, 1, 3, 1, 0},
  {0, 1, 1, 2, 2, 1, 1, 0},
  {0, 0, 1, 3, 3, 1, 0, 0},
  {1, 1, 1, 2, 2, 1, 1, 1},
  {1, 0, 1, 1, 1, 1, 0, 1},
  {0, 0, 1, 1, 1, 1, 0, 0},
  {0, 0, 1, 0, 0, 1, 0, 0},
  {0, 1, 1, 0, 0, 1, 1, 0}
};

boolean esCeldaBloqueada(int c, int f) {
  if (c < 0 || c >= eeCols || f < 0 || f >= eeFilas) {
    return true;
  }
  return mapaPizzeria[f][c] == 1;
}

boolean puedeEstarEn(float nx, float ny, float w, float h) {
  int cIzq = int(nx / eeCeldaTam);
  int cDer = int((nx + w - 1) / eeCeldaTam);
  int fArr = int(ny / eeCeldaTam);
  int fAbj = int((ny + h - 1) / eeCeldaTam);

  for (int f = fArr; f <= fAbj; f++) {
    for (int c = cIzq; c <= cDer; c++) {
      if (esCeldaBloqueada(c, f)) {
        return false;
      }
    }
  }
  return true;
}

void generarNuevaPizza() {
  boolean colocado = false;
  int intentos = 0;

  while (!colocado && intentos < 200) {
    int c = int(random(1, eeCols - 1));
    int f = int(random(1, eeFilas - 1));
    if (mapaPizzeria[f][c] == 0) {
      float px = c * eeCeldaTam + eeCeldaTam * 0.5;
      float py = f * eeCeldaTam + eeCeldaTam * 0.5;
      if (dist(px, py, eePx, eePy) > 130) {
        eePizzaX = px;
        eePizzaY = py;
        eePizzaActiva = true;
        colocado = true;
      }
    }
    intentos++;
  }

  if (!colocado) {
    eePizzaX = 12 * eeCeldaTam;
    eePizzaY = 12 * eeCeldaTam;
    eePizzaActiva = true;
  }
}

void ubicarEnemigoEnCelda(int idx, int cPref, int fPref) {
  float w = 8 * eeTamPixel;
  float h = 10 * eeTamPixel;
  float xTry = cPref * eeCeldaTam;
  float yTry = fPref * eeCeldaTam;

  if (puedeEstarEn(xTry, yTry, w, h)) {
    eeEnX[idx] = xTry;
    eeEnY[idx] = yTry;
  } else {
    eeEnX[idx] = 24 * eeCeldaTam;
    eeEnY[idx] = 18 * eeCeldaTam;
  }
  eeEnUltimoPaso[idx] = millis();
}

void actualizarCamaraCercana() {
  float anchoSprite = 8 * eeTamPixel;
  float altoSprite = 10 * eeTamPixel;
  float centroX = eePx + anchoSprite * 0.5;
  float centroY = eePy + altoSprite * 0.5;

  float vistaW = width / eeZoom;
  float vistaH = (height - 52) / eeZoom;

  float objetivoX = centroX - vistaW * 0.5;
  float objetivoY = centroY - vistaH * 0.5;

  float mundoW = eeCols * eeCeldaTam;
  float mundoH = eeFilas * eeCeldaTam;

  if (mundoW > vistaW) {
    objetivoX = constrain(objetivoX, 0, mundoW - vistaW);
  } else {
    objetivoX = (mundoW - vistaW) * 0.5;
  }

  if (mundoH > vistaH) {
    objetivoY = constrain(objetivoY, 0, mundoH - vistaH);
  } else {
    objetivoY = (mundoH - vistaH) * 0.5;
  }

  eeCamX += (objetivoX - eeCamX) * 0.12;
  eeCamY += (objetivoY - eeCamY) * 0.12;
}

void iniciarMinijuegoFNAF3() {
  minijuegoFNAF3Activo = true;
  eeUp = false;
  eeDown = false;
  eeLeft = false;
  eeRight = false;

  eePizzasAgarradas = 0;
  eeMisionGanada = false;
  eeGameOver = false;
  eeMotivoMuerte = "";
  eePasoFase = 0;
  eeUltimoPaso = millis();
  eeUltimoAudioPaso = 0;

  float anchoSprite = 8 * eeTamPixel;
  float altoSprite = 10 * eeTamPixel;

  eePx = 19 * eeCeldaTam;
  eePy = 9 * eeCeldaTam;

  if (!puedeEstarEn(eePx, eePy, anchoSprite, altoSprite)) {
    eePx = 6 * eeCeldaTam;
    eePy = 6 * eeCeldaTam;
  }

  // Puppet en una habitacion del mapa (cuarto izquierdo medio)
  eePuppetX = 13 * eeCeldaTam + eeCeldaTam * 0.5;
  eePuppetY = 18 * eeCeldaTam + eeCeldaTam * 0.5;

  // 4 enemigos: Freddy, Chica, Bonnie, Foxy
  ubicarEnemigoEnCelda(0, 3, 2);
  ubicarEnemigoEnCelda(1, 38, 2);
  ubicarEnemigoEnCelda(2, 3, 26);
  ubicarEnemigoEnCelda(3, 38, 26);

  generarNuevaPizza();

  float vistaW = width / eeZoom;
  float vistaH = (height - 52) / eeZoom;
  eeCamX = (eePx + anchoSprite * 0.5) - vistaW * 0.5;
  eeCamY = (eePy + altoSprite * 0.5) - vistaH * 0.5;
  actualizarCamaraCercana();

  detenerMusicasMenu();
  if (musicaNivel != null && musicaNivel.isPlaying()) {
    musicaNivel.pause();
  }
  if (musicaFNAF3 != null) {
    musicaFNAF3.rewind();
    musicaFNAF3.loop();
  }
}

void salirMinijuegoFNAF3() {
  minijuegoFNAF3Activo = false;
  eeUp = false;
  eeDown = false;
  eeLeft = false;
  eeRight = false;
  eeGameOver = false;
  eeMisionGanada = false;

  if (musicaFNAF3 != null && musicaFNAF3.isPlaying()) {
    musicaFNAF3.pause();
  }
  if (sfxPasosFNAF3 != null && sfxPasosFNAF3.isPlaying()) {
    sfxPasosFNAF3.pause();
  }
  actualizarMusicaMenuEstilo();
}

void volverAlMenuDesdeMinijuego() {
  salirMinijuegoFNAF3();
  estadoActual = ESTADO_MENU;
}

void activarGameOverMinijuego(String motivo) {
  eeGameOver = true;
  eeMotivoMuerte = motivo;
  eeUp = false;
  eeDown = false;
  eeLeft = false;
  eeRight = false;

  if (musicaFNAF3 != null && musicaFNAF3.isPlaying()) {
    musicaFNAF3.pause();
  }
  if (sfxPasosFNAF3 != null && sfxPasosFNAF3.isPlaying()) {
    sfxPasosFNAF3.pause();
  }
}

void reproducirPasoMinijuego() {
  if (sfxPasosFNAF3 != null) {
    if (millis() - eeUltimoAudioPaso > 340) {
      try {
        sfxPasosFNAF3.rewind();
        sfxPasosFNAF3.play();
      } catch (Exception e) {
      }
      eeUltimoAudioPaso = millis();
    }
  }
}

void moverEnemigos() {
  float anchoSprite = 8 * eeTamPixel;
  float altoSprite = 10 * eeTamPixel;

  // A medida que juntas pizzas, los animatronicos se vuelven mas rapidos
  float extraPorPizzas = eePizzasAgarradas * 0.055;

  for (int i = 0; i < eeNumEnemigos; i++) {
    // Cada enemigo empieza a perseguir mas fuerte a partir de cierta cantidad de pizzas
    int pizzasRequeridas = i * 2;
    if (eePizzasAgarradas >= pizzasRequeridas) {
      float dx = eePx - eeEnX[i];
      float dy = eePy - eeEnY[i];
      float velAct = eeEnVel[i] + extraPorPizzas;

      float pasoX = 0;
      float pasoY = 0;

      if (abs(dx) > abs(dy)) {
        if (dx > 0) pasoX = velAct;
        else if (dx < 0) pasoX = -velAct;

        if (!puedeEstarEn(eeEnX[i] + pasoX, eeEnY[i], anchoSprite, altoSprite)) {
          pasoX = 0;
          if (dy > 0) pasoY = velAct;
          else if (dy < 0) pasoY = -velAct;
        }
      } else {
        if (dy > 0) pasoY = velAct;
        else if (dy < 0) pasoY = -velAct;

        if (!puedeEstarEn(eeEnX[i], eeEnY[i] + pasoY, anchoSprite, altoSprite)) {
          pasoY = 0;
          if (dx > 0) pasoX = velAct;
          else if (dx < 0) pasoX = -velAct;
        }
      }

      if (puedeEstarEn(eeEnX[i] + pasoX, eeEnY[i], anchoSprite, altoSprite)) {
        eeEnX[i] += pasoX;
      }
      if (puedeEstarEn(eeEnX[i], eeEnY[i] + pasoY, anchoSprite, altoSprite)) {
        eeEnY[i] += pasoY;
      }
    }

    // Colision con el jugador
    float jCx = eePx + anchoSprite * 0.5;
    float jCy = eePy + altoSprite * 0.5;
    float eCx = eeEnX[i] + anchoSprite * 0.5;
    float eCy = eeEnY[i] + altoSprite * 0.5;

    if (dist(jCx, jCy, eCx, eCy) < 16) {
      String nombreEn = "FREDDY";
      if (i == 1) nombreEn = "CHICA";
      else if (i == 2) nombreEn = "BONNIE";
      else if (i == 3) nombreEn = "FOXY";
      activarGameOverMinijuego("TE ATRAPO " + nombreEn);
      return;
    }
  }
}

void dibujarSpriteAnimatronico(float x, float y, color cPrincipal, color cSecundario, color cDetalle, boolean moviendo, int fasePaso) {
  float offsetY = (moviendo && fasePaso == 1) ? -1.5 : 0;
  noStroke();
  for (int fila = 0; fila < 10; fila++) {
    for (int col = 0; col < 8; col++) {
      int celda = spriteOsoFNAF3[fila][col];
      if (celda != 0) {
        float extraX = 0;
        if (moviendo && fila >= 8) {
          if (col <= 3 && fasePaso == 0) extraX = -1;
          if (col >= 4 && fasePaso == 1) extraX = 1;
        }
        if (celda == 1) fill(cPrincipal);
        else if (celda == 2) fill(cSecundario);
        else if (celda == 3) fill(cDetalle);
        rect(x + col * eeTamPixel + extraX, y + fila * eeTamPixel + offsetY, eeTamPixel, eeTamPixel);
      }
    }
  }
}

void dibujarPuppet(float x, float y) {
  noStroke();
  // Cuerpo negro delgado de Puppet
  fill(22, 22, 28);
  rect(x - 4, y - 10, 8, 22);
  // Cabeza blanca retro
  fill(225, 225, 232);
  rect(x - 6, y - 20, 12, 10);
  // Mejillas rojas y lagrimas moradas
  fill(175, 45, 75);
  rect(x - 5, y - 14, 2, 2);
  rect(x + 3, y - 14, 2, 2);
  fill(115, 75, 195);
  rect(x - 4, y - 12, 1, 3);
  rect(x + 3, y - 12, 1, 3);
  // Ojos
  fill(15, 15, 20);
  rect(x - 4, y - 16, 2, 2);
  rect(x + 2, y - 16, 2, 2);
}

void dibujarCuadradoSecretoInicio() {
  if (!minijuegoFNAF3Activo && estadoActual == ESTADO_MENU && estiloActual == 1) {
    pushStyle();
    fill(178, 134, 92, 220);
    stroke(112, 76, 44);
    strokeWeight(2);
    rect(eeBtnX, eeBtnY, eeBtnTam, eeBtnTam, 4);

    noStroke();
    fill(206, 162, 118, 170);
    rect(eeBtnX + 5, eeBtnY + 5, eeBtnTam - 14, 6);
    popStyle();
  }
}

void clicCuadradoSecretoInicio() {
  if (!minijuegoFNAF3Activo && estadoActual == ESTADO_MENU && estiloActual == 1) {
    if (mouseX >= eeBtnX && mouseX <= eeBtnX + eeBtnTam && mouseY >= eeBtnY && mouseY <= eeBtnY + eeBtnTam) {
      reproducirClickEstilo();
      iniciarMinijuegoFNAF3();
    }
  }
}

void dibujarMinijuegoFNAF3() {
  float barraTop = 52;

  if (eeGameOver) {
    pushStyle();
    background(10, 4, 6);
    fill(220, 35, 35);
    textAlign(CENTER, CENTER);
    textSize(46);
    text("GAME OVER", width * 0.5, height * 0.5 - 35);

    fill(220, 200, 170);
    textSize(17);
    text(eeMotivoMuerte, width * 0.5, height * 0.5 + 15);

    fill(185, 175, 120);
    textSize(16);
    text("Presiona R o ENTER para volver al inicio", width * 0.5, height * 0.5 + 62);
    popStyle();
    return;
  }

  if (eeMisionGanada) {
    pushStyle();
    background(8, 14, 10);
    fill(145, 225, 135);
    textAlign(CENTER, CENTER);
    textSize(40);
    text("MISION CUMPLIDA", width * 0.5, height * 0.5 - 35);

    fill(215, 205, 140);
    textSize(17);
    text("Juntaste las 10 pizzas y llegaste con Puppet", width * 0.5, height * 0.5 + 10);

    fill(255, 175, 65);
    textSize(16);
    text("¡NUEVA SKIN DESBLOQUEADA: GATO!", width * 0.5, height * 0.5 + 42);

    fill(175, 175, 140);
    textSize(15);
    text("Presiona R o ENTER para volver al inicio", width * 0.5, height * 0.5 + 78);
    popStyle();
    return;
  }

  float anchoSprite = 8 * eeTamPixel;
  float altoSprite = 10 * eeTamPixel;

  boolean seMueve = false;
  if (eeLeft && puedeEstarEn(eePx - eeVel, eePy, anchoSprite, altoSprite)) {
    eePx -= eeVel;
    seMueve = true;
  }
  if (eeRight && puedeEstarEn(eePx + eeVel, eePy, anchoSprite, altoSprite)) {
    eePx += eeVel;
    seMueve = true;
  }
  if (eeUp && puedeEstarEn(eePx, eePy - eeVel, anchoSprite, altoSprite)) {
    eePy -= eeVel;
    seMueve = true;
  }
  if (eeDown && puedeEstarEn(eePx, eePy + eeVel, anchoSprite, altoSprite)) {
    eePy += eeVel;
    seMueve = true;
  }

  if (seMueve) {
    if (millis() - eeUltimoPaso > 220) {
      eePasoFase = (eePasoFase + 1) % 2;
      eeUltimoPaso = millis();
    }
    reproducirPasoMinijuego();
  } else {
    eePasoFase = 0;
  }

  actualizarCamaraCercana();

  float cx = eePx + anchoSprite * 0.5;
  float cy = eePy + altoSprite * 0.5;

  // Recoger pizza
  if (eePizzaActiva && dist(cx, cy, eePizzaX, eePizzaY) < 18) {
    eePizzaActiva = false;
    eePizzasAgarradas += 1;
    if (eePizzasAgarradas < eeMetaPizzas) {
      generarNuevaPizza();
    }
  }

  // Verificar victoria al tener 10 pizzas y llegar con Puppet
  if (eePizzasAgarradas >= eeMetaPizzas && dist(cx, cy, eePuppetX, eePuppetY) < 24) {
    eeMisionGanada = true;
    skin4Desbloqueada = true;
    guardarProgresoUsuarioBD();
    if (musicaFNAF3 != null && musicaFNAF3.isPlaying()) {
      musicaFNAF3.pause();
    }
    if (sfxPasosFNAF3 != null && sfxPasosFNAF3.isPlaying()) {
      sfxPasosFNAF3.pause();
    }
  }

  // Mover enemigos
  moverEnemigos();
  if (eeGameOver) {
    return;
  }

  pushStyle();
  background(5, 6, 9);

  pushMatrix();
  translate(0, barraTop);
  scale(eeZoom);
  translate(-eeCamX, -eeCamY);

  int cInicio = max(0, int(eeCamX / eeCeldaTam) - 1);
  int cFin = min(eeCols - 1, int((eeCamX + width / eeZoom) / eeCeldaTam) + 2);
  int fInicio = max(0, int(eeCamY / eeCeldaTam) - 1);
  int fFin = min(eeFilas - 1, int((eeCamY + (height - barraTop) / eeZoom) / eeCeldaTam) + 2);

  noStroke();
  for (int f = fInicio; f <= fFin; f++) {
    for (int c = cInicio; c <= cFin; c++) {
      float x0 = c * eeCeldaTam;
      float y0 = f * eeCeldaTam;
      int celda = mapaPizzeria[f][c];

      if (celda == 1) {
        fill(34, 44, 96);
        rect(x0, y0, eeCeldaTam + 0.6, eeCeldaTam + 0.6);
        fill(22, 30, 70);
        rect(x0 + 2, y0 + eeCeldaTam * 0.58, eeCeldaTam - 4, eeCeldaTam * 0.34);
      } else {
        if ((c + f) % 2 == 0) {
          fill(25, 25, 30);
        } else {
          fill(17, 17, 21);
        }
        rect(x0, y0, eeCeldaTam + 0.6, eeCeldaTam + 0.6);

        if (celda == 2) {
          fill(96, 94, 106);
          rect(x0 + 2, y0 + 2, eeCeldaTam - 4, eeCeldaTam - 4);
          fill(72, 70, 82);
          rect(x0 + 4, y0 + eeCeldaTam * 0.55, eeCeldaTam - 8, eeCeldaTam * 0.32);
        }
      }
    }
  }

  // Dibujar Puppet en su cuarto
  dibujarPuppet(eePuppetX, eePuppetY);
  if (eePizzasAgarradas >= eeMetaPizzas) {
    noFill();
    stroke(130, 235, 140, 180);
    strokeWeight(1.5);
    ellipse(eePuppetX, eePuppetY, 34, 34);
    noStroke();
  }

  // Dibujar pizza activa
  if (eePizzaActiva) {
    noStroke();
    fill(215, 165, 65);
    rect(eePizzaX - 6, eePizzaY - 6, 12, 12);
    fill(185, 55, 40);
    rect(eePizzaX - 3, eePizzaY - 3, 3, 3);
    rect(eePizzaX + 1, eePizzaY - 1, 2, 2);
    rect(eePizzaX - 1, eePizzaY + 2, 3, 2);
  }

  // Dibujar los 4 enemigos: Freddy, Chica, Bonnie, Foxy
  for (int i = 0; i < eeNumEnemigos; i++) {
    int faseE = (frameCount / 14 + i) % 2;
    if (i == 0) {
      // Freddy marron
      dibujarSpriteAnimatronico(eeEnX[i], eeEnY[i], color(115, 72, 34), color(152, 102, 54), color(22, 18, 16), true, faseE);
    } else if (i == 1) {
      // Chica
      dibujarSpriteAnimatronico(eeEnX[i], eeEnY[i], color(175, 155, 52), color(210, 185, 75), color(195, 95, 35), true, faseE);
    } else if (i == 2) {
      // Bonnie
      dibujarSpriteAnimatronico(eeEnX[i], eeEnY[i], color(58, 78, 155), color(92, 118, 195), color(25, 22, 35), true, faseE);
    } else {
      // Foxy
      dibujarSpriteAnimatronico(eeEnX[i], eeEnY[i], color(155, 46, 38), color(195, 78, 62), color(35, 20, 18), true, faseE);
    }
  }

  // Jugador 8-bit
  dibujarSpriteAnimatronico(eePx, eePy, color(118, 92, 34), color(158, 126, 56), color(24, 22, 20), seMueve, eePasoFase);

  // Poca iluminacion: oscuridad alrededor dejando ver un radio corto alrededor del jugador
  float luzX = cx;
  float luzY = cy;
  for (int r = 175; r >= 48; r -= 14) {
    noFill();
    stroke(4, 5, 8, int(map(r, 48, 175, 75, 235)));
    strokeWeight(16);
    ellipse(luzX, luzY, r * 2, r * 2);
  }
  noStroke();
  fill(4, 5, 8, 235);
  // Bloques oscuros en bordes de la camara para reforzar la poca luz
  float vW = width / eeZoom;
  float vH = (height - barraTop) / eeZoom;
  rect(eeCamX - 20, eeCamY - 20, vW + 40, max(0, (luzY - eeCamY) - 115));
  rect(eeCamX - 20, (luzY) + 115, vW + 40, vH + 40);
  rect(eeCamX - 20, eeCamY - 20, max(0, (luzX - eeCamX) - 115), vH + 40);
  rect((luzX) + 115, eeCamY - 20, vW + 40, vH + 40);

  popMatrix();

  // Lineas tipo consola / monitor CRT
  stroke(255, 255, 255, 22);
  strokeWeight(1);
  for (int y = int(barraTop); y < height; y += 4) {
    line(0, y, width, y);
  }

  float yBarrido = barraTop + ((frameCount * 2.5) % (height - barraTop));
  noStroke();
  fill(255, 255, 255, 13);
  rect(0, yBarrido, width, 10);

  // Barra superior
  fill(16, 18, 28);
  rect(0, 0, width, barraTop);
  stroke(115, 105, 68);
  strokeWeight(2);
  line(0, barraTop, width, barraTop);

  noStroke();
  fill(195, 175, 95);
  textAlign(LEFT, CENTER);
  textSize(16);
  if (eePizzasAgarradas < eeMetaPizzas) {
    text("PIZZAS: " + eePizzasAgarradas + "/" + eeMetaPizzas + "  ->  BUSCA A PUPPET", 20, 26);
  } else {
    text("10/10 PIZZAS!  ->  VE CON PUPPET", 20, 26);
  }

  textAlign(RIGHT, CENTER);
  textSize(13);
  text("W A S D: MOVER   |   ESC: SALIR", width - 20, 26);

  popStyle();
}

void keyPressedMinijuegoFNAF3() {
  if (eeGameOver || eeMisionGanada) {
    if (key == 'r' || key == 'R' || key == ENTER) {
      reproducirClickEstilo();
      volverAlMenuDesdeMinijuego();
    }
    return;
  }

  if (key == 'w' || key == 'W') eeUp = true;
  if (key == 's' || key == 'S') eeDown = true;
  if (key == 'a' || key == 'A') eeLeft = true;
  if (key == 'd' || key == 'D') eeRight = true;
  if (keyCode == ESC) {
    key = 0;
    salirMinijuegoFNAF3();
  }
}

void keyReleasedMinijuegoFNAF3() {
  if (key == 'w' || key == 'W') eeUp = false;
  if (key == 's' || key == 'S') eeDown = false;
  if (key == 'a' || key == 'A') eeLeft = false;
  if (key == 'd' || key == 'D') eeRight = false;
}
