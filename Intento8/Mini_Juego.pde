int silverFilaActual = 4; // 0: UP, 1: LEFT, 2: RIGHT, 3: DOWN, 4: IDLE
int silverColActual = 0;
int silverUltimoFrameMs = 0;
int silverPoseHastaMs = 0;
int silverFinCalmaInicialMs = 12000; // 0 a 12 segundos en posicion Normal sin voz grave ni aguda
int silverFinPoseNormalMs = 145500; // Desde 2:25.50 hasta el final se mantiene en posicion Normal

// Secuencias de aparicion y fin
int totalFramesAparicionSilver = 5;
PImage[] silverFramesAparicion = new PImage[5];
boolean silverAparicionTerminada = false;
int silverFrameAparicionActual = 0;
int silverUltimoFrameAparicionMs = 0;

int totalFramesFinSilver = 11;
PImage[] silverFramesFin = new PImage[11];
boolean silverReproduciendoFin = false;
int silverFrameFinActual = 0;
int silverUltimoFrameFinMs = 0;
boolean silverVictoriaPendienteFin = false;

// Secuencias animadas por estado
int totalFramesNormalSilver = 12;
PImage[] silverFramesNormal = new PImage[12];

int totalFramesAbajoSilver = 5;
PImage[] silverFramesAbajo = new PImage[5];

int totalFramesIzquierdaSilver = 5;
PImage[] silverFramesIzquierda = new PImage[5];

int totalFramesDerechaSilver = 6;
PImage[] silverFramesDerecha = new PImage[6];

int totalFramesArribaSilver = 9;
PImage[] silverFramesArriba = new PImage[9];

// Animacion de entrada y posicion central mas grande
int silverInicioMs = 0;
float silverEscalaTam = 570;
float silverEntradaProgreso = 0.0;

// Separacion entre carriles que se esparce con los temblores y se mantiene hasta el fin de la partida
float silverSeparacionBase = 98;
float silverSeparacionActual = 98;
float silverSeparacionObjetivo = 98;
float silverIncrementoDispersionPorGrito = 18;
int silverIndiceGritoDispersionAplicado = -1;

// Mezcla de direcciones (0: D, 1: F, 2: J, 3: K) y carriles invertidos (aparecen arriba y se tocan abajo)
int[] mapaDireccionCarrilSilver = {0, 1, 2, 3};
boolean[] carrilInvertidoSilver = new boolean[4];

float silverSalud = 0.55; // 0.0 = pierde, 1.0 = full bien
float silverDrenajeVidaPorSeg = 0.018; // Baja de a poco desde que empieza tu primer tramo
float silverVelocidadBase = 18.5;
float silverVelocidadNota = 18.5; // Velocidad alta con aumento progresivo en gritos
float silverIncrementoVelocidadPorGrito = 0.65;
int silverIntervaloNotaMs = 175; // Ritmo rapido entre notas dentro del tramo
float silverProbTrampa = 0.18; // Probabilidad de flecha trampa
float silverProbHold = 0.20; // Probabilidad moderada de flecha corta para mantener

// Limites de duracion para evitar que las flechas largas tapen otras notas
int silverHoldMinMs = 210;
int silverHoldMaxMs = 330;
int silverMargenSinSolapeMs = 250;

// Mecanica especial: pantalla de ecuacion matematica simple (sin temporizador; cierra al acertar)
boolean silverEcuacionActiva = false;
int silverEcuacionIndiceActual = -1;
String silverEcuacionTexto = "";
int silverEcuacionRespuestaCorrecta = 0;
String silverEntradaEcuacion = "";
String silverEstadoEcuacionMsg = "";
int silverEcuacionFeedbackHastaMs = 0;

// 9 ventanas sincronizadas con los tiempos indicados
int totalEcuacionesSilver = 9;
int[] ecuacionInicioMs = {
  24500,   // 1: 0:24.50
  36200,   // 2: 0:36.20
  49000,   // 3: 0:49.00
  61000,   // 4: 1:01.00
  72000,   // 5: 1:12.00
  85000,   // 6: 1:25.00
  96500,   // 7: 1:36.50
  122000,  // 8: 2:02.00
  133000   // 9: 2:13.00
};

int[] ecuacionFinMs = {
  29500,   // 1: referencia 0:29.50
  41200,   // 2: referencia 0:41.20
  53500,   // 3: referencia 0:53.50
  65500,   // 4: referencia 1:05.50
  77000,   // 5: referencia 1:17.00
  89400,   // 6: referencia 1:29.40
  101500,  // 7: referencia 1:41.50
  125500,  // 8: referencia 2:05.50
  137500   // 9: referencia 2:17.50
};

boolean[] ecuacionResuelta = new boolean[9];
boolean[] ecuacionDisparada = new boolean[9];

int silverDerrotaInicioMs = 0;
boolean silverEnPantallaNegra = false;

boolean silverEsVozAguda = false;
int silverUltimoPasoGraveMs = 0;
boolean silverGritoActivo = false;

// Tramos donde las dos voces cantan juntas y Silver puede moverse
int totalTramosVocesJuntas = 2;
int[] vocesJuntasInicioMs = {
  78000,   // 1:18
  108000   // 1:48
};
int[] vocesJuntasFinMs = {
  89200,   // 1:29.20
  120000   // 2:00
};

// Agenda interna de tiempos objetivo (en ms desde silverInicioMs) ya generados por tramo
int[] ultimoObjetivoGeneradoTramo = new int[10];

boolean[] silverTeclaActiva = new boolean[4]; // 0: D, 1: F, 2: J, 3: K
int[] silverColorAciertoHastaMs = new int[4]; // Tiempo hasta el cual brilla con su color al acertar
int[] silverGolpeTrampaHastaMs = new int[4]; // Tiempo hasta el cual marca golpe en trampa
String[] silverLetrasCarril = {"D", "F", "J", "K"};

// Tramos exactos (en milisegundos) donde se TOCAN las flechas en el receptor
int totalTramosAgudos = 10;
int[] tramoAgudoInicioMs = {
  18000,   // 0:18.00
  30000,   // 0:30.00
  42000,   // 0:42.00
  54000,   // 0:54.00
  66000,   // 1:06.00
  78000,   // 1:18.00
  89900,   // 1:29.90
  102000,  // 1:42.00
  126000,  // 2:06.00
  138000   // 2:18.00
};

int[] tramoAgudoFinMs = {
  24000,   // 0:24.00
  36000,   // 0:36.00
  48500,   // 0:48.50
  60000,   // 1:00.00
  72000,   // 1:12.00
  84500,   // 1:24.50
  96600,   // 1:36.60
  121000,  // 2:01.00
  132000,  // 2:12.00
  145000   // 2:25.00
};

// Gritos fuertes de la voz grave (temblor corto + dispersion + mezcla + inversion aleatoria)
int totalGritosSilver = 8;
int[] gritoInicioMs = {
  47300,   // 0:47.30
  89300,   // 1:29.30
  90300,   // 1:30.30
  91150,   // 1:31.15
  91800,   // 1:31.80
  104550,  // 1:44.55
  113300,  // 1:53.30
  144000   // 2:24.00
};

int[] gritoFinMs = {
  47900,   // 0:47.90
  90000,   // 1:30.00
  90750,   // 1:30.75
  91550,   // 1:31.55
  92300,   // 1:32.30
  104900,  // 1:44.90
  114000,  // 1:54.00
  145000   // 2:25.00
};

// Notas (arreglos simples sin ArrayList)
int maxNotasSilver = 520;
int totalNotasSilver = 0;
float[] notaX = new float[maxNotasSilver];
float[] notaY = new float[maxNotasSilver];
int[] notaDir = new int[maxNotasSilver];
int[] notaObjetivoMs = new int[maxNotasSilver];
int[] notaDuracionHoldMs = new int[maxNotasSilver];
boolean[] notaGolpeada = new boolean[maxNotasSilver];
boolean[] notaSosteniendo = new boolean[maxNotasSilver];
boolean[] notaEsTrampa = new boolean[maxNotasSilver];
boolean[] notaInvertida = new boolean[maxNotasSilver];

// Efectos visuales al acertar o activar trampa
int maxEfectosAcierto = 56;
float[] fxX = new float[maxEfectosAcierto];
float[] fxY = new float[maxEfectosAcierto];
int[] fxDir = new int[maxEfectosAcierto];
int[] fxInicioMs = new int[maxEfectosAcierto];
boolean[] fxActivo = new boolean[maxEfectosAcierto];
boolean[] fxEsTrampa = new boolean[maxEfectosAcierto];

void cargarSpritesSilver() {
  for (int i = 0; i < totalFramesAparicionSilver; i++) {
    silverFramesAparicion[i] = loadImage("aparicion" + (i + 1) + ".jpg");
  }
  for (int i = 0; i < totalFramesNormalSilver; i++) {
    silverFramesNormal[i] = loadImage("Normal" + (i + 1) + ".jpg");
  }
  for (int i = 0; i < totalFramesAbajoSilver; i++) {
    silverFramesAbajo[i] = loadImage("Abajo" + (i + 1) + ".jpg");
  }
  for (int i = 0; i < totalFramesIzquierdaSilver; i++) {
    silverFramesIzquierda[i] = loadImage("Izquierda" + (i + 1) + ".jpg");
  }
  for (int i = 0; i < totalFramesDerechaSilver; i++) {
    silverFramesDerecha[i] = loadImage("Derecha" + (i + 1) + ".jpg");
  }
  for (int i = 0; i < totalFramesArribaSilver; i++) {
    silverFramesArriba[i] = loadImage("Arriba" + (i + 1) + ".jpg");
  }
  for (int i = 0; i < totalFramesFinSilver; i++) {
    silverFramesFin[i] = loadImage("Fin" + (i + 1) + ".jpg");
  }
}

PImage obtenerFrameValidoArreglo(PImage[] arr, int total, int idxDeseado) {
  PImage resultado = null;
  int limite = min(total, arr.length);
  int idx = constrain(idxDeseado, 0, max(0, limite - 1));

  if (limite > 0 && arr[idx] != null && arr[idx].width > 0 && arr[idx].height > 0) {
    resultado = arr[idx];
  } else {
    for (int i = 0; i < limite; i++) {
      if (resultado == null && arr[i] != null && arr[i].width > 0 && arr[i].height > 0) {
        resultado = arr[i];
      }
    }
  }
  return resultado;
}

int obtenerTotalFramesEstadoSilver(int fila) {
  int total = totalFramesNormalSilver;
  if (fila == 0) total = totalFramesArribaSilver;
  else if (fila == 1) total = totalFramesIzquierdaSilver;
  else if (fila == 2) total = totalFramesDerechaSilver;
  else if (fila == 3) total = totalFramesAbajoSilver;
  return max(1, total);
}

float obtenerYReceptorSilver() {
  return 115;
}

float obtenerYReceptorCarrilSilver(boolean invertida) {
  if (invertida) {
    return height - 125;
  }
  return obtenerYReceptorSilver();
}

float obtenerYSpawnSilver(boolean invertida) {
  if (invertida) {
    return -40;
  }
  return height + 40;
}

float obtenerXCarrilSilver(int carril) {
  float centroCarril = width * 0.5;
  return centroCarril + (carril - 1.5) * silverSeparacionActual;
}

int obtenerDireccionEfectivaSilver(int carril) {
  int c = constrain(carril, 0, 3);
  return mapaDireccionCarrilSilver[c];
}

float obtenerTiempoViajeMs() {
  float distancia = max(10, (height + 40) - obtenerYReceptorSilver());
  float pxPorSegundo = max(60, silverVelocidadNota * 60.0);
  return (distancia / pxPorSegundo) * 1000.0;
}

void generarNuevaEcuacionSilver() {
  int tipo = int(random(0, 3));
  if (tipo == 0) {
    int a = int(random(2, 7));
    int b = int(random(2, 9));
    silverEcuacionTexto = a + " * " + b;
    silverEcuacionRespuestaCorrecta = a * b;
  } else if (tipo == 1) {
    int a = int(random(2, 9));
    int b = int(random(2, 8));
    int c = int(random(1, 7));
    silverEcuacionTexto = a + " + " + b + " + " + c;
    silverEcuacionRespuestaCorrecta = a + b + c;
  } else {
    int a = int(random(10, 21));
    int b = int(random(2, 9));
    silverEcuacionTexto = a + " - " + b;
    silverEcuacionRespuestaCorrecta = a - b;
  }
  silverEntradaEcuacion = "";
  silverEstadoEcuacionMsg = "Escribi el resultado y apreta ENTER";
}

void abrirPantallaEcuacionSilver(int idx, int ahora) {
  silverEcuacionActiva = true;
  silverEcuacionIndiceActual = idx;
  ecuacionDisparada[idx] = true;
  ecuacionResuelta[idx] = false;
  silverEcuacionFeedbackHastaMs = ahora + 900;
  for (int d = 0; d < 4; d++) {
    silverTeclaActiva[d] = false;
  }
  generarNuevaEcuacionSilver();
}

void resolverEcuacionSilver(int ahora) {
  silverEcuacionActiva = false;
  silverEntradaEcuacion = "";
  if (silverEcuacionIndiceActual >= 0 && silverEcuacionIndiceActual < totalEcuacionesSilver) {
    ecuacionResuelta[silverEcuacionIndiceActual] = true;
  }
  silverSalud = min(1.0, silverSalud + 0.08);
  silverEstadoEcuacionMsg = "¡Listo! Ya podes jugar";
  silverEcuacionIndiceActual = -1;
  silverEcuacionFeedbackHastaMs = ahora + 900;
}

void actualizarEstadoEcuacionSilver(int transcurridoMs) {
  if (!silverEcuacionActiva) {
    for (int i = 0; i < totalEcuacionesSilver; i++) {
      if (!ecuacionDisparada[i] && transcurridoMs >= ecuacionInicioMs[i]) {
        abrirPantallaEcuacionSilver(i, millis());
        break;
      }
    }
  }
}

void dibujarPantallaEcuacionSilver() {
  if (silverEcuacionActiva) {
    pushStyle();
    fill(0, 0, 0, 185);
    noStroke();
    rect(-40, -40, width + 80, height + 80);

    float boxW = 460;
    float boxH = 250;
    float bx = width * 0.5 - boxW * 0.5;
    float by = height * 0.5 - boxH * 0.5;

    fill(18, 20, 32, 245);
    stroke(235, 75, 95);
    strokeWeight(3);
    rect(bx, by, boxW, boxH, 12);

    fill(245, 95, 115);
    textAlign(CENTER, CENTER);
    textSize(16);
    text("¡RESOLVE LA ECUACION! (TECLAS BLOQUEADAS)", width * 0.5, by + 32);

    fill(255);
    textSize(42);
    text(silverEcuacionTexto + " = ?", width * 0.5, by + 88);

    fill(28, 32, 48);
    stroke(190, 215, 245);
    strokeWeight(2);
    rect(width * 0.5 - 110, by + 124, 220, 48, 6);

    fill(120, 245, 165);
    textSize(28);
    String mostrado = (silverEntradaEcuacion.length() > 0) ? silverEntradaEcuacion : "_";
    text(mostrado, width * 0.5, by + 148);

    fill(210, 220, 235);
    textSize(14);
    text(silverEstadoEcuacionMsg, width * 0.5, by + 202);

    fill(150, 160, 180);
    textSize(12);
    text("BORRAR: BACKSPACE   |   CONFIRMAR: ENTER   |   SIN TIEMPO LIMITE", width * 0.5, by + 228);
    popStyle();
  }
}

void dibujarInterruptorCieloSilver() {
  btnCieloSilverX = width * 0.72;
  btnCieloSilverY = 62;

  pushStyle();
  boolean hover = mouseX >= btnCieloSilverX && mouseX <= btnCieloSilverX + btnCieloSilverTam &&
                  mouseY >= btnCieloSilverY && mouseY <= btnCieloSilverY + btnCieloSilverTam;

  fill(hover ? color(175, 225, 250, 235) : color(145, 205, 242, 205));
  stroke(hover ? color(255) : color(110, 175, 220));
  strokeWeight(hover ? 2.5 : 1.5);
  rect(btnCieloSilverX, btnCieloSilverY, btnCieloSilverTam, btnCieloSilverTam, 3);
  popStyle();
}

boolean clicInterruptorCieloSilver() {
  btnCieloSilverX = width * 0.72;
  btnCieloSilverY = 62;
  return mouseX >= btnCieloSilverX && mouseX <= btnCieloSilverX + btnCieloSilverTam &&
         mouseY >= btnCieloSilverY && mouseY <= btnCieloSilverY + btnCieloSilverTam;
}

void dibujarVentanaConfirmarSilver() {
  pushStyle();
  fill(0, 0, 0, 195);
  noStroke();
  rect(0, 0, width, height);

  fill(20, 22, 34);
  stroke(180, 215, 245);
  strokeWeight(2);
  rect(width / 2 - 210, height / 2 - 125, 420, 250, 12);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(22);
  text("¿Entrar al huevo de pascua?", width / 2, height / 2 - 60);

  fill(195, 215, 235);
  textSize(14);
  text("Nivel rítmico: Lost Silver (Teclas D F J K)", width / 2, height / 2 - 24);

  dibujarBoton(width / 2 - 160, height / 2 + 20, 130, 45, "Entrar", color(0, 180, 100));
  dibujarBoton(width / 2 + 30, height / 2 + 20, 130, 45, "Cancelar", color(190, 55, 55));
  popStyle();
}

void limpiarNotasSilver() {
  totalNotasSilver = 0;
}

void limpiarEfectosAciertoSilver() {
  for (int i = 0; i < maxEfectosAcierto; i++) {
    fxActivo[i] = false;
    fxEsTrampa[i] = false;
  }
}

void crearEfectoSilver(float x, float y, int dir, int ahora, boolean esTrampa) {
  boolean insertado = false;
  for (int i = 0; i < maxEfectosAcierto; i++) {
    if (!insertado && !fxActivo[i]) {
      fxX[i] = x;
      fxY[i] = y;
      fxDir[i] = dir;
      fxInicioMs[i] = ahora;
      fxEsTrampa[i] = esTrampa;
      fxActivo[i] = true;
      insertado = true;
    }
  }
  if (!insertado) {
    fxX[0] = x;
    fxY[0] = y;
    fxDir[0] = dir;
    fxInicioMs[0] = ahora;
    fxEsTrampa[0] = esTrampa;
    fxActivo[0] = true;
  }
}

void eliminarNotaSilver(int idx) {
  if (idx >= 0 && idx < totalNotasSilver) {
    for (int i = idx; i < totalNotasSilver - 1; i++) {
      notaX[i] = notaX[i + 1];
      notaY[i] = notaY[i + 1];
      notaDir[i] = notaDir[i + 1];
      notaObjetivoMs[i] = notaObjetivoMs[i + 1];
      notaDuracionHoldMs[i] = notaDuracionHoldMs[i + 1];
      notaGolpeada[i] = notaGolpeada[i + 1];
      notaSosteniendo[i] = notaSosteniendo[i + 1];
      notaEsTrampa[i] = notaEsTrampa[i + 1];
      notaInvertida[i] = notaInvertida[i + 1];
    }
    totalNotasSilver--;
  }
}

void resetearCaosGritosSilver() {
  silverSeparacionBase = 98;
  silverSeparacionActual = silverSeparacionBase;
  silverSeparacionObjetivo = silverSeparacionBase;
  silverIndiceGritoDispersionAplicado = -1;
  silverVelocidadNota = silverVelocidadBase;

  for (int i = 0; i < 4; i++) {
    mapaDireccionCarrilSilver[i] = i;
    carrilInvertidoSilver[i] = false;
  }
}

void iniciarMinijuegoSilver() {
  minijuegoSilverActivo = true;
  silverEnPantallaNegra = false;
  silverSalud = 0.55;
  silverFilaActual = 4;
  silverColActual = 0;

  silverAparicionTerminada = false;
  silverFrameAparicionActual = 0;
  silverReproduciendoFin = false;
  silverFrameFinActual = 0;
  silverVictoriaPendienteFin = false;

  resetearCaosGritosSilver();

  int ahora = millis();
  silverInicioMs = ahora;
  silverEntradaProgreso = 0.0;
  silverUltimoFrameMs = ahora;
  silverUltimoFrameAparicionMs = ahora;
  silverUltimoFrameFinMs = ahora;
  silverPoseHastaMs = 0;
  silverUltimoPasoGraveMs = ahora;
  silverEsVozAguda = false;
  silverGritoActivo = false;

  silverEcuacionActiva = false;
  silverEcuacionIndiceActual = -1;
  silverEcuacionTexto = "";
  silverEcuacionRespuestaCorrecta = 0;
  silverEntradaEcuacion = "";
  silverEstadoEcuacionMsg = "";
  silverEcuacionFeedbackHastaMs = 0;

  for (int i = 0; i < totalEcuacionesSilver; i++) {
    ecuacionResuelta[i] = false;
    ecuacionDisparada[i] = false;
  }

  for (int i = 0; i < totalTramosAgudos; i++) {
    ultimoObjetivoGeneradoTramo[i] = tramoAgudoInicioMs[i] - silverIntervaloNotaMs;
  }

  for (int i = 0; i < 4; i++) {
    silverTeclaActiva[i] = false;
    silverColorAciertoHastaMs[i] = 0;
    silverGolpeTrampaHastaMs[i] = 0;
  }

  limpiarNotasSilver();
  limpiarEfectosAciertoSilver();

  detenerMusicasMenu();
  if (musicaNivel != null && musicaNivel.isPlaying()) {
    musicaNivel.pause();
  }

  if (musicaSilverInst != null) {
    musicaSilverInst.rewind();
    musicaSilverInst.loop();
  }
  if (musicaSilverVoices != null) {
    musicaSilverVoices.rewind();
    musicaSilverVoices.loop();
  }
}

void detenerAudiosSilver() {
  try {
    if (musicaSilverInst != null && musicaSilverInst.isPlaying()) musicaSilverInst.pause();
  } catch (Exception e) {}
  try {
    if (musicaSilverVoices != null && musicaSilverVoices.isPlaying()) musicaSilverVoices.pause();
  } catch (Exception e) {}
}

void finalizarSecuenciaSilverYSalir() {
  silverReproduciendoFin = false;
  silverEnPantallaNegra = false;
  silverEcuacionActiva = false;
  minijuegoSilverActivo = false;
  resetearCaosGritosSilver();
  if (silverVictoriaPendienteFin) {
    silverVictoriaPendienteFin = false;
    estiloNieveDesbloqueado = true;
    estiloActual = 2;
    actualizarMusicaMenuEstilo();
    guardarProgresoUsuarioBD();
  } else {
    actualizarMusicaMenuEstilo();
  }
  estadoActual = ESTADO_MENU;
}

void iniciarSecuenciaFinSilver(boolean esVictoria) {
  if (!silverReproduciendoFin) {
    silverReproduciendoFin = true;
    silverVictoriaPendienteFin = esVictoria;
    silverEcuacionActiva = false;
    silverFrameFinActual = 0;
    silverUltimoFrameFinMs = millis();
    detenerAudiosSilver();
  }
}

void activarDerrotaSilver() {
  iniciarSecuenciaFinSilver(false);
}

void completarVictoriaSilver() {
  iniciarSecuenciaFinSilver(true);
}

boolean estaEnTramoAgudoSilver(int tiempoTranscurridoMs) {
  boolean activo = false;
  for (int i = 0; i < totalTramosAgudos; i++) {
    if (!activo && tiempoTranscurridoMs >= tramoAgudoInicioMs[i] && tiempoTranscurridoMs <= tramoAgudoFinMs[i]) {
      activo = true;
    }
  }
  return activo;
}

int obtenerIndiceGritoGraveSilver(int tiempoTranscurridoMs) {
  int idxGrito = -1;
  for (int i = 0; i < totalGritosSilver; i++) {
    if (idxGrito == -1 && tiempoTranscurridoMs >= gritoInicioMs[i] && tiempoTranscurridoMs <= gritoFinMs[i]) {
      idxGrito = i;
    }
  }
  return idxGrito;
}

boolean estaEnGritoGraveSilver(int tiempoTranscurridoMs) {
  return obtenerIndiceGritoGraveSilver(tiempoTranscurridoMs) != -1;
}

void mezclarDireccionesYInversionEnGritoSilver() {
  int cA = int(random(0, 4));
  int cB = int(random(0, 4));
  if (cB == cA) {
    cB = (cA + 1) % 4;
  }

  // Mezcla permanente de direcciones entre carriles (ej: izquierda pasa a usar flecha de arriba)
  int tempDir = mapaDireccionCarrilSilver[cA];
  mapaDireccionCarrilSilver[cA] = mapaDireccionCarrilSilver[cB];
  mapaDireccionCarrilSilver[cB] = tempDir;

  // Alterna aleatoriamente un carril entre scroll normal y scroll invertido (aparece arriba y se toca abajo)
  int cInvertir = int(random(0, 4));
  carrilInvertidoSilver[cInvertir] = !carrilInvertidoSilver[cInvertir];

  // Asegura que al menos 1 carril quede invertido durante el grito
  boolean hayAlgunoInvertido = false;
  for (int i = 0; i < 4; i++) {
    if (carrilInvertidoSilver[i]) hayAlgunoInvertido = true;
  }
  if (!hayAlgunoInvertido) {
    carrilInvertidoSilver[cInvertir] = true;
  }
}

void actualizarCaosPorGritoSilver(int tiempoTranscurridoMs) {
  int idxGrito = obtenerIndiceGritoGraveSilver(tiempoTranscurridoMs);
  if (idxGrito != -1 && idxGrito > silverIndiceGritoDispersionAplicado) {
    silverIndiceGritoDispersionAplicado = idxGrito;

    float maxSeparacion = max(140, (width * 0.44) / 1.5);
    silverSeparacionObjetivo = min(maxSeparacion, silverSeparacionObjetivo + silverIncrementoDispersionPorGrito);

    silverVelocidadNota = min(28.0, silverVelocidadNota + silverIncrementoVelocidadPorGrito);
    mezclarDireccionesYInversionEnGritoSilver();
  }
  silverSeparacionActual += (silverSeparacionObjetivo - silverSeparacionActual) * 0.14;
}

boolean estaEnVocesJuntasSilver(int tiempoTranscurridoMs) {
  boolean activo = false;
  for (int i = 0; i < totalTramosVocesJuntas; i++) {
    if (!activo && tiempoTranscurridoMs >= vocesJuntasInicioMs[i] && tiempoTranscurridoMs <= vocesJuntasFinMs[i]) {
      activo = true;
    }
  }
  return activo;
}

boolean hayNotaCercanaEnCarril(int carril, int objetivoMs) {
  boolean cercana = false;
  for (int i = 0; i < totalNotasSilver; i++) {
    if (!cercana && notaDir[i] == carril) {
      int finExistente = notaObjetivoMs[i] + notaDuracionHoldMs[i];
      if (abs(objetivoMs - finExistente) < silverMargenSinSolapeMs) {
        cercana = true;
      }
    }
  }
  return cercana;
}

int calcularHoldSeguroMs(int carril, int objetivoMs, int finTramoMs) {
  int espacioHastaFinTramo = max(0, finTramoMs - objetivoMs);
  int duracionFinal = 0;

  if (espacioHastaFinTramo >= silverHoldMinMs + 60) {
    int limiteMaximo = min(silverHoldMaxMs, espacioHastaFinTramo - 60);

    for (int i = 0; i < totalNotasSilver; i++) {
      int diffTiempo = notaObjetivoMs[i] - objetivoMs;
      if (diffTiempo > 0 && diffTiempo < silverHoldMaxMs + 140) {
        int margen = (notaDir[i] == carril) ? 110 : 55;
        limiteMaximo = min(limiteMaximo, diffTiempo - margen);
      }
    }

    if (limiteMaximo >= silverHoldMinMs) {
      duracionFinal = int(random(silverHoldMinMs, limiteMaximo + 1));
    }
  }
  return duracionFinal;
}

void generarNotaParaObjetivo(int objetivoMs, int finTramoMs, int transcurridoMs) {
  if (totalNotasSilver < maxNotasSilver) {
    int carril = int(random(0, 4));
    boolean puedeGenerar = true;

    if (hayNotaCercanaEnCarril(carril, objetivoMs)) {
      boolean encontrada = false;
      for (int offset = 1; offset <= 3; offset++) {
        int pruebaCarril = (carril + offset) % 4;
        if (!encontrada && !hayNotaCercanaEnCarril(pruebaCarril, objetivoMs)) {
          carril = pruebaCarril;
          encontrada = true;
        }
      }
      if (!encontrada) {
        puedeGenerar = false;
      }
    }

    if (puedeGenerar) {
      float xCarril = obtenerXCarrilSilver(carril);
      boolean esTrampa = (random(0.0, 1.0) < silverProbTrampa);
      boolean invertida = carrilInvertidoSilver[carril];
      int durHold = 0;
      if (!esTrampa && random(0.0, 1.0) < silverProbHold) {
        durHold = calcularHoldSeguroMs(carril, objetivoMs, finTramoMs);
      }

      float viajeMs = obtenerTiempoViajeMs();
      float faltanteMs = objetivoMs - transcurridoMs;
      float progreso = 1.0 - constrain(faltanteMs / max(1.0, viajeMs), 0.0, 1.0);
      float yReceptorNota = obtenerYReceptorCarrilSilver(invertida);
      float yInicial = lerp(obtenerYSpawnSilver(invertida), yReceptorNota, progreso);

      notaX[totalNotasSilver] = xCarril;
      notaY[totalNotasSilver] = yInicial;
      notaDir[totalNotasSilver] = carril;
      notaObjetivoMs[totalNotasSilver] = objetivoMs;
      notaDuracionHoldMs[totalNotasSilver] = durHold;
      notaGolpeada[totalNotasSilver] = false;
      notaSosteniendo[totalNotasSilver] = false;
      notaEsTrampa[totalNotasSilver] = esTrampa;
      notaInvertida[totalNotasSilver] = invertida;
      totalNotasSilver++;
    }
  }
}

void programarNotasSincronizadasSilver(int transcurridoMs) {
  float viajeMs = obtenerTiempoViajeMs();
  int horizonteSpawnMs = transcurridoMs + int(viajeMs);

  for (int t = 0; t < totalTramosAgudos; t++) {
    int inicioTramo = tramoAgudoInicioMs[t];
    int finTramo = tramoAgudoFinMs[t];

    int maxObjetivoPermitido = min(finTramo, horizonteSpawnMs);
    while (ultimoObjetivoGeneradoTramo[t] + silverIntervaloNotaMs <= maxObjetivoPermitido) {
      int proximoObjetivo = ultimoObjetivoGeneradoTramo[t] + silverIntervaloNotaMs;
      ultimoObjetivoGeneradoTramo[t] = proximoObjetivo;
      if (proximoObjetivo >= inicioTramo) {
        generarNotaParaObjetivo(proximoObjetivo, finTramo, transcurridoMs);
      }
    }
  }
}
