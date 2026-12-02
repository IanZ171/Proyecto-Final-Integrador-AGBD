import ddf.minim.*;
import de.bezier.data.sql.*;

MySQL msql;
boolean bdConectada = false;
boolean modoInvitado = false;
boolean confirmarSalidaPrograma = false;

Minim minim;
AudioPlayer musicaMenu;
AudioPlayer musicaMenuM;
AudioPlayer musicaNivel;
AudioPlayer sfxHover;
AudioPlayer sfxClick;
AudioPlayer sfxClickM;
AudioPlayer musicaFNAF3;
AudioPlayer sfxPasosFNAF3;
AudioPlayer musicaSilverInst;
AudioPlayer musicaSilverVoices;

PImage imgFondoMenuM;
PImage imgFondoNivelM;
float scrollFondoMenuM = 0;
float scrollFondoNivelM = 0;

String botonHoverActual = "";
boolean algunoHoverEsteFrame = false;
boolean sonidoClickDisparado = false;

PImage imgSkin0;
PImage imgSkin1;
PImage imgSkin3;
PImage imgSkin4;
PImage imgSkin5;

int monedas = 0;
boolean skin3Desbloqueada = false; // Mascara (Skin 3) - 750 monedas
boolean skin4Desbloqueada = false; // Gato (Skin 4) - Huevo de pascua
boolean skin5Desbloqueada = false; // Creeper (Skin 5) - 150 monedas
boolean estiloNieveDesbloqueado = false; // Estilo Nieve (2) - Se desbloquea ganando Lost Silver (FNF)
String mensajeTiendaSkins = "";

// Huevo de pascua Lost Silver (estilo Minecraft)
boolean minijuegoSilverActivo = false;
boolean confirmarEntradaSilver = false;
float btnCieloSilverX = 0;
float btnCieloSilverY = 62;
float btnCieloSilverTam = 34;

// Definicion de constantes numericas para manejar los estados de las pantallas
final int ESTADO_MENU = 0;
final int ESTADO_CONFIG = 1;
final int ESTADO_SELECCION_NIVEL = 2;
final int ESTADO_JUEGO = 3;
final int ESTADO_SKINS = 4;
final int ESTADO_LOGIN = 5;
final int ESTADO_REGISTRO = 6;
final int ESTADO_RANKING = 7;
final int ESTADO_ESTILOS = 8;

int estadoActual = ESTADO_MENU;
int estiloActual = 0; // 0 = Default, 1 = Minecraft, 2 = Nieve

// Preferencias del usuario
int modoTeclaSalto = 0; 
int modoTeclaReinicio = 0; 
int skinSeleccionada = 0;
boolean gameOver = false;
boolean juegoPausado = false; 

// Variables para formularios de inicio de sesion y registro
String inputUser = "";
String inputPass = "";
boolean escribiendoUser = true;
String mensajeErrorLogin = "";
String usuarioLogueado = "";
String rolLogueado = "";

// Instancias de clases principales
Jugador J1;
JugadorMenu jugadorMenu;
ParedRoja pared;
FondoAnimado fondoJuego;

// Colecciones dinamicas (Arrays) para entidades del nivel
ArrayList<Trampa> Trp;
ArrayList<Plataforma> Plat;
ArrayList<Orbe> Orbes;
ArrayList<PowerUp> PowerUps;
ArrayList<PuntajeFila> filaRanking = new ArrayList<PuntajeFila>();

// Control de camara y tiempos de partida
float camaraY = 0;
float camaraYObjetivo = 0;
int tiempoInicioPartida = 0;
int tiempoPausaAcumulado = 0;
int instanteInicioPausa = 0;
float factorDificultadTiempo = 1.0;
int frecuenciaGeneracion = 90;

// Condicion centralizada del estilo Nieve (requiere haber ganado el nivel FNF / Lost Silver)
boolean esEstiloNieve() {
  return estiloActual == 2 && estiloNieveDesbloqueado;
}

boolean tieneEstiloAmbientado() {
  return estiloActual == 1 || esEstiloNieve();
}

void setup() {
  fullScreen();
  
  Trp = new ArrayList<Trampa>();
  Plat = new ArrayList<Plataforma>();
  Orbes = new ArrayList<Orbe>();
  PowerUps = new ArrayList<PowerUp>();

  // Conexion a la base de datos MySQL llamada audio_dash_db
  try {
    msql = new MySQL(this, "localhost", "audio_dash_db", "root", "");
    bdConectada = msql.connect();
    if (bdConectada) {
      println("Conectado exitosamente a la base de datos audio_dash_db");
      verificarYCrearAdminPorDefecto();
    } else {
      println("Error de conexion con XAMPP. Revise el servidor.");
    }
  } catch (Exception e) {
    bdConectada = false;
    println("Nota: Sin conexion a MySQL (" + e.getMessage() + ")");
  }
  
  // Carga segura de imagenes de skins
  try {
    imgSkin0 = loadImage("Skin2.png");
    imgSkin1 = loadImage("Skin1.png");
    imgSkin3 = loadImage("Skin3.png");
    imgSkin4 = loadImage("Skin4.png");
    imgSkin5 = loadImage("Skin5.png");
  } catch (Exception e) {
    println("Advertencia: No se cargaron las imagenes de skins.");
  }

  // Carga de fotogramas de Silver desde arreglos PImage[] en Mini_Juego.pde
  try {
    cargarSpritesSilver();
  } catch (Exception e) {
    println("Nota: Error al cargar sprites de Silver (" + e.getMessage() + ")");
  }

  // Carga de fondos animados de Minecraft
  try {
    imgFondoMenuM = loadImage("FondoMenu_M.png");
  } catch (Exception e) {
    println("Nota: No se encontro FondoMenu_M.png");
  }

  try {
    imgFondoNivelM = loadImage("FondoNivel_M.png");
  } catch (Exception e) {
    println("Nota: No se encontro FondoNivel_M.png");
  }
  
  // Inicializacion de Minim y carga de audios
  minim = new Minim(this);

  try {
    musicaMenu = minim.loadFile("MenuDeInicio.mp3", 2048);
  } catch (Exception e) {
    println("Nota: No se encontro MenuDeInicio.mp3 (" + e.getMessage() + ")");
  }

  try {
    musicaMenuM = minim.loadFile("MenuDeInicio_M.mp3", 2048);
  } catch (Exception e) {
    println("Nota: No se encontro MenuDeInicio_M.mp3 (" + e.getMessage() + ")");
  }

  try {
    musicaNivel = minim.loadFile("Nivel1.mp3", 2048);
  } catch (Exception e) {
    println("Nota: No se encontro Nivel1.mp3 (" + e.getMessage() + ")");
  }
  
  try {
    sfxHover = minim.loadFile("Hover.mp3", 1024);
  } catch (Exception e) {
    println("Nota: No se encontro Hover.mp3");
  }

  try {
    sfxClick = minim.loadFile("Click.mp3", 1024);
  } catch (Exception e) {
    println("Nota: No se encontro Click.mp3");
  }

  try {
    sfxClickM = minim.loadFile("Click_M.mp3", 1024);
  } catch (Exception e) {
    println("Nota: No se encontro Click_M.mp3");
  }
  
  try {
    musicaFNAF3 = minim.loadFile("Fondo_Fnaf.mp3", 2048);
  } catch (Exception e) {
    println("Nota: No se encontro Fondo_Fnaf.mp3");
  }

  try {
    sfxPasosFNAF3 = minim.loadFile("Pasos.mp3", 1024);
  } catch (Exception e) {
    println("Nota: No se encontro Pasos.mp3");
  }

  try {
    musicaSilverInst = minim.loadFile("Inst.mp3", 2048);
  } catch (Exception e) {
    println("Nota: No se encontro Inst.mp3");
  }

  try {
    musicaSilverVoices = minim.loadFile("Voices.mp3", 2048);
  } catch (Exception e) {
    println("Nota: No se encontro Voices.mp3");
  }

  if (estiloActual == 2 && !estiloNieveDesbloqueado) {
    estiloActual = 0;
  }

  actualizarMusicaMenuEstilo();
  
  // Inicializacion de objetos del juego
  J1 = new Jugador(100, 500);
  pared = new ParedRoja(30);
  fondoJuego = new FondoAnimado();
  jugadorMenu = new JugadorMenu();
  
  if (imgSkin1 != null) surface.setIcon(imgSkin1);
  surface.setTitle("Audio Dash V8");
}

void draw() {
  if (estiloActual == 2 && !estiloNieveDesbloqueado) {
    estiloActual = 0;
  }

  if (minijuegoSilverActivo) {
    dibujarMinijuegoSilver();
    return;
  }

  if (minijuegoFNAF3Activo) {
    dibujarMinijuegoFNAF3();
    return;
  }

  if (esEstiloNieve()) {
    background(16, 28, 44);
  } else {
    background(0);
  }
  algunoHoverEsteFrame = false;

  switch (estadoActual) {
    case ESTADO_MENU: dibujarMenuPrincipal(); break;
    case ESTADO_CONFIG: dibujarPantallaConfiguracion(); break;
    case ESTADO_SELECCION_NIVEL: dibujarPantallaSeleccionNivel(); break;
    case ESTADO_SKINS: dibujarPantallaSkins(); break;
    case ESTADO_JUEGO: ejecutarJuego(); break;
    case ESTADO_LOGIN: dibujarPantallaLogin(); break;
    case ESTADO_REGISTRO: dibujarPantallaRegistro(); break;
    case ESTADO_RANKING: dibujarPantallaRanking(); break;
    case ESTADO_ESTILOS: dibujarPantallaEstilos(); break;
  }

  if (confirmarEntradaSilver) {
    dibujarVentanaConfirmarSilver();
  }

  if (confirmarSalidaPrograma) {
    dibujarVentanaSalidaPrograma();
  }

  if (!algunoHoverEsteFrame) {
    botonHoverActual = "";
  }
}

void dibujarVentanaSalidaPrograma() {
  fill(0, 0, 0, 190);
  noStroke();
  rect(0, 0, width, height);

  fill(30, 30, 50);
  stroke(255);
  strokeWeight(2);
  rect(width / 2 - 200, height / 2 - 120, 400, 240, 15);
  strokeWeight(1);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(22);
  text("¿Estas seguro de salir?", width / 2, height / 2 - 55);

  textSize(14);
  fill(210);
  text("Se cerrara el juego.", width / 2, height / 2 - 22);

  dibujarBoton(width / 2 - 160, height / 2 + 20, 130, 45, "Continuar", color(0, 180, 80));
  dibujarBoton(width / 2 + 30, height / 2 + 20, 130, 45, "Salir", color(200, 50, 50));
}

void reproducirSFX(AudioPlayer sfx) {
  try {
    if (sfx != null) {
      sfx.rewind();
      sfx.play();
    }
  } catch (Exception e) {
    println("Error reproduciendo SFX: " + e.getMessage());
  }
}

void reproducirClickEstilo() {
  if (tieneEstiloAmbientado()) {
    if (sfxClickM != null) {
      reproducirSFX(sfxClickM);
    } else if (sfxClick != null) {
      reproducirSFX(sfxClick);
    }
  } else {
    if (sfxClick != null) {
      reproducirSFX(sfxClick);
    } else if (sfxClickM != null) {
      reproducirSFX(sfxClickM);
    }
  }
}

void detenerMusicasMenu() {
  try {
    if (musicaMenu != null && musicaMenu.isPlaying()) musicaMenu.pause();
  } catch (Exception e) {}

  try {
    if (musicaMenuM != null && musicaMenuM.isPlaying()) musicaMenuM.pause();
  } catch (Exception e) {}
}

void actualizarMusicaMenuEstilo() {
  if (tieneEstiloAmbientado() && musicaMenuM != null) {
    try {
      if (musicaMenu != null && musicaMenu.isPlaying()) musicaMenu.pause();
      if (!musicaMenuM.isPlaying()) musicaMenuM.loop();
    } catch (Exception e) {
      println("Error reproduciendo MenuDeInicio_M.mp3: " + e.getMessage());
    }
  } else {
    try {
      if (musicaMenuM != null && musicaMenuM.isPlaying()) musicaMenuM.pause();
      if (musicaMenu != null && !musicaMenu.isPlaying()) musicaMenu.loop();
    } catch (Exception e) {
      println("Error reproduciendo MenuDeInicio.mp3: " + e.getMessage());
    }
  }
}

void reiniciarNivel() {
  Trp.clear();
  Plat.clear();
  Orbes.clear();
  PowerUps.clear();
  
  camaraY = 0;
  camaraYObjetivo = 0;
  J1 = new Jugador(100, 500);
  pared = new ParedRoja(30);
  fondoJuego = new FondoAnimado();
  gameOver = false;
  juegoPausado = false;
  confirmarEntradaSilver = false;
  
  tiempoInicioPartida = millis();
  tiempoPausaAcumulado = 0;
  factorDificultadTiempo = 1.0;
  frecuenciaGeneracion = 90;
  
  detenerMusicasMenu();
  if (musicaNivel != null) {
    musicaNivel.rewind();
    musicaNivel.loop();
  }
}

void ejecutarJuego() {
  if (gameOver) {
    dibujarPantallaGameOver();
    return; 
  }

  camaraY += (camaraYObjetivo - camaraY) * 0.1;

  int tiempoTranscurrido = 0;
  if (!juegoPausado) {
    tiempoTranscurrido = millis() - tiempoInicioPartida - tiempoPausaAcumulado;
    int bloquesDe30Seg = tiempoTranscurrido / 30000;
    factorDificultadTiempo = 1.0 + (bloquesDe30Seg * 0.25);
    frecuenciaGeneracion = max(30, 90 - (bloquesDe30Seg * 10));
  }

  fondoJuego.actualizarYMostrar(tiempoTranscurrido, !juegoPausado);

  if (!juegoPausado && (estiloActual == 1 || esEstiloNieve())) {
    dibujarInterruptorCieloSilver();
  }

  pushMatrix();
  translate(0, camaraY);

  if (!juegoPausado) {
    J1.tcd_Pltfm = false;
    J1.avanzaMitad();
    J1.actualizarEfectos();
  }
  
  J1.mostrar();
 
  if (esEstiloNieve()) {
    stroke(215, 242, 255);
  } else {
    stroke(255);
  }
  line(0, 550, width, 550);
  line(0, 50, width, 50);

  if (!juegoPausado) {
    generarEstructuras();
    actualizarYDibujarObjetos();
  } else {
    for (Trampa T : Trp) T.mostrar();
    for (Plataforma P : Plat) P.mostrar();
    for (Orbe O : Orbes) O.mostrar();
    for (PowerUp Pu : PowerUps) Pu.mostrar();
  }

  pared.mostrar();
  
  if (!juegoPausado && !J1.noclipActivo && pared.colisionaCon(J1)) {
    if (J1.vidaExtra) {
      J1.vidaExtra = false;
      J1.pos.x += 40;
    } else {
      gameOver = true;
      guardarPuntajeGameOver();
      if (musicaNivel != null) musicaNivel.pause();
    }
  }

  if (!juegoPausado) {
    J1.saltar(Orbes);
  }
  popMatrix();

  J1.dibujarCartelPowerUp();

  if (!juegoPausado) {
    dibujarBotonX(40, 5);
  } else if (!confirmarEntradaSilver) {
    dibujarVentanaAdvertencia();
  }
}

void generarEstructuras() {
  if (frameCount % frecuenciaGeneracion == 0) {
    float vol = 0.2;
    if (musicaNivel != null && musicaNivel.isPlaying()) {
      vol = constrain(musicaNivel.mix.level() * 2.5, 0.05, 0.5);
    }
    float altP = map(vol, 0, 0.5, 50, 180);
    float tipoE = random(1);
    float yBase = J1.gravedadInvertida ? 50 : 550;

    if (tipoE < 0.25) {
      float altEsc = altP / 2;
      Plat.add(new Plataforma(width, yBase, altEsc, J1.gravedadInvertida)); 
      Plat.add(new Plataforma(width + 65, yBase, altP, J1.gravedadInvertida));
      if (random(1) > 0.4) {
        float yTrampa = J1.gravedadInvertida ? yBase + altP : yBase - altP;
        Trp.add(new Trampa(width + 85, yTrampa, J1.gravedadInvertida));
      }
    } 
    else if (tipoE < 0.50) {
      Orbes.add(new Orbe(width, yBase + (J1.gravedadInvertida ? 100 : -100), "amarillo"));
      Plat.add(new Plataforma(width + 80, yBase + (J1.gravedadInvertida ? 130 : -130), 25, J1.gravedadInvertida));
      for (float xP = width; xP < width + 220; xP += 45) {
        Trp.add(new Trampa(xP, yBase, J1.gravedadInvertida));
      }
    }
    else if (tipoE < 0.70) {
      Orbes.add(new Orbe(width, yBase + (J1.gravedadInvertida ? 80 : -80), "azul"));
      Plat.add(new Plataforma(width + 120, yBase, 260, J1.gravedadInvertida)); 
      Trp.add(new Trampa(width + 40, yBase, J1.gravedadInvertida));
      Trp.add(new Trampa(width + 80, yBase, J1.gravedadInvertida));
    }
    else if (tipoE < 0.90) {
      float randP = random(1);
      String tPow = "velocidad";
      if (randP < 0.20) tPow = "velocidad";
      else if (randP < 0.40) tPow = "cambioTecla";
      else if (randP < 0.60) tPow = "noclip";
      else if (randP < 0.80) tPow = "aleatorio";
      else tPow = "reducir";

      float yPow = J1.gravedadInvertida ? yBase + 80 : yBase - 80;
      PowerUps.add(new PowerUp(width, yPow, tPow));
    }
    else {
      float yP = J1.gravedadInvertida ? 120 : 480;
      PowerUps.add(new PowerUp(width, yP, "vidaExtra"));
      Plat.add(new Plataforma(width, J1.gravedadInvertida ? 50 : 550, 40, J1.gravedadInvertida));
      Trp.add(new Trampa(width, J1.gravedadInvertida ? 50 : 550, J1.gravedadInvertida));
    }
  }
}

void actualizarYDibujarObjetos() {
  float factorVelTotal = J1.factorVelocidadActual * factorDificultadTiempo;

  for (int i = Trp.size() - 1; i >= 0; i--) {
    Trampa T = Trp.get(i);
    T.mostrar();
    T.mover(factorVelTotal);
   
    if (!J1.noclipActivo && J1.ColisionTrampa(T)) {
      if (J1.vidaExtra) {
        J1.vidaExtra = false;
        Trp.remove(i);
      } else {
        gameOver = true;
        guardarPuntajeGameOver();
        if (musicaNivel != null) musicaNivel.pause();
      }
    }
    if (T.pos.x < -T.ancho) Trp.remove(i);
  }

  for (int i = Plat.size() - 1; i >= 0; i--) {
    Plataforma P = Plat.get(i);
    P.mostrar();
    P.mover(factorVelTotal);
    if (!J1.noclipActivo) J1.Colision(P);
    if (P.pos.x < -P.ancho) Plat.remove(i);
  }

  for (int i = Orbes.size() - 1; i >= 0; i--) {
    Orbe O = Orbes.get(i);
    O.mostrar();
    O.mover(factorVelTotal);
    if (O.activo && O.enRango(J1)) {
      monedas += 10;
    }
    if (O.pos.x < -O.tam) Orbes.remove(i);
  }

  for (int i = PowerUps.size() - 1; i >= 0; i--) {
    PowerUp Pu = PowerUps.get(i);
    Pu.mostrar();
    Pu.mover(factorVelTotal);
    if (Pu.colisionaCon(J1)) {
      J1.activarPowerUp(Pu.tipo);
      monedas += 25;
      Pu.activo = false;
    }
    if (Pu.pos.x < -Pu.tam) PowerUps.remove(i);
  }
}

void stop() {
  if (musicaMenu != null) musicaMenu.close();
  if (musicaMenuM != null) musicaMenuM.close();
  if (musicaNivel != null) musicaNivel.close();
  if (sfxHover != null) sfxHover.close();
  if (sfxClick != null) sfxClick.close();
  if (sfxClickM != null) sfxClickM.close();
  if (musicaFNAF3 != null) musicaFNAF3.close();
  if (sfxPasosFNAF3 != null) sfxPasosFNAF3.close();
  if (musicaSilverInst != null) musicaSilverInst.close();
  if (musicaSilverVoices != null) musicaSilverVoices.close();
  if (minim != null) minim.stop();
  super.stop();
}
