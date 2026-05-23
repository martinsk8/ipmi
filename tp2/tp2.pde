PImage fondo;
PImage imgInicio;
PImage start;
PImage cristiano;
PImage margaro;
PImage mora;
PImage bicho;
PImage camilo;
float y1, y2;
float vel=1;
int pantalla = 0;

float cristianoY;
float izqX;
float derX;
int espera;
boolean pausa;

float margaroY;
float izqX2;
float derX2;
int espera2;
boolean pausa2;

float moraY;
float izqX3;
float derX3;
int espera3;
boolean pausa3;

float bichoY;
float izqX4;
float derX4;
int espera4;
boolean pausa4;

float camiloY;
float izqX5;
float derX5;
int espera5;
boolean pausa5;

float respiracion=0;
float respVel=0.05;

void setup () {
  size(640, 480);
  fondo=loadImage("fondo.jpg");
  fondo.resize(width, height);
  y1=0;
  y2=-height;

  imgInicio=loadImage("imgInicio.png");
  imgInicio.resize(300, 200);
  start=loadImage("start.png");
  start.resize(200, 70);

  cristiano=loadImage("cristiano.png");
  cristiano.resize(150, 0);

  cristianoY=-150;
  izqX=-270;
  derX=640;
  espera=0;
  pausa=false;

  margaro=loadImage("margaro.png");
  margaro.resize(150, 0);

  margaroY=-150;
  izqX2=-270;
  derX2=640;
  espera2=0;
  pausa2=false;

  mora=loadImage("mora.png");
  mora.resize(150, 0);

  moraY=-150;
  izqX3=-270;
  derX3=640;
  espera3=0;
  pausa3=false;

  bicho=loadImage("bicho.png");
  bicho.resize(150, 0);

  bichoY=-150;
  izqX4=-270;
  derX4=640;
  espera4=0;
  pausa4=false;

  camilo=loadImage("camilo.png");
  camilo.resize(150, 0);

  camiloY=-150;
  izqX5=-270;
  derX5=640;
  espera5=0;
  pausa5=false;
}

void draw() {

  //fondo
  y1+=vel;
  y2+=vel;

  if (y1 >=height) y1 = y2 -height;
  if (y2 >=height) y2 = y1 -height;

  image(fondo, 0, y1);
  image(fondo, 0, y2);

  //pantalla de inicio
  if (pantalla==0) {
    image(imgInicio, 170, 140);
    image(start, 220, 310);
  }

  //PRIMERA PANTALLA
  if (pantalla==1) {
    if (pausa==false) {
      if (cristianoY < 20) cristianoY += 4;
      if (izqX<30)izqX +=5;
      if (derX>340)derX -=5;

      if (cristianoY >= 20 && izqX >=30 && derX <= 340) {
        pausa=true;
        espera =0;
      }
    } else {
      espera++;
      if (espera > 600) {
        cristianoY -= 4;
        izqX -= 5;
        derX += 5;

        if (cristianoY < -150 && izqX < -270 && derX > 640) {
          pantalla= 2;
          pausa= false;
          espera= 0;
          cristianoY = -150;
          izqX= -270;
          derX =640;
        }
      }
    }
    image(cristiano, width/2 - cristiano.width/2, cristianoY);

    fill(255, 255, 255, 128);
    rect(izqX, 220, 270, 220);
    rect(derX, 220, 270, 220);

    fill(0);
    textSize(16);
    textAlign(LEFT, TOP);
    text("Margarita Siempre Viva es una de las bandas más representativas y queridas del panorama del rock independiente e indie en Colombia. Originarios de Bello (Antioquia), en el norte del Valle de Aburrá, se han consolidado como el fenómeno de la melancolía juvenil gracias a sus sonidos nostálgicos y letras profundas.", izqX +10, 230, 250, 210);
    text("Cristian Sánchez Cristiano Es la voz principal y el frente visual de la banda. Su estilo vocal es uno de los sellos de identidad de Margarita: una voz profunda, a menudo arrastrada y cargada de una fuerte carga emocional y melancólica, muy en la línea del post-punk.", derX + 10, 230, 250, 210);
  }
  // SEGUNDA PANTALLA
  if (pantalla ==2) {
    if (pausa2==false) {
      if (margaroY < 20 ) margaroY += 4;
      if (izqX2 < 30) izqX2 += 5;
      if (derX2 > 340) derX2 -= 5;

      if (margaroY >= 20 && izqX2 >= 30 && derX2 <= 340) {
        pausa2 = true;
        espera2=0;
      }
    } else {
      espera2++;
      if (espera2 > 600) {
        margaroY -= 4;
        izqX2 -= 5;
        derX2 += 5;

        if (margaroY < -150 && izqX2 < -270 && derX2 > 640) {
          pantalla = 3;
          pausa2= false;
          espera2 = 0;
          margaroY= -150;
          izqX2= -270;
          derX2= 640;
        }
      }
    }

    image(margaro, width/2 - margaro.width/2, margaroY);

    fill(255, 255, 255, 128);
    rect(izqX2, 220, 270, 220);
    rect(derX2, 220, 270, 220);

    fill(0);
    textSize(16);
    textAlign(LEFT, TOP);
    text("El proyecto comenzó a gestarse entre 2015 y 2016. Una de las anécdotas más curiosas de su origen es que Cristian (vocalista) y Mateo (guitarrista) no se llevaban bien en la época escolar; sin embargo, tras reconciliarse, decidieron dejar atrás las diferencias y hacer música juntos.", izqX2 + 10, 230, 250, 210);
    text("Mateo Vanegas Margaro Es el guitarrista principal, compositor y segunda voz. Se le considera el núcleo conceptual e intelectual detrás de las letras y la identidad visual de la agrupación.", derX2 + 10, 230, 250, 210);
  }
  //TERCERA PANTALLA

  if (pantalla== 3) {
    if (pausa3 == false) {
      if (moraY < 20) moraY += 4;
      if (izqX3 < 30) izqX3 += 5;
      if (derX3 > 340) derX3 -= 5;

      if (moraY >= 20 && izqX3 >= 30 && derX3 <= 340) {
        pausa3 = true;
        espera3 = 0;
      }
    } else {
      espera3++;
      if (espera3 > 600) {
        moraY -= 4;
        izqX3 -= 5;
        derX3 += 5;

        if ( moraY < -150 && izqX3 < -270 && derX3 > 640) {
          pantalla = 4;
          pausa3 = false;
          espera3= 0;
          moraY = -150;
          izqX3 = -270;
          derX3 = 640;
        }
      }
    }

    image(mora, width/2 - mora.width/2, moraY);

    fill( 255, 255, 255, 128);
    rect(izqX3, 220, 270, 220);
    rect(derX3, 220, 270, 220);
    
    fill(0);
    textSize(16);
    textAlign(LEFT,TOP);
    text(" Margarita Siempre Viva se mueve en una amalgama de géneros alternativos, logrando un sonido inconfundible con tintes de:Post-punk y ShoegazeIndie rock y producción Lo-Fi baja fidelidad, que evoca intimidad y nostalgia  Letras sombrías, atmosféricas y cotidianas que conectan directamente con la juventud actual. ", izqX3 + 10, 230,250,210);
    text("lejandro Pérez Mora Es el encargado de las atmósferas, los sintetizadores, los teclados y la segunda guitarra.", derX3 + 10,230,250,210);
  }
// CUARTA PANTALLA
  if (pantalla== 4) {
    if (pausa4 == false){
      if (bichoY < 20) bichoY += 4;
      if (izqX4 < 30) izqX4 += 5;
      if (derX4 > 340) derX4 -= 5;
      
      if ( bichoY >= 20 && izqX4 >= 30 && derX4 <= 340) {
        pausa4 = true;
        espera4 = 0;
      }
    } else {
      espera4++;
      if (espera4 > 600) {
        bichoY -= 4;
        izqX4 -= 5;
        derX4 += 5;
        
        if (bichoY < -150 && izqX4 < -270 && derX4 > 640) {
          pantalla= 5;
          pausa4 = false;
          espera4 = 0;
          bichoY= -150;
          izqX4 = -270;
          derX4 = 640;
        }
      }
    }
    
  image(bicho, width/2 - bicho.width/2, bichoY);
  
  fill(255, 255, 255, 128);
  rect(izqX4, 220, 270, 220);
  rect(derX4, 220, 270, 220);
  
  fill(0);
  textSize(16);
  textAlign(LEFT,TOP);
  text("Desde que lanzaron su álbum debut de manera orgánica a internet en 2017, la banda ha experimentado un ascenso meteórico dentro de la escena alternativa colombiana:Discografía Clave:La Luz Que Dejaste Regar LP debut Letanías del Jardín LP EP's destacados como Habitación de Flagelos en C, Primavera Febril y Lentas Nubes de Fuego.",izqX4 + 10, 230, 250, 210);
  text("Daniel Velásquez Bicho Es el bajista de la banda y una pieza fundamental en el engranaje de su producción independiente.", derX4 + 10, 230, 250, 210);
 }
  
 // QUINTA PANTALLA
 
 if (pantalla== 5) {
   if(pausa5 == false) {
     if (camiloY < 20) camiloY += 4;
     if (izqX5 < 30) izqX5 += 5;
     if(derX5 > 340) derX5 -= 5;
     
     if(camiloY >= 20 && izqX5 >= 30 && derX5 <= 340) {
       pausa5 = true;
       espera5 = 0;
     }
   } else {
     espera5++;
     if ( espera5 > 600) {
       camiloY -= 4;
       izqX5 -= 5;
       derX5 += 5;
       
       if (camiloY < -150 && izqX5 < -270 && derX5 > 640) {
         pantalla = 6;
         pausa5 = false;
         espera5 = 0;
         camiloY = -150;
         izqX5= -270;
         derX5= 640;
       }
     }
   }
   image( camilo, width/2 - camilo.width/2, camiloY);
   
   fill(255,255, 255, 128);
   rect(izqX5, 220, 270, 220);
   rect(derX5,220, 270, 220);
   
   fill(0);
   textSize(16);
   textAlign(LEFT,TOP);
   text("Fieles a su nombre, la banda suele interactuar de forma muy cercana con su público y uno de sus gestos más icónicos e identitarios en los conciertos en vivo es regalar margaritas a los espectadores.", izqX5 + 10, 230, 250, 210);
   text("Camilo Velásquez Bichito Es el baterista del grupo y el encargado de mantener la energía y el ritmo en cada canción.", derX5 + 10, 230, 250, 210);
 }
 
 //SEXTA PANTALLA reset 
 if (pantalla == 6) {
   respiracion += respVel;
   float pulso= (sin(respiracion) + 1) /2;
   float tam= 200 + pulso * 20;
   float alpha = 150 + pulso * 105;
   
   boolean ensimaMouse = mouseX > width/2 - tam/2 && mouseX < width/2 + tam/2 && mouseY > 200 && mouseY < 270;
   
   if( ensimaMouse == true) {
     fill (200 ,0, 0, alpha);
   } else {
     float gris = 150 + pulso * 80;
     fill(gris, gris, gris, alpha);
   }
   
   noStroke ();
   rect(width/2 - tam/2, 200, tam, 70, 8);
   
   if(ensimaMouse == true) {
     fill(180, 0, 255);
   } else {
     fill(50);
   }
   
   textSize(24);
   textAlign(CENTER,CENTER);
   text("RESET", width/2, 235);
 }
}

void mousePressed() {
  if(pantalla == 0) {
    if(mouseX > 190 && mouseX < 390 && mouseY > 310 && mouseY < 380) {
      pantalla = 1;
    }
  }
  if (pantalla ==6) {
    if (mouseX >width/2 - 110 && mouseX < width/2 + 110 && mouseY > 200 && mouseY < 270) {
       pantalla = 0;
       respiracion = 0;
    }
  }
}
  
