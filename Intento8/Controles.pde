void mousePressed() {
  if (minijuegoSilverActivo) {
    mousePressedMinijuegoSilver();
    return;
  }

  if (confirmarEntradaSilver) {
    if (mouseX >= width / 2 - 160 && mouseX <= width / 2 - 30 && mouseY >= height / 2 + 20 && mouseY <= height / 2 + 65) {
      reproducirClickEstilo();
      confirmarEntradaSilver = false;
      juegoPausado = false;
      iniciarMinijuegoSilver();
    } else if (mouseX >= width / 2 + 30 && mouseX <= width / 2 + 160 && mouseY >= height / 2 + 20 && mouseY <= height / 2 + 65) {
      reproducirClickEstilo();
      confirmarEntradaSilver = false;
      juegoPausado = false;
      tiempoPausaAcumulado += (millis() - instanteInicioPausa);
      if (musicaNivel != null) musicaNivel.play();
    }
    return;
  }

  if (confirmarSalidaPrograma) {
    if (mouseX >= width / 2 - 160 && mouseX <= width / 2 - 30 && mouseY >= height / 2 + 20 && mouseY <= height / 2 + 65) {
      reproducirClickEstilo();
      confirmarSalidaPrograma = false;
    } else if (mouseX >= width / 2 + 30 && mouseX <= width / 2 + 160 && mouseY >= height / 2 + 20 && mouseY <= height / 2 + 65) {
      reproducirClickEstilo();
      exit();
    }
    return;
  }

  if (estadoActual == ESTADO_MENU) {
    clicCuadradoSecretoInicio();

    if (mouseX >= width / 2 - 120 && mouseX <= width / 2 + 120) {
      if (mouseY >= 126 && mouseY <= 158) {
        reproducirClickEstilo();
        estadoActual = ESTADO_SELECCION_NIVEL;
      }
      else if (mouseY >= 164 && mouseY <= 196) {
        reproducirClickEstilo();
        estadoActual = ESTADO_CONFIG;
      }
      else if (mouseY >= 202 && mouseY <= 234) {
        reproducirClickEstilo();
        estadoActual = ESTADO_SKINS;
      }
      else if (mouseY >= 240 && mouseY <= 272) {
        reproducirClickEstilo();
        estadoActual = ESTADO_ESTILOS;
      }
      else if (mouseY >= 278 && mouseY <= 310) {
        reproducirClickEstilo();
        estadoActual = ESTADO_RANKING;
      }
      else if (mouseY >= 316 && mouseY <= 348) {
        reproducirClickEstilo();
        estadoActual = ESTADO_LOGIN;
        inputUser = "";
        inputPass = "";
        escribiendoUser = true;
        mensajeErrorLogin = "";
      }
      else if (mouseY >= 354 && mouseY <= 386) {
        reproducirClickEstilo();
        activarModoInvitado();
        estadoActual = ESTADO_SELECCION_NIVEL;
      }
      else if (mouseY >= 392 && mouseY <= 424) {
        reproducirClickEstilo();
        exit();
      }
    }
  }
  else if (estadoActual == ESTADO_ESTILOS) {
    if (mouseX >= width / 2 - 335 && mouseX <= width / 2 - 130 && mouseY >= 180 && mouseY <= 390) {
      estiloActual = 0;
      actualizarMusicaMenuEstilo();
      reproducirClickEstilo();
    }
    else if (mouseX >= width / 2 - 102 && mouseX <= width / 2 + 103 && mouseY >= 180 && mouseY <= 390) {
      estiloActual = 1;
      actualizarMusicaMenuEstilo();
      reproducirClickEstilo();
    }
    else if (mouseX >= width / 2 + 130 && mouseX <= width / 2 + 335 && mouseY >= 180 && mouseY <= 390) {
      if (estiloNieveDesbloqueado) {
        estiloActual = 2;
        actualizarMusicaMenuEstilo();
        reproducirClickEstilo();
      } else {
        reproducirClickEstilo();
      }
    }
    if (mouseX >= width - 70 && mouseX <= width - 30 && mouseY >= 30 && mouseY <= 70) {
      reproducirClickEstilo();
      estadoActual = ESTADO_MENU;
    }
  }
  else if (estadoActual == ESTADO_LOGIN) {
    if (mouseX >= width / 2 - 150 && mouseX <= width / 2 + 150 && mouseY >= 200 && mouseY <= 245) {
      reproducirClickEstilo();
      escribiendoUser = true;
    }
    else if (mouseX >= width / 2 - 150 && mouseX <= width / 2 + 150 && mouseY >= 290 && mouseY <= 335) {
      reproducirClickEstilo();
      escribiendoUser = false;
    }
    else if (mouseX >= width / 2 - 125 && mouseX <= width / 2 - 5 && mouseY >= 340 && mouseY <= 385) {
      reproducirClickEstilo();
      if (!inputUser.equals("") && !inputPass.equals("")) {
        if (iniciarSesionBD(inputUser, inputPass)) {
          estadoActual = ESTADO_MENU;
          mensajeErrorLogin = "";
        } else {
          mensajeErrorLogin = "Usuario o contrasena incorrectos";
        }
      } else {
        mensajeErrorLogin = "Completa todos los campos";
      }
    }
    else if (mouseX >= width / 2 + 5 && mouseX <= width / 2 + 125 && mouseY >= 340 && mouseY <= 385) {
      reproducirClickEstilo();
      estadoActual = ESTADO_REGISTRO;
      inputUser = "";
      inputPass = "";
      escribiendoUser = true;
      mensajeErrorLogin = "";
    }
    if (mouseX >= width - 70 && mouseX <= width - 30 && mouseY >= 30 && mouseY <= 70) {
      reproducirClickEstilo();
      estadoActual = ESTADO_MENU;
    }
  }
  else if (estadoActual == ESTADO_REGISTRO) {
    if (mouseX >= width / 2 - 150 && mouseX <= width / 2 + 150 && mouseY >= 200 && mouseY <= 245) {
      reproducirClickEstilo();
      escribiendoUser = true;
    }
    else if (mouseX >= width / 2 - 150 && mouseX <= width / 2 + 150 && mouseY >= 290 && mouseY <= 335) {
      reproducirClickEstilo();
      escribiendoUser = false;
    }
    else if (mouseX >= width / 2 - 100 && mouseX <= width / 2 + 100 && mouseY >= 340 && mouseY <= 385) {
      reproducirClickEstilo();
      if (!inputUser.equals("") && !inputPass.equals("")) {
        String resultado = registrarUsuarioBD(inputUser, inputPass);
        if (resultado.equals("OK")) {
          estadoActual = ESTADO_MENU;
          mensajeErrorLogin = "";
        } else {
          mensajeErrorLogin = resultado;
        }
      } else {
        mensajeErrorLogin = "Completa todos los campos";
      }
    }
    if (mouseX >= width - 70 && mouseX <= width - 30 && mouseY >= 30 && mouseY <= 70) {
      reproducirClickEstilo();
      estadoActual = ESTADO_LOGIN;
    }
  }
  else if (estadoActual == ESTADO_RANKING) {
    if (rolLogueado.equals("admin") && !modoInvitado) {
      for (PuntajeFila f : filaRanking) {
        if (f.clickEn(mouseX, mouseY)) {
          reproducirClickEstilo();
          eliminarPuntajeBD(f.id);
          break;
        }
      }
    }
    if (mouseX >= width - 70 && mouseX <= width - 30 && mouseY >= 30 && mouseY <= 70) {
      reproducirClickEstilo();
      estadoActual = ESTADO_MENU;
    }
  }
  else if (estadoActual == ESTADO_SKINS) {
    if (mouseX >= 110 && mouseX <= 280 && mouseY >= 125 && mouseY <= 310) {
      reproducirClickEstilo();
      skinSeleccionada = 0;
      mensajeTiendaSkins = "";
    }
    else if (mouseX >= 315 && mouseX <= 485 && mouseY >= 125 && mouseY <= 310) {
      reproducirClickEstilo();
      skinSeleccionada = 1;
      mensajeTiendaSkins = "";
    }
    else if (mouseX >= 520 && mouseX <= 690 && mouseY >= 125 && mouseY <= 310) {
      reproducirClickEstilo();
      if (skin5Desbloqueada) {
        skinSeleccionada = 5;
        mensajeTiendaSkins = "";
      } else if (monedas >= 150) {
        monedas -= 150;
        skin5Desbloqueada = true;
        skinSeleccionada = 5;
        mensajeTiendaSkins = "";
        guardarProgresoUsuarioBD();
      } else {
        mensajeTiendaSkins = "Te faltan monedas para el Creeper (150).";
      }
    }
    else if (mouseX >= 195 && mouseX <= 385 && mouseY >= 335 && mouseY <= 530) {
      reproducirClickEstilo();
      if (skin3Desbloqueada) {
        skinSeleccionada = 3;
        mensajeTiendaSkins = "";
      } else if (monedas >= 750) {
        monedas -= 750;
        skin3Desbloqueada = true;
        skinSeleccionada = 3;
        mensajeTiendaSkins = "";
        guardarProgresoUsuarioBD();
      } else {
        mensajeTiendaSkins = "Te faltan monedas para la Mascara (750).";
      }
    }
    else if (mouseX >= 415 && mouseX <= 605 && mouseY >= 335 && mouseY <= 530) {
      reproducirClickEstilo();
      if (skin4Desbloqueada) {
        skinSeleccionada = 4;
        mensajeTiendaSkins = "";
      } else {
        mensajeTiendaSkins = "Gana el huevo de pascua para desbloquear el Gato.";
      }
    }
    if (mouseX >= width - 70 && mouseX <= width - 30 && mouseY >= 30 && mouseY <= 70) {
      reproducirClickEstilo();
      mensajeTiendaSkins = "";
      estadoActual = ESTADO_MENU;
    }
  }
  else if (estadoActual == ESTADO_CONFIG) {
    if (mouseX >= 400 && mouseX <= 650) {
      if (mouseY >= 175 && mouseY <= 225) {
        reproducirClickEstilo();
        modoTeclaSalto = (modoTeclaSalto + 1) % 3;
      }
      else if (mouseY >= 275 && mouseY <= 325) {
        reproducirClickEstilo();
        modoTeclaReinicio = (modoTeclaReinicio + 1) % 2;
      }
    }
    if (mouseX >= width - 70 && mouseX <= width - 30 && mouseY >= 30 && mouseY <= 70) {
      reproducirClickEstilo();
      estadoActual = ESTADO_MENU;
    }
  }
  else if (estadoActual == ESTADO_SELECCION_NIVEL) {
    if (mouseX >= width / 2 - 100 && mouseX <= width / 2 + 100 && mouseY >= 300 && mouseY <= 350) {
      reproducirClickEstilo();
      if (usuarioLogueado.equals("")) {
        estadoActual = ESTADO_LOGIN; 
      } else {
        reiniciarNivel();
        estadoActual = ESTADO_JUEGO;
      }
    }
    if (mouseX >= width - 70 && mouseX <= width - 30 && mouseY >= 30 && mouseY <= 70) {
      reproducirClickEstilo();
      estadoActual = ESTADO_MENU;
    }
  }
  else if (estadoActual == ESTADO_JUEGO) {
    if (!juegoPausado) {
      if ((estiloActual == 1 || esEstiloNieve()) && clicInterruptorCieloSilver()) {
        reproducirClickEstilo();
        juegoPausado = true;
        instanteInicioPausa = millis();
        if (musicaNivel != null) musicaNivel.pause();
        confirmarEntradaSilver = true;
        return;
      }
      if (mouseX >= 40 && mouseX <= 80 && mouseY >= 5 && mouseY <= 45) {
        reproducirClickEstilo();
        juegoPausado = true;
        instanteInicioPausa = millis();
        if (musicaNivel != null) musicaNivel.pause();
      }
    } else {
      if (mouseX >= width / 2 - 160 && mouseX <= width / 2 - 30 && mouseY >= height / 2 + 20 && mouseY <= height / 2 + 65) {
        reproducirClickEstilo();
        juegoPausado = false;
        tiempoPausaAcumulado += (millis() - instanteInicioPausa);
        if (musicaNivel != null) musicaNivel.play();
      }
      else if (mouseX >= width / 2 + 30 && mouseX <= width / 2 + 160 && mouseY >= height / 2 + 20 && mouseY <= height / 2 + 65) {
        reproducirClickEstilo();
        juegoPausado = false;
        estadoActual = ESTADO_MENU;
        if (musicaNivel != null) musicaNivel.pause();
        actualizarMusicaMenuEstilo();
      }
    }
  }
}

void keyPressed() {
  if (minijuegoSilverActivo) {
    keyPressedMinijuegoSilver();
    return;
  }

  if (minijuegoFNAF3Activo) {
    keyPressedMinijuegoFNAF3();
    return;
  }

  if (keyCode == ESC) {
    key = 0;
    reproducirClickEstilo();
    confirmarSalidaPrograma = !confirmarSalidaPrograma;
    return;
  }

  if (confirmarSalidaPrograma) {
    if (key == ENTER) {
      exit();
    }
    return;
  }

  if (estadoActual == ESTADO_LOGIN || estadoActual == ESTADO_REGISTRO) {
    if (key == BACKSPACE) {
      if (escribiendoUser && inputUser.length() > 0) {
        inputUser = inputUser.substring(0, inputUser.length() - 1);
      } else if (!escribiendoUser && inputPass.length() > 0) {
        inputPass = inputPass.substring(0, inputPass.length() - 1);
      }
    } else if (key == TAB) {
      escribiendoUser = !escribiendoUser;
    } else if (key >= 32 && key <= 126) {
      if (escribiendoUser && inputUser.length() < 20) {
        inputUser += key;
      } else if (!escribiendoUser && inputPass.length() < 20) {
        inputPass += key;
      }
    }
  }
  else if (estadoActual == ESTADO_JUEGO) {
    boolean reiniciaR = (modoTeclaReinicio == 0 && (key == 'r' || key == 'R'));
    boolean reiniciaEnter = (modoTeclaReinicio == 1 && key == ENTER);

    if (gameOver && (reiniciaR || reiniciaEnter)) {
      reproducirClickEstilo();
      reiniciarNivel();
    }
  }
}

void keyReleased() {
  if (minijuegoSilverActivo) {
    keyReleasedMinijuegoSilver();
    return;
  }

  if (minijuegoFNAF3Activo) {
    keyReleasedMinijuegoFNAF3();
  }
}
