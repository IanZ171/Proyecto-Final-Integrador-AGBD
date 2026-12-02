void actualizarTramoVozSilver(int ahora) {
  int transcurrido = max(0, ahora - silverInicioMs);

  // De 0 a 12s y desde 2:25.50 hasta el final se mantiene en posicion Normal sin voz grave ni aguda
  if (transcurrido < silverFinCalmaInicialMs || transcurrido >= silverFinPoseNormalMs) {
    silverEsVozAguda = false;
    silverGritoActivo = false;
    silverFilaActual = 4;
    silverPoseHastaMs = 0;
    silverUltimoPasoGraveMs = ahora;
  } else {
    silverEsVozAguda = estaEnTramoAgudoSilver(transcurrido);
    silverGritoActivo = estaEnGritoGraveSilver(transcurrido);
    boolean vocesJuntas = estaEnVocesJuntasSilver(transcurrido);

    if (silverGritoActivo) {
      silverFilaActual = 0;
      silverPoseHastaMs = ahora + 120;
    } else if (vocesJuntas || !silverEsVozAguda) {
      if (ahora - silverUltimoPasoGraveMs >= 420) {
        silverFilaActual = int(random(0, 4));
        silverPoseHastaMs = ahora + 250;
        silverUltimoPasoGraveMs = ahora;
      }
    }
  }
}

void actualizarAnimacionSilver(int ahora) {
  silverEntradaProgreso = min(1.0, (ahora - silverInicioMs) / 750.0);

  if (!silverAparicionTerminada) {
    if (ahora - silverUltimoFrameAparicionMs >= 100) {
      silverFrameAparicionActual++;
      silverUltimoFrameAparicionMs = ahora;
      if (silverFrameAparicionActual >= totalFramesAparicionSilver) {
        silverAparicionTerminada = true;
        silverFrameAparicionActual = totalFramesAparicionSilver - 1;
        silverFilaActual = 4;
        silverColActual = 0;
      }
    }
  } else {
    int filaAnterior = silverFilaActual;
    if (ahora > silverPoseHastaMs) {
      silverFilaActual = 4; // IDLE / Normal
    }
    if (silverFilaActual != filaAnterior) {
      silverColActual = 0;
      silverUltimoFrameMs = ahora;
    } else if (ahora - silverUltimoFrameMs >= 105) {
      int totalCols = obtenerTotalFramesEstadoSilver(silverFilaActual);
      silverColActual = (silverColActual + 1) % totalCols;
      silverUltimoFrameMs = ahora;
    }
  }
}

float obtenerMovimientoSuaveFlechaX(int ahora, int dir, float yRef) {
  return sin(ahora * 0.0085 + dir * 1.35 + yRef * 0.015) * 3.5;
}

float obtenerMovimientoSuaveFlechaY(int ahora, int dir, float yRef) {
  return cos(ahora * 0.0105 + dir * 1.8 + yRef * 0.012) * 2.5;
}

float obtenerOffsetOndaGritoX(int ahora, int dir, float yRef) {
  float offset = obtenerMovimientoSuaveFlechaX(ahora, dir, yRef);
  if (silverGritoActivo) {
    offset += sin(ahora * 0.045 + dir * 1.45 + yRef * 0.03) * 14.0 + random(-4.5, 4.5);
  }
  return offset;
}

float obtenerOffsetOndaGritoY(int ahora, int dir, float yRef) {
  float offset = obtenerMovimientoSuaveFlechaY(ahora, dir, yRef);
  if (silverGritoActivo) {
    offset += cos(ahora * 0.052 + dir * 1.1 + yRef * 0.025) * 9.0 + random(-3.5, 3.5);
  }
  return offset;
}

float obtenerRotacionGritoFlecha(int ahora, int dir) {
  float rot = sin(ahora * 0.009 + dir * 1.5) * 0.05;
  if (silverGritoActivo) {
    rot += sin(ahora * 0.04 + dir * 1.7) * 0.24;
  }
  return rot;
}

PImage obtenerCuadroSilverActual() {
  PImage cuadro = null;
  if (!silverAparicionTerminada) {
    cuadro = obtenerFrameValidoArreglo(silverFramesAparicion, totalFramesAparicionSilver, silverFrameAparicionActual);
  } else if (silverFilaActual == 0) {
    cuadro = obtenerFrameValidoArreglo(silverFramesArriba, totalFramesArribaSilver, silverColActual);
  } else if (silverFilaActual == 1) {
    cuadro = obtenerFrameValidoArreglo(silverFramesIzquierda, totalFramesIzquierdaSilver, silverColActual);
  } else if (silverFilaActual == 2) {
    cuadro = obtenerFrameValidoArreglo(silverFramesDerecha, totalFramesDerechaSilver, silverColActual);
  } else if (silverFilaActual == 3) {
    cuadro = obtenerFrameValidoArreglo(silverFramesAbajo, totalFramesAbajoSilver, silverColActual);
  } else {
    cuadro = obtenerFrameValidoArreglo(silverFramesNormal, totalFramesNormalSilver, silverColActual);
  }
  return cuadro;
}

void dibujarSpriteSilver(float x, float y, float tam) {
  PImage cuadro = obtenerCuadroSilverActual();

  if (cuadro == null || cuadro.width <= 0 || cuadro.height <= 0) {
    pushStyle();
    fill(220);
    stroke(255, 60, 60);
    strokeWeight(2);
    rect(x - tam * 0.5, y - tam * 0.5, tam, tam);
    popStyle();
  } else {
    float ease = 1.0 - pow(1.0 - silverEntradaProgreso, 3.0);
    float yActual = lerp(height + tam * 0.45, y, ease);
    float escalaBase = tam / max(1.0, (float) cuadro.height);
    float escala = escalaBase * lerp(0.78, 1.0, ease);

    float wDib = cuadro.width * escala;
    float hDib = cuadro.height * escala;

    pushStyle();
    imageMode(CENTER);
    tint(255, int(255 * ease));
    image(cuadro, x, yActual, wDib, hDib);
    noTint();
    popStyle();
  }
}

void dibujarSecuenciaFinSilver(int ahora) {
  background(0);
  if (ahora - silverUltimoFrameFinMs >= 95) {
    silverFrameFinActual++;
    silverUltimoFrameFinMs = ahora;
    if (silverFrameFinActual >= totalFramesFinSilver) {
      finalizarSecuenciaSilverYSalir();
    }
  }
  if (silverReproduciendoFin) {
    PImage cuadroFin = obtenerFrameValidoArreglo(silverFramesFin, totalFramesFinSilver, silverFrameFinActual);
    if (cuadroFin != null && cuadroFin.width > 0 && cuadroFin.height > 0) {
      float escala = silverEscalaTam / max(1.0, (float) cuadroFin.height);
      pushStyle();
      imageMode(CENTER);
      image(cuadroFin, width * 0.5, height * 0.56, cuadroFin.width * escala, cuadroFin.height * escala);
      popStyle();
    }
  }
}

color colorFlechaSilver(int dir) {
  if (dir == 0) return color(230, 75, 140);  // D - Rosa
  if (dir == 1) return color(65, 205, 245);  // F - Celeste
  if (dir == 2) return color(95, 240, 125);  // J - Verde
  return color(250, 110, 65);                // K - Naranja
}

color colorGrisFlechaSilver(boolean esReceptor, boolean presionada) {
  if (esReceptor) {
    return presionada ? color(155) : color(92);
  }
  return color(128);
}

void dibujarColaHoldSilver(float x, float yCabeza, float yCola, int dir, boolean sosteniendo) {
  float altoCola = abs(yCola - yCabeza);
  if (altoCola > 1) {
    pushStyle();
    color cColor = colorFlechaSilver(dir);
    color cRelleno = sosteniendo ? color(red(cColor), green(cColor), blue(cColor), 165) : color(135, 135, 135, 115);
    color cBorde = sosteniendo ? color(255, 215) : color(205, 140);

    float yMin = min(yCabeza, yCola);
    rectMode(CORNER);
    stroke(cBorde);
    strokeWeight(1.8);
    fill(cRelleno);
    rect(x - 9, yMin, 18, altoCola, 5);

    stroke(sosteniendo ? color(255, 200) : color(225, 110));
    strokeWeight(1.6);
    line(x, yMin + 4, x, yMin + altoCola - 4);
    popStyle();
  }
}

void dibujarSiluetaFlechaForma(float h, float w, float escala) {
  beginShape();
  vertex(0, -h * escala);
  vertex(w * escala, 0);
  vertex(w * 0.34 * escala, 0);
  vertex(w * 0.34 * escala, h * escala);
  vertex(-w * 0.34 * escala, h * escala);
  vertex(-w * 0.34 * escala, 0);
  vertex(-w * escala, 0);
  endShape(CLOSE);
}

void dibujarFlechaTrampaBorrosa(float x, float y, int dir, float tam, int ahora, float rotExtra) {
  pushStyle();
  pushMatrix();
  translate(x, y);
  if (dir == 0) rotate(-HALF_PI + rotExtra);
  else if (dir == 1) rotate(PI + rotExtra);
  else if (dir == 2) rotate(0 + rotExtra);
  else if (dir == 3) rotate(HALF_PI + rotExtra);

  float h = tam * 0.56;
  float w = tam * 0.52;
  float vibracion = sin(ahora * 0.045 + x * 0.05) * 4.5;

  for (int capa = 0; capa < 4; capa++) {
    float ox = cos(ahora * 0.025 + capa * 1.6) * (4.0 + capa * 2.2);
    float oy = sin(ahora * 0.03 + capa * 1.9) * (3.5 + capa * 2.0);
    pushMatrix();
    translate(ox, oy);
    noStroke();
    fill(145, 75, 165, 58 - capa * 10);
    dibujarSiluetaFlechaForma(h, w, 1.04 + capa * 0.04);
    popMatrix();
  }

  noFill();
  stroke(170, 95, 190, 95);
  strokeWeight(5);
  ellipse(vibracion * 0.4, 0, tam * 1.12, tam * 1.12);

  fill(88, 72, 96, 155);
  stroke(195, 145, 210, 145);
  strokeWeight(2.2);
  dibujarSiluetaFlechaForma(h, w, 1.0);

  noFill();
  stroke(225, 175, 240, 115);
  strokeWeight(1.5);
  dibujarSiluetaFlechaForma(h * 0.72, w * 0.65, 1.0);

  stroke(235, 120, 150, 150);
  strokeWeight(2);
  float rMarca = tam * 0.11;
  line(-rMarca, -rMarca, rMarca, rMarca);
  line(rMarca, -rMarca, -rMarca, rMarca);

  popMatrix();
  popStyle();
}

void dibujarFlechaDecorativa(float x, float y, int dir, float tam, color cPrincipal, boolean presionada, boolean mostrarColor, boolean golpeTrampa, float rotExtra) {
  pushStyle();
  pushMatrix();
  translate(x, y);
  if (dir == 0) rotate(-HALF_PI + rotExtra);       // LEFT
  else if (dir == 1) rotate(PI + rotExtra);         // DOWN
  else if (dir == 2) rotate(0 + rotExtra);          // UP
  else if (dir == 3) rotate(HALF_PI + rotExtra);    // RIGHT

  float h = tam * 0.56;
  float w = tam * 0.52;

  if (golpeTrampa) {
    noFill();
    stroke(230, 55, 95, 200);
    strokeWeight(5);
    ellipse(0, 0, tam * 1.18, tam * 1.18);
  } else if (mostrarColor) {
    noFill();
    stroke(cPrincipal, 185);
    strokeWeight(5);
    ellipse(0, 0, tam * 1.16, tam * 1.16);
  }

  fill(0, 0, 0, 195);
  noStroke();
  beginShape();
  vertex(0, -h + 4);
  vertex(w + 3, 4);
  vertex(w * 0.34 + 3, 4);
  vertex(w * 0.34 + 3, h + 4);
  vertex(-w * 0.34 - 3, h + 4);
  vertex(-w * 0.34 - 3, 4);
  vertex(-w - 3, 4);
  endShape(CLOSE);

  if (golpeTrampa) {
    fill(175, 45, 85);
    stroke(255, 150, 175);
    strokeWeight(3.5);
  } else if (mostrarColor) {
    fill(cPrincipal);
    stroke(255);
    strokeWeight(3.5);
  } else if (presionada) {
    fill(165);
    stroke(225);
    strokeWeight(3);
  } else {
    fill(cPrincipal);
    stroke(195);
    strokeWeight(2.5);
  }

  beginShape();
  vertex(0, -h);
  vertex(w, 0);
  vertex(w * 0.34, 0);
  vertex(w * 0.34, h);
  vertex(-w * 0.34, h);
  vertex(-w * 0.34, 0);
  vertex(-w, 0);
  endShape(CLOSE);

  noFill();
  stroke(mostrarColor ? color(255, 255, 255, 210) : color(220, 220, 220, 145));
  strokeWeight(1.8);
  beginShape();
  vertex(0, -h * 0.72);
  vertex(w * 0.65, -2);
  vertex(w * 0.22, -2);
  vertex(w * 0.22, h * 0.74);
  vertex(-w * 0.22, h * 0.74);
  vertex(-w * 0.22, -2);
  vertex(-w * 0.65, -2);
  endShape(CLOSE);

  noStroke();
  fill(mostrarColor ? color(255, 255, 255, 235) : color(210, 210, 210, 165));
  ellipse(0, h * 0.22, tam * 0.14, tam * 0.14);

  popMatrix();
  popStyle();
}

void dibujarEfectosAciertoSilver(int ahora) {
  pushStyle();
  for (int i = 0; i < maxEfectosAcierto; i++) {
    if (fxActivo[i]) {
      float t = (ahora - fxInicioMs[i]) / 320.0;
      if (t >= 1.0) {
        fxActivo[i] = false;
      } else {
        float ease = 1.0 - pow(1.0 - t, 2.0);
        float alfa = (1.0 - t) * 235;

        if (fxEsTrampa[i]) {
          noFill();
          stroke(235, 55, 95, alfa);
          strokeWeight(4 * (1.0 - t) + 1.5);
          float tamAnillo = 48 + ease * 58;
          ellipse(fxX[i], fxY[i], tamAnillo, tamAnillo);

          fill(255, 110, 140, alfa);
          textAlign(CENTER, CENTER);
          textSize(16 + ease * 5);
          text("X", fxX[i], fxY[i] - 34 - ease * 16);
        } else {
          color c = colorFlechaSilver(fxDir[i]);

          noFill();
          stroke(red(c), green(c), blue(c), alfa);
          strokeWeight(4 * (1.0 - t) + 1.5);
          float tamAnillo = 52 + ease * 68;
          ellipse(fxX[i], fxY[i], tamAnillo, tamAnillo);

          stroke(255, 255, 255, alfa);
          strokeWeight(2.5);
          float distRayo = 26 + ease * 36;
          float largoRayo = 10 * (1.0 - t) + 3;
          for (int r = 0; r < 4; r++) {
            float ang = QUARTER_PI + r * HALF_PI;
            float x1 = fxX[i] + cos(ang) * distRayo;
            float y1 = fxY[i] + sin(ang) * distRayo;
            float x2 = fxX[i] + cos(ang) * (distRayo + largoRayo);
            float y2 = fxY[i] + sin(ang) * (distRayo + largoRayo);
            line(x1, y1, x2, y2);
          }

          fill(red(c), green(c), blue(c), alfa);
          textAlign(CENTER, CENTER);
          textSize(18 + ease * 6);
          text(silverLetrasCarril[fxDir[i]], fxX[i], fxY[i] - 34 - ease * 18);
        }
      }
    }
  }
  popStyle();
}

void dibujarBarraFNF(float x, float y, float w, float h) {
  pushStyle();
  fill(25, 25, 35);
  stroke(220);
  strokeWeight(2);
  rect(x, y, w, h, 4);

  float prog = constrain(silverSalud, 0.0, 1.0);
  float anchoRelleno = (w - 4) * prog;

  color cBarra = color(80, 220, 120);
  if (prog < 0.3) cBarra = color(235, 55, 55);
  else if (prog < 0.6) cBarra = color(235, 195, 55);

  noStroke();
  fill(cBarra);
  rect(x + 2, y + 2, anchoRelleno, h - 4, 3);
  popStyle();
}

void dibujarMinijuegoSilver() {
  int ahora = millis();

  if (silverReproduciendoFin) {
    dibujarSecuenciaFinSilver(ahora);
  } else if (silverEnPantallaNegra) {
    background(0);
    if (millis() - silverDerrotaInicioMs >= 1100) {
      silverEnPantallaNegra = false;
      minijuegoSilverActivo = false;
      resetearCaosGritosSilver();
      actualizarMusicaMenuEstilo();
      estadoActual = ESTADO_MENU;
    }
  } else {
    int transcurridoMs = max(0, ahora - silverInicioMs);

    // Bajar la vida poco a poco solo desde que empieza tu primer turno
    float dtSeg = min(0.05, max(0.0, (ahora - silverUltimoFrameMs) / 1000.0));
    if (transcurridoMs >= tramoAgudoInicioMs[0]) {
      silverSalud = max(0.0, silverSalud - silverDrenajeVidaPorSeg * dtSeg);
      if (silverSalud <= 0) {
        activarDerrotaSilver();
      }
    }

    if (minijuegoSilverActivo && !silverReproduciendoFin) {
      actualizarEstadoEcuacionSilver(transcurridoMs);
      actualizarTramoVozSilver(ahora);
      actualizarCaosPorGritoSilver(transcurridoMs);
      actualizarAnimacionSilver(ahora);
      programarNotasSincronizadasSilver(transcurridoMs);

      pushMatrix();
      if (silverGritoActivo) {
        float sacudidaX = random(-15, 15);
        float sacudidaY = random(-15, 15);
        translate(sacudidaX, sacudidaY);
      }
      background(0);

      dibujarSpriteSilver(width * 0.5, height * 0.56, silverEscalaTam);

      for (int c = 0; c < 4; c++) {
        boolean invCarril = carrilInvertidoSilver[c];
        float yRecCarril = obtenerYReceptorCarrilSilver(invCarril);
        int dirVisual = obtenerDireccionEfectivaSilver(c);
        float rxBase = obtenerXCarrilSilver(c);
        float rx = rxBase + obtenerOffsetOndaGritoX(ahora, c, yRecCarril);
        float ry = yRecCarril + obtenerOffsetOndaGritoY(ahora, c, yRecCarril);
        float rotFlecha = obtenerRotacionGritoFlecha(ahora, c);

        boolean enColorAcierto = (!silverEcuacionActiva && ahora <= silverColorAciertoHastaMs[c]);
        boolean enGolpeTrampa = (!silverEcuacionActiva && ahora <= silverGolpeTrampaHastaMs[c]);
        color cReceptor = enColorAcierto ? colorFlechaSilver(dirVisual) : colorGrisFlechaSilver(true, silverTeclaActiva[c]);

        dibujarFlechaDecorativa(rx, ry, dirVisual, 78, cReceptor, silverTeclaActiva[c], enColorAcierto, enGolpeTrampa, rotFlecha);

        color cTexto = color(155);
        if (enGolpeTrampa) cTexto = color(245, 110, 140);
        else if (enColorAcierto) cTexto = colorFlechaSilver(dirVisual);
        else if (silverTeclaActiva[c]) cTexto = color(225);

        fill(cTexto);
        textAlign(CENTER, CENTER);
        textSize(17);
        float offsetTexto = invCarril ? -50 : 50;
        text(silverLetrasCarril[c], rx, ry + offsetTexto);
      }

      float viajeMs = obtenerTiempoViajeMs();
      boolean derrotaDisparadaEnBucle = false;

      for (int i = totalNotasSilver - 1; i >= 0; i--) {
        if (!derrotaDisparadaEnBucle) {
          int c = notaDir[i];
          int dirVisual = obtenerDireccionEfectivaSilver(c);
          boolean invertida = notaInvertida[i];
          float yRecNota = obtenerYReceptorCarrilSilver(invertida);
          float nxBase = obtenerXCarrilSilver(c);
          notaX[i] = nxBase;
          int durHold = notaDuracionHoldMs[i];
          int finHoldMs = notaObjetivoMs[i] + durHold;

          float faltanteMs = notaObjetivoMs[i] - transcurridoMs;
          float progreso = 1.0 - (faltanteMs / max(1.0, viajeMs));
          float nyBase = lerp(obtenerYSpawnSilver(invertida), yRecNota, progreso);
          notaY[i] = nyBase;

          float nx = nxBase + obtenerOffsetOndaGritoX(ahora, c, nyBase);
          float ny = nyBase + obtenerOffsetOndaGritoY(ahora, c, nyBase);
          float rotFlecha = obtenerRotacionGritoFlecha(ahora, c);

          boolean notaProcesada = false;

          if (durHold > 0 && notaSosteniendo[i]) {
            if (transcurridoMs <= finHoldMs) {
              if (silverTeclaActiva[c] && !silverEcuacionActiva) {
                silverSalud = min(1.0, silverSalud + 0.0014);
                silverColorAciertoHastaMs[c] = max(silverColorAciertoHastaMs[c], ahora + 80);

                float faltanteFinMs = finHoldMs - transcurridoMs;
                float progresoFin = 1.0 - (faltanteFinMs / max(1.0, viajeMs));
                float yFinColaBase = lerp(obtenerYSpawnSilver(invertida), yRecNota, progresoFin);
                float rxAct = nxBase + obtenerOffsetOndaGritoX(ahora, c, yRecNota);
                float ryAct = yRecNota + obtenerOffsetOndaGritoY(ahora, c, yRecNota);
                float yFinCola = yFinColaBase + obtenerOffsetOndaGritoY(ahora, c, yFinColaBase);
                dibujarColaHoldSilver(rxAct, ryAct, yFinCola, dirVisual, true);
                notaProcesada = true;
              } else {
                silverSalud -= 0.06;
                eliminarNotaSilver(i);
                notaProcesada = true;
                if (silverSalud <= 0) {
                  activarDerrotaSilver();
                  derrotaDisparadaEnBucle = true;
                }
              }
            } else {
              crearEfectoSilver(nx, ny, dirVisual, ahora, false);
              eliminarNotaSilver(i);
              notaProcesada = true;
            }
          }

          if (!notaProcesada) {
            if (!notaGolpeada[i]) {
              if (durHold > 0) {
                float faltanteFinMs = finHoldMs - transcurridoMs;
                float progresoFin = 1.0 - (faltanteFinMs / max(1.0, viajeMs));
                float yFinColaBase = lerp(obtenerYSpawnSilver(invertida), yRecNota, progresoFin);
                float yFinCola = yFinColaBase + obtenerOffsetOndaGritoY(ahora, c, yFinColaBase);
                dibujarColaHoldSilver(nx, ny, yFinCola, dirVisual, false);
              }

              if (notaEsTrampa[i]) {
                dibujarFlechaTrampaBorrosa(nx, ny, dirVisual, 74, ahora, rotFlecha);
              } else {
                dibujarFlechaDecorativa(nx, ny, dirVisual, 74, colorGrisFlechaSilver(false, false), false, false, false, rotFlecha);
              }
            }

            if (!notaGolpeada[i] && faltanteMs < -150) {
              boolean eraTrampa = notaEsTrampa[i];
              eliminarNotaSilver(i);
              if (!eraTrampa) {
                silverSalud -= 0.09;
                if (silverSalud <= 0) {
                  activarDerrotaSilver();
                  derrotaDisparadaEnBucle = true;
                }
              }
            } else if (durHold <= 0 && (faltanteMs < -320 || nyBase < -80 || nyBase > height + 80)) {
              eliminarNotaSilver(i);
            } else if (durHold > 0 && transcurridoMs > finHoldMs + 220) {
              eliminarNotaSilver(i);
            }
          }
        }
      }

      if (!silverReproduciendoFin) {
        dibujarEfectosAciertoSilver(ahora);

        dibujarBarraFNF(width * 0.5 - 170, height - 56, 340, 20);

        if (!silverEcuacionActiva && ahora <= silverEcuacionFeedbackHastaMs && silverEstadoEcuacionMsg.length() > 0) {
          fill(silverEstadoEcuacionMsg.indexOf("Listo") >= 0 ? color(120, 245, 165) : color(245, 95, 115));
          textAlign(CENTER, CENTER);
          textSize(18);
          text(silverEstadoEcuacionMsg, width * 0.5, height - 86);
        }

        dibujarPantallaEcuacionSilver();
      }

      popMatrix();

      if (!silverReproduciendoFin && musicaSilverInst != null && musicaSilverInst.length() > 0 &&
          musicaSilverInst.position() >= musicaSilverInst.length() - 250) {
        completarVictoriaSilver();
      }
    }
  }
}

void golpearDireccionSilver(int carril) {
  if (!silverEcuacionActiva && !silverReproduciendoFin && carril >= 0 && carril <= 3) {
    int ahora = millis();
    int transcurridoMs = max(0, ahora - silverInicioMs);
    silverTeclaActiva[carril] = true;
    int dirVisual = obtenerDireccionEfectivaSilver(carril);

    if (totalNotasSilver > 0) {
      float yRecCarril = obtenerYReceptorCarrilSilver(carrilInvertidoSilver[carril]);
      float rx = obtenerXCarrilSilver(carril);
      boolean huboImpacto = false;
      boolean impactoEncontrado = false;

      for (int i = 0; i < totalNotasSilver; i++) {
        if (!impactoEncontrado && !notaGolpeada[i] && notaDir[i] == carril) {
          float yRecNota = obtenerYReceptorCarrilSilver(notaInvertida[i]);
          if (abs(notaObjetivoMs[i] - transcurridoMs) <= 165 || abs(notaY[i] - yRecNota) <= 50) {
            notaGolpeada[i] = true;
            huboImpacto = true;
            impactoEncontrado = true;

            if (notaEsTrampa[i]) {
              silverSalud -= 0.12;
              silverGolpeTrampaHastaMs[carril] = ahora + 240;
              crearEfectoSilver(rx, yRecNota, dirVisual, ahora, true);
              if (silverSalud <= 0) {
                activarDerrotaSilver();
              }
            } else {
              silverSalud = min(1.0, silverSalud + 0.06);
              silverColorAciertoHastaMs[carril] = ahora + 240;
              crearEfectoSilver(rx, yRecNota, dirVisual, ahora, false);
              if (notaDuracionHoldMs[i] > 0) {
                notaSosteniendo[i] = true;
              }
            }
          }
        }
      }

      if (!huboImpacto) {
        silverSalud -= 0.04;
        if (silverSalud <= 0) {
          activarDerrotaSilver();
        }
      }
    }
  }
}

void mousePressedMinijuegoSilver() {
  if (!silverEcuacionActiva && !silverReproduciendoFin) {
    for (int c = 0; c < 4; c++) {
      float yRecCarril = obtenerYReceptorCarrilSilver(carrilInvertidoSilver[c]);
      float rx = obtenerXCarrilSilver(c);
      if (abs(mouseY - yRecCarril) <= 55 && abs(mouseX - rx) <= 45) {
        golpearDireccionSilver(c);
      }
    }
  }
}

void procesarTeclaEcuacionSilver() {
  int ahora = millis();
  if (keyCode == BACKSPACE) {
    if (silverEntradaEcuacion.length() > 0) {
      silverEntradaEcuacion = silverEntradaEcuacion.substring(0, silverEntradaEcuacion.length() - 1);
    }
  } else if (keyCode == ENTER || keyCode == RETURN) {
    if (silverEntradaEcuacion.length() > 0) {
      int valorIngresado = int(silverEntradaEcuacion);
      if (valorIngresado == silverEcuacionRespuestaCorrecta) {
        resolverEcuacionSilver(ahora);
      } else {
        silverEntradaEcuacion = "";
        silverEstadoEcuacionMsg = "Incorrecto, volve a poner el resultado";
      }
    }
  } else if (key >= '0' && key <= '9' && silverEntradaEcuacion.length() < 6) {
    silverEntradaEcuacion += key;
  }
}

void keyPressedMinijuegoSilver() {
  if (keyCode == ESC) {
    key = 0;
    detenerAudiosSilver();
    silverReproduciendoFin = false;
    silverVictoriaPendienteFin = false;
    minijuegoSilverActivo = false;
    resetearCaosGritosSilver();
    actualizarMusicaMenuEstilo();
    estadoActual = ESTADO_MENU;
  } else if (silverEcuacionActiva) {
    procesarTeclaEcuacionSilver();
  } else if (!silverReproduciendoFin) {
    if (key == 'd' || key == 'D') golpearDireccionSilver(0);
    else if (key == 'f' || key == 'F') golpearDireccionSilver(1);
    else if (key == 'j' || key == 'J') golpearDireccionSilver(2);
    else if (key == 'k' || key == 'K') golpearDireccionSilver(3);
  }
}

void keyReleasedMinijuegoSilver() {
  if (key == 'd' || key == 'D') silverTeclaActiva[0] = false;
  else if (key == 'f' || key == 'F') silverTeclaActiva[1] = false;
  else if (key == 'j' || key == 'J') silverTeclaActiva[2] = false;
  else if (key == 'k' || key == 'K') silverTeclaActiva[3] = false;
}
