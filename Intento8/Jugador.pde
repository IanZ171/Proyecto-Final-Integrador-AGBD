class Jugador {
  PVector pos;
  PVector vel;
  int tam;
  int tamNormal = 50;
  float imp;
  float suelo;
  float sueloAct;
  float angulo = 0;
  boolean sMax;
  boolean susp;
  boolean tcd_Pltfm;
  int caida;
  int cont;
  float altMax;
  
  int sRest;
  boolean mPrev;
  boolean gravedadInvertida = false;

  // Variables para gestion de Power-Ups
  float factorVelocidadActual = 1.0;
  int tiempoInicioVelocidad = 0;
  boolean efectoVelocidadActivo = false;

  boolean efectoCambioTeclaActivo = false;
  int tiempoInicioCambioTecla = 0;

  boolean noclipActivo = false;
  int tiempoInicioNoclip = 0;

  boolean aleatorioActivo = false;
  int tiempoInicioAleatorio = 0;
  float factorAleatorio = 1.0;

  boolean reducidoActivo = false;
  int tiempoInicioReducir = 0;

  boolean vidaExtra = false;

  final int duracionEfecto = 10000;
  int modoTeclaSaltoTemp = -1;

  Jugador(float x, float y) {
    pos = new PVector(x, y - 50);
    vel = new PVector(2, 0);
    tam = 50;
    imp = 10;
    suelo = 500;
    sueloAct = 500;
    angulo = 0;
    sMax = false;
    altMax = y - 70;
    susp = false;
    caida = 15;
    cont = 0;
    tcd_Pltfm = false;
    sRest = 2;
    mPrev = false;
    modoTeclaSaltoTemp = modoTeclaSalto;
  }

  void alinearAnguloRecto() {
    float paso = HALF_PI;
    angulo = round(angulo / paso) * paso;
  }

  void dibujarEstelaVelocidadAtras() {
    if (!efectoVelocidadActivo) {
      return;
    }

    pushStyle();
    noStroke();
    float cx = pos.x + tam * 0.5;
    float cy = pos.y + tam * 0.5;

    for (int i = 1; i <= 4; i++) {
      float alpha = map(i, 1, 4, 150, 30);
      float xEstela = cx - (i * 14);
      float yEstela = cy + sin(frameCount * 0.4 + i) * 3;
      float tamEstela = tam * (1.0 - i * 0.14);

      fill(0, 230, 255, alpha);
      rectMode(CENTER);
      rect(xEstela, yEstela, tamEstela, tamEstela * 0.75, 4);
    }

    stroke(140, 245, 255, 190);
    strokeWeight(2);
    for (int j = 0; j < 3; j++) {
      float yLinea = pos.y + 8 + j * ((tam - 16) / 2.0);
      float largoLinea = 16 + ((frameCount * 3 + j * 9) % 18);
      line(pos.x - 6 - largoLinea, yLinea, pos.x - 6, yLinea);
    }
    popStyle();
  }
    
  void mostrar() {
    dibujarEstelaVelocidadAtras();

    float vibX = 0;
    float vibY = 0;
    if (aleatorioActivo) {
      vibX = random(-3.5, 3.5);
      vibY = random(-3.5, 3.5);
    }

    pushMatrix();
    translate(pos.x + tam * 0.5 + vibX, pos.y + tam * 0.5 + vibY);

    // Aura verde para Power-Up + (vidaExtra)
    if (vidaExtra) {
      pushStyle();
      noFill();
      float pulso = sin(frameCount * 0.18) * 3;
      stroke(0, 255, 100, 140);
      strokeWeight(5);
      ellipse(0, 0, tam + 22 + pulso, tam + 22 + pulso);
      stroke(140, 255, 175, 210);
      strokeWeight(2.5);
      ellipse(0, 0, tam + 13 + pulso * 0.5, tam + 13 + pulso * 0.5);
      popStyle();
    }

    // Contorno suave para Power-Up - (reducidoActivo)
    if (reducidoActivo) {
      pushStyle();
      noFill();
      stroke(255, 105, 180, 190);
      strokeWeight(2);
      rectMode(CENTER);
      rect(0, 0, tam + 8, tam + 8, 6);
      popStyle();
    }

    // Destello naranja para Power-Up ! (aleatorioActivo)
    if (aleatorioActivo) {
      pushStyle();
      noFill();
      stroke(255, 140, 0, 180);
      strokeWeight(2);
      rectMode(CENTER);
      rect(0, 0, tam + 10, tam + 10, 6);
      popStyle();
    }

    rotate(angulo);

    if (noclipActivo) {
      tint(255, 120);
    } else if (efectoCambioTeclaActivo) {
      tint(210, 90, 255);
    }

    if (skinSeleccionada == 0 && imgSkin0 != null) {
      image(imgSkin0, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 1 && imgSkin1 != null) {
      image(imgSkin1, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 3 && imgSkin3 != null) {
      image(imgSkin3, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 4 && imgSkin4 != null) {
      image(imgSkin4, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 5 && imgSkin5 != null) {
      image(imgSkin5, -tam * 0.5, -tam * 0.5, tam, tam);
    } else {
      if (skinSeleccionada == 0) fill(0, 180, 255);
      else if (skinSeleccionada == 1) fill(240, 220, 0);
      else if (skinSeleccionada == 3) fill(220, 40, 40);
      else if (skinSeleccionada == 4) fill(255, 140, 20);
      else fill(60, 180, 60);

      if (efectoCambioTeclaActivo && !noclipActivo) {
        fill(200, 70, 240);
      }
      rect(-tam * 0.5, -tam * 0.5, tam, tam, 4);
    }

    if (noclipActivo || efectoCambioTeclaActivo) {
      noTint();
    }

    popMatrix();
  }

  void avanzaMitad() {
    if (pos.x < width / 3) {
      pos.x += vel.x * factorVelocidadActual * factorAleatorio * factorDificultadTiempo; 
    }
  }

  void activarPowerUp(String tipo) {
    if (tipo.equals("velocidad")) {
      efectoVelocidadActivo = true;
      factorVelocidadActual = 1.8;
      tiempoInicioVelocidad = millis();
    } 
    else if (tipo.equals("cambioTecla")) {
      efectoCambioTeclaActivo = true;
      tiempoInicioCambioTecla = millis();
      int modoConfigurado = modoTeclaSalto;
      if (modoTeclaSaltoTemp == -1) {
        modoTeclaSaltoTemp = modoConfigurado;
      }
      modoTeclaSaltoTemp = (modoTeclaSaltoTemp + 1) % 3;
      if (modoTeclaSaltoTemp == modoConfigurado) {
        modoTeclaSaltoTemp = (modoTeclaSaltoTemp + 1) % 3;
      }
    }
    else if (tipo.equals("noclip")) {
      noclipActivo = true;
      tiempoInicioNoclip = millis();
    }
    else if (tipo.equals("aleatorio")) {
      aleatorioActivo = true;
      factorAleatorio = random(0.5, 2.2);
      tiempoInicioAleatorio = millis();
    }
    else if (tipo.equals("reducir")) {
      if (!reducidoActivo) {
        reducidoActivo = true;
        float diferenciaTam = tamNormal - 28; 
        tam = 28; 
        if (!gravedadInvertida && pos.y >= sueloAct - 2) {
          pos.y += diferenciaTam;
        }
        tiempoInicioReducir = millis();
      }
    }
    else if (tipo.equals("vidaExtra")) {
      vidaExtra = true;
    }
  }

  void actualizarEfectos() {
    int ahora = millis();
    if (efectoVelocidadActivo && ahora - tiempoInicioVelocidad >= duracionEfecto) {
      efectoVelocidadActivo = false;
      factorVelocidadActual = 1.0;
    }
    if (efectoCambioTeclaActivo && ahora - tiempoInicioCambioTecla >= duracionEfecto) {
      efectoCambioTeclaActivo = false;
      modoTeclaSaltoTemp = -1;
    }
    if (noclipActivo && ahora - tiempoInicioNoclip >= duracionEfecto) {
      noclipActivo = false;
    }
    if (aleatorioActivo && ahora - tiempoInicioAleatorio >= duracionEfecto) {
      aleatorioActivo = false;
      factorAleatorio = 1.0;
    }
    if (reducidoActivo && ahora - tiempoInicioReducir >= duracionEfecto) {
      reducidoActivo = false;
      float diferenciaTam = tamNormal - tam;
      if (!gravedadInvertida && pos.y >= sueloAct - 2) {
        pos.y -= diferenciaTam; 
      }
      tam = tamNormal; 
    }
  }

  void dibujarCartelPowerUp() {
    int ahora = millis();
    float xActual = 95;
    float yFila = 12;
    float altoCartel = 28;
    float separacion = 10;

    pushStyle();
    textAlign(CENTER, CENTER);
    textSize(13);

    if (efectoVelocidadActivo) {
      float rest = max(0.1, (duracionEfecto - (ahora - tiempoInicioVelocidad)) / 1000.0);
      String txt = "VEL: " + nf(rest, 1, 1) + "s";
      float w = max(92, textWidth(txt) + 22);
      dibujarBadgePowerUp(xActual, yFila, w, altoCartel, txt, color(0, 230, 255));
      xActual += w + separacion;
    }

    if (efectoCambioTeclaActivo) {
      float rest = max(0.1, (duracionEfecto - (ahora - tiempoInicioCambioTecla)) / 1000.0);
      String txt = "TECLA: " + nf(rest, 1, 1) + "s";
      float w = max(100, textWidth(txt) + 22);
      dibujarBadgePowerUp(xActual, yFila, w, altoCartel, txt, color(200, 0, 220));
      xActual += w + separacion;
    }

    if (noclipActivo) {
      float rest = max(0.1, (duracionEfecto - (ahora - tiempoInicioNoclip)) / 1000.0);
      String txt = "NOCLIP: " + nf(rest, 1, 1) + "s";
      float w = max(106, textWidth(txt) + 22);
      dibujarBadgePowerUp(xActual, yFila, w, altoCartel, txt, color(255, 0, 255));
      xActual += w + separacion;
    }

    if (aleatorioActivo) {
      float rest = max(0.1, (duracionEfecto - (ahora - tiempoInicioAleatorio)) / 1000.0);
      String txt = "CAOS: " + nf(rest, 1, 1) + "s";
      float w = max(94, textWidth(txt) + 22);
      dibujarBadgePowerUp(xActual, yFila, w, altoCartel, txt, color(255, 140, 0));
      xActual += w + separacion;
    }

    if (reducidoActivo) {
      float rest = max(0.1, (duracionEfecto - (ahora - tiempoInicioReducir)) / 1000.0);
      String txt = "MINI: " + nf(rest, 1, 1) + "s";
      float w = max(92, textWidth(txt) + 22);
      dibujarBadgePowerUp(xActual, yFila, w, altoCartel, txt, color(255, 105, 180));
      xActual += w + separacion;
    }

    if (vidaExtra) {
      String txt = "+1 VIDA";
      float w = max(84, textWidth(txt) + 22);
      dibujarBadgePowerUp(xActual, yFila, w, altoCartel, txt, color(0, 255, 100));
      xActual += w + separacion;
    }

    popStyle();
  }

  void dibujarBadgePowerUp(float x, float y, float w, float h, String texto, color cEfecto) {
    fill(18, 22, 36, 220);
    stroke(cEfecto);
    strokeWeight(2);
    rect(x, y, w, h, 7);

    noStroke();
    fill(cEfecto, 55);
    rect(x + 2, y + 2, w - 4, h - 4, 5);

    fill(255);
    text(texto, x + w * 0.5, y + h * 0.5 - 1);
  }

  void saltar(ArrayList<Orbe> orbes) {
    int controlUsado = efectoCambioTeclaActivo && modoTeclaSaltoTemp != -1 ? modoTeclaSaltoTemp : modoTeclaSalto;

    boolean quierSalto = false;
    if (!juegoPausado && !gameOver) {
      if (controlUsado == 0) {
        quierSalto = keyPressed && key == ' ';
      } else if (controlUsado == 1) {
        quierSalto = keyPressed && (keyCode == UP || key == 'w' || key == 'W');
      } else if (controlUsado == 2) {
        boolean sobreBotonPausa = (mouseX >= 40 && mouseX <= 80 && mouseY >= 5 && mouseY <= 45);
        quierSalto = mousePressed && !sobreBotonPausa;
      }
    }

    if (quierSalto && !mPrev) {
      boolean orbeUsado = false;
      for (int i = 0; i < orbes.size(); i++) {
        Orbe o = orbes.get(i);
        if (o.activo && o.enRango(this)) {
          o.activo = false;
          if (o.tipo.equals("amarillo")) {
            sMax = true;
            susp = false;
            float dir = gravedadInvertida ? 1 : -1;
            altMax = pos.y + (dir * 120);
          } else if (o.tipo.equals("azul")) {
            gravedadInvertida = !gravedadInvertida;
            if (gravedadInvertida) suelo = 50;
            else suelo = 500;
            sueloAct = suelo;
            pos.y = suelo; 
            camaraYObjetivo = 0; 
            sMax = false;
            susp = false;
            alinearAnguloRecto();
          }
          orbeUsado = true;
          break;
        }
      }

      if (!orbeUsado && sRest > 0) {
        sMax = true;
        susp = false;
        float dir = gravedadInvertida ? 1 : -1;
        altMax = pos.y + (dir * 90); 
        sRest--;
      }
    }
    
    mPrev = quierSalto;
    float dirImp;
    if (gravedadInvertida) dirImp = imp;
    else dirImp = -imp;

    boolean enAire = false;

    if (sMax) {  
      pos.y += dirImp;
      enAire = true;
      if ((!gravedadInvertida && pos.y <= altMax) || (gravedadInvertida && pos.y >= altMax)) {
        sMax = false;
        susp = true;
        cont = caida;
      }
    }
    else if (susp) {
      cont--;
      enAire = true;
      if (cont <= 0) susp = false;
    }
    else if ((!gravedadInvertida && pos.y < sueloAct) || (gravedadInvertida && pos.y > sueloAct)) {
      pos.y -= dirImp;
      enAire = true;
    }

    if (enAire) {
      float velRot = 0.14 * factorVelocidadActual * factorDificultadTiempo;
      if (gravedadInvertida) angulo -= velRot;
      else angulo += velRot;
    }
    
    if ((!gravedadInvertida && pos.y >= sueloAct) || (gravedadInvertida && pos.y <= sueloAct)) {
      pos.y = sueloAct;
      sRest = 2;
      if (!enAire) alinearAnguloRecto();
    }

    if (!tcd_Pltfm && !sMax && !susp) {
      if ((!gravedadInvertida && pos.y < suelo) || (gravedadInvertida && pos.y > suelo)) {
        sueloAct = suelo;
      }
    }
  }

  void Colision(Plataforma plat) {
    float topeP;
    if (plat.inversa) topeP = plat.pos.y + plat.alto;
    else topeP = plat.pos.y - plat.alto;
    boolean colAABB = (pos.x + tam > plat.pos.x) && (pos.x < plat.pos.x + plat.ancho);

    if (colAABB) {
      if (!gravedadInvertida && pos.y + tam >= topeP - 5 && pos.y < plat.pos.y) {
        if (pos.y + tam <= topeP + 12 && !sMax) {
          sueloAct = topeP - tam;
          pos.y = sueloAct;
          tcd_Pltfm = true;
          sRest = 2;
          alinearAnguloRecto();
        } else if (pos.x + tam >= plat.pos.x && pos.x < plat.pos.x) {
          pos.x = plat.pos.x - tam;
        }
      } else if (gravedadInvertida && pos.y <= topeP + 5 && pos.y + tam > plat.pos.y) {
        if (pos.y >= topeP - 12 && !sMax) {
          sueloAct = topeP;
          pos.y = sueloAct;
          tcd_Pltfm = true;
          sRest = 2;
          alinearAnguloRecto();
        } else if (pos.x + tam >= plat.pos.x && pos.x < plat.pos.x) {
          pos.x = plat.pos.x - tam;
        }
      }
    }
  }

  boolean ColisionTrampa(Trampa t) {
    float mgX = 10; 
    float mgY = 10; 
    float jIzq = pos.x;
    float jDer = pos.x + tam;
    float jArr = pos.y;
    float jAbj = pos.y + tam;

    float tIzq = t.pos.x + mgX;
    float tDer = (t.pos.x + t.ancho) - mgX;
    float tArr;
    if (t.inversa) tArr = t.pos.y;
    else tArr = (t.pos.y - t.alto) + mgY;
    float tAbj;
    if (t.inversa) tAbj = (t.pos.y + t.alto) - mgY;
    else tAbj = t.pos.y;

    return (jDer > tIzq && jIzq < tDer && jAbj > tArr && jArr < tAbj);
  }
} 

class JugadorMenu {
  PVector pos;
  float velX = 4;
  float velY = 0;
  float gravedad = 0.6;
  float suelo = 450;
  int tam = 50;
  float angulo = 0;
  boolean enSuelo = true;

  JugadorMenu() {
    pos = new PVector(-tam, suelo);
    angulo = 0;
  }

  void alinearAnguloRecto() {
    float paso = HALF_PI;
    angulo = round(angulo / paso) * paso;
  }

  void actualizar() {
    pos.x += velX;
    if (enSuelo && random(1) < 0.02) {
      velY = random(-14, -8);
      enSuelo = false;
    }
    if (!enSuelo) {
      pos.y += velY;
      velY += gravedad;
      angulo += 0.14;
      if (pos.y >= suelo) {
        pos.y = suelo;
        velY = 0;
        enSuelo = true;
        alinearAnguloRecto();
      }
    } else {
      alinearAnguloRecto();
    }
    if (pos.x > width + 50) pos.x = -tam;
  }

  void mostrar() {
    pushMatrix();
    translate(pos.x + tam * 0.5, pos.y + tam * 0.5);
    rotate(angulo);

    if (skinSeleccionada == 0 && imgSkin0 != null) {
      image(imgSkin0, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 1 && imgSkin1 != null) {
      image(imgSkin1, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 3 && imgSkin3 != null) {
      image(imgSkin3, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 4 && imgSkin4 != null) {
      image(imgSkin4, -tam * 0.5, -tam * 0.5, tam, tam);
    } else if (skinSeleccionada == 5 && imgSkin5 != null) {
      image(imgSkin5, -tam * 0.5, -tam * 0.5, tam, tam);
    } else {
      if (skinSeleccionada == 0) fill(0, 180, 255);
      else if (skinSeleccionada == 1) fill(240, 220, 0);
      else if (skinSeleccionada == 3) fill(220, 40, 40);
      else if (skinSeleccionada == 4) fill(255, 140, 20);
      else fill(60, 180, 60);
      rect(-tam * 0.5, -tam * 0.5, tam, tam, 4);
    }

    popMatrix();
  }
}
