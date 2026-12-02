class Orbe {
  PVector pos;
  PVector vel;
  float tam;
  boolean activo;
  String tipo;

  Orbe(float x, float y, String t) {
    pos = new PVector(x, y);
    vel = new PVector(-3, 0);
    tam = 20;
    activo = true;
    tipo = t;
  }

  void pegarAlBorde(float yBorde, boolean invertida) {
    if (!invertida) {
      pos.y = yBorde - (tam / 2.0);
    } else {
      pos.y = yBorde + (tam / 2.0);
    }
  }

  void mover(float factorVel) {
    pos.x += vel.x * factorVel;
  }

  void mostrar() {
    if (activo) {
      noStroke();
      if (tipo.equals("amarillo")) fill(255, 255, 0);
      else if (tipo.equals("azul")) fill(0, 150, 255);
      ellipse(pos.x, pos.y, tam, tam);
    }
  }

  boolean enRango(Jugador j) {
    float d = dist(j.pos.x + j.tam / 2, j.pos.y + j.tam / 2, pos.x, pos.y);
    return d < (tam / 2 + j.tam / 2 + 25);
  }
}

class ParedRoja {
  float x;

  ParedRoja(float xInicial) {
    this.x = xInicial;
  }

  void mostrar() {
    fill(255, 0, 0, 200);
    noStroke();
    rect(0, 50, x, 500);
  }

  boolean colisionaCon(Jugador j) {
    return j.pos.x <= this.x;
  }
}

class Plataforma {
  PVector pos;
  PVector vel;
  float ancho;
  float alto;
  boolean inversa;

  Plataforma(float x, float y, float h, boolean inv) {
    pos = new PVector(x, y);
    vel = new PVector(-3, 0);
    ancho = 80;
    alto = h;
    inversa = inv;
  }

  void mover(float factorVel) {
    pos.x += vel.x * factorVel;
  }

  void mostrar() {
    if (estiloActual == 1) {
      dibujarPlataformaMinecraft();
    } else if (esEstiloNieve()) {
      dibujarPlataformaNieve();
    } else {
      fill(100, 100, 100);
      if (inversa) rect(pos.x, pos.y, ancho, alto);
      else rect(pos.x, pos.y - alto, ancho, alto);
    }
  }

  void dibujarPlataformaMinecraft() {
    float yTop = inversa ? pos.y : pos.y - alto;
    float hBox = max(12, alto);

    noStroke();
    fill(176, 138, 86);
    rect(pos.x, yTop, ancho, hBox);

    float filaH = 12;
    int idxFila = 0;
    for (float fy = yTop; fy < yTop + hBox; fy += filaH) {
      float hActual = min(filaH, (yTop + hBox) - fy);

      if (idxFila % 2 == 0) fill(188, 150, 96);
      else fill(158, 120, 72);
      rect(pos.x, fy, ancho, hActual);

      fill(202, 165, 110);
      float xBloqueClaro = pos.x + ((idxFila * 24) % max(20, int(ancho - 20)));
      rect(xBloqueClaro, fy, min(22, (pos.x + ancho) - xBloqueClaro), hActual);

      fill(128, 94, 54);
      rect(pos.x + ancho - 8, fy, 8, hActual);

      if (idxFila > 0) {
        fill(92, 66, 36);
        rect(pos.x, fy, ancho, 3);
      }
      idxFila++;
    }

    noFill();
    stroke(82, 58, 30);
    strokeWeight(1.5);
    rect(pos.x, yTop, ancho, hBox);
    noStroke();
  }

  void dibujarPlataformaNieve() {
    float yTop = inversa ? pos.y : pos.y - alto;
    float hBox = max(12, alto);

    noStroke();
    fill(168, 206, 236);
    rect(pos.x, yTop, ancho, hBox);

    float filaH = 12;
    int idxFila = 0;
    for (float fy = yTop; fy < yTop + hBox; fy += filaH) {
      float hActual = min(filaH, (yTop + hBox) - fy);

      if (idxFila % 2 == 0) fill(198, 226, 246);
      else fill(152, 194, 228);
      rect(pos.x, fy, ancho, hActual);

      fill(236, 248, 255);
      float xReflejo = pos.x + ((idxFila * 22) % max(20, int(ancho - 20)));
      rect(xReflejo, fy, min(24, (pos.x + ancho) - xReflejo), hActual);

      fill(118, 162, 204);
      rect(pos.x + ancho - 8, fy, 8, hActual);

      if (idxFila > 0) {
        fill(134, 178, 218);
        rect(pos.x, fy, ancho, 2.5);
      }
      idxFila++;
    }

    // Capa superior de nieve blanca brillante
    fill(244, 250, 255);
    rect(pos.x, yTop, ancho, min(7, hBox));

    noFill();
    stroke(110, 158, 202);
    strokeWeight(1.5);
    rect(pos.x, yTop, ancho, hBox);
    noStroke();
  }
}

class Trampa {
  PVector pos;
  PVector vel;
  float ancho;
  float alto;
  boolean inversa;

  Trampa(float x, float y, boolean inv) {
    pos = new PVector(x, y);
    vel = new PVector(-3, 0);
    ancho = 40;
    alto = 40;
    inversa = inv;
  }

  void mover(float factorVel) {
    pos.x += vel.x * factorVel;
  }

  void mostrar() {
    if (estiloActual == 1) {
      dibujarPinchoMinecraft();
    } else if (esEstiloNieve()) {
      dibujarPinchoNieve();
    } else {
      fill(255, 50, 50);
      if (inversa) triangle(pos.x, pos.y, pos.x + (ancho / 2), pos.y + alto, pos.x + ancho, pos.y);
      else triangle(pos.x, pos.y, pos.x + (ancho / 2), pos.y - alto, pos.x + ancho, pos.y);
    }
  }

  void dibujarPinchoMinecraft() {
    float px = pos.x + ancho * 0.18;
    float wPincho = ancho * 0.64;
    float hPincho = alto;
    float yBase = pos.y;
    float dirY = inversa ? 1 : -1;

    int filas = 8;
    float hFila = hPincho / filas;

    noStroke();
    for (int i = 0; i < filas; i++) {
      float progreso = float(i + 1) / float(filas);
      float anchoFila = wPincho * (1.0 - progreso * 0.68);
      if (i == 2 || i == 5) anchoFila += wPincho * 0.10;
      if (i == 4) anchoFila = max(wPincho * 0.25, anchoFila - wPincho * 0.08);

      float xIzq = px + (wPincho - anchoFila) * 0.5;
      if (i % 2 == 0) xIzq += 1.5;
      else xIzq -= 1.5;

      float yFila;
      if (inversa) yFila = yBase + i * hFila;
      else yFila = yBase - (i + 1) * hFila;

      float mitadW = anchoFila * 0.55;
      fill(156, 128, 102);
      rect(xIzq, yFila, mitadW, hFila + 0.5);

      fill(118, 92, 74);
      rect(xIzq + mitadW, yFila, anchoFila - mitadW, hFila + 0.5);

      if (i == 2 || i == 3) {
        fill(176, 150, 122);
        rect(xIzq + 1, yFila + 1, max(3, mitadW * 0.6), max(2, hFila - 2));
      }
    }

    float yPunta = yBase + dirY * hPincho;
    fill(142, 114, 90);
    if (inversa) {
      rect(px + wPincho * 0.36, yPunta - hFila * 0.6, wPincho * 0.28, hFila * 0.6);
    } else {
      rect(px + wPincho * 0.36, yPunta, wPincho * 0.28, hFila * 0.6);
    }
  }

  void dibujarPinchoNieve() {
    float px = pos.x + ancho * 0.18;
    float wPincho = ancho * 0.64;
    float hPincho = alto;
    float yBase = pos.y;
    float dirY = inversa ? 1 : -1;

    int filas = 8;
    float hFila = hPincho / filas;

    noStroke();
    for (int i = 0; i < filas; i++) {
      float progreso = float(i + 1) / float(filas);
      float anchoFila = wPincho * (1.0 - progreso * 0.68);
      if (i == 2 || i == 5) anchoFila += wPincho * 0.10;
      if (i == 4) anchoFila = max(wPincho * 0.25, anchoFila - wPincho * 0.08);

      float xIzq = px + (wPincho - anchoFila) * 0.5;
      if (i % 2 == 0) xIzq += 1.5;
      else xIzq -= 1.5;

      float yFila;
      if (inversa) yFila = yBase + i * hFila;
      else yFila = yBase - (i + 1) * hFila;

      float mitadW = anchoFila * 0.55;
      fill(218, 238, 252);
      rect(xIzq, yFila, mitadW, hFila + 0.5);

      fill(134, 182, 224);
      rect(xIzq + mitadW, yFila, anchoFila - mitadW, hFila + 0.5);

      if (i == 2 || i == 3) {
        fill(248, 253, 255);
        rect(xIzq + 1, yFila + 1, max(3, mitadW * 0.6), max(2, hFila - 2));
      }
    }

    float yPunta = yBase + dirY * hPincho;
    fill(236, 248, 255);
    if (inversa) {
      rect(px + wPincho * 0.36, yPunta - hFila * 0.6, wPincho * 0.28, hFila * 0.6);
    } else {
      rect(px + wPincho * 0.36, yPunta, wPincho * 0.28, hFila * 0.6);
    }
  }
}

class PowerUp {
  PVector pos;
  PVector vel;
  float tam;
  boolean activo;
  String tipo;

  PowerUp(float x, float y, String t) {
    pos = new PVector(x, y);
    vel = new PVector(-3, 0);
    tam = 30;
    activo = true;
    tipo = t;
  }

  void mover(float factorVel) {
    pos.x += vel.x * factorVel;
  }

  void mostrar() {
    if (activo) {
      stroke(255);
      strokeWeight(1.5);
      if (tipo.equals("velocidad")) fill(0, 230, 255);
      else if (tipo.equals("cambioTecla")) fill(200, 0, 220);
      else if (tipo.equals("noclip")) fill(255, 0, 255);
      else if (tipo.equals("aleatorio")) fill(255, 140, 0);
      else if (tipo.equals("reducir")) fill(255, 105, 180);
      else if (tipo.equals("vidaExtra")) fill(0, 255, 100);
      ellipse(pos.x, pos.y, tam, tam);

      fill(255);
      textAlign(CENTER, CENTER);
      textSize(13);
      if (tipo.equals("velocidad")) text(">>", pos.x, pos.y - 2);
      else if (tipo.equals("cambioTecla")) text("?", pos.x, pos.y - 1);
      else if (tipo.equals("noclip")) text("NC", pos.x, pos.y - 1);
      else if (tipo.equals("aleatorio")) text("!", pos.x, pos.y - 1);
      else if (tipo.equals("reducir")) text("-", pos.x, pos.y - 1);
      else if (tipo.equals("vidaExtra")) text("+", pos.x, pos.y - 1);
    }
  }

  boolean colisionaCon(Jugador j) {
    if (!activo) return false;
    float d = dist(j.pos.x + j.tam / 2, j.pos.y + j.tam / 2, pos.x, pos.y);
    return d < (tam / 2 + j.tam / 2);
  }
}
