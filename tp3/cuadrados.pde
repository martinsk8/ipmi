void dibujarCuadrados (int x, int y,int tamaño) {
  fill(0);
  noStroke();
   
  for ( int a= 0; a< 400; a+=40) {
    for (int i = 0; i < 100; i += 10) {
    rect(x +a + i, i, tamaño, tamaño); 
    rect(x + i,a+ i, tamaño, tamaño);
    rect(460+a + i,300+ i, tamaño, tamaño);
    for ( int c= 0; c< 220; c+=40) {
     rect(700 + i,250-c+i, tamaño, tamaño);
  }
    }
    for (int b = 0; b < 40; b += 10) {
    rect(530 - b,y+ b, tamaño, tamaño);
    }
    for (int i = 0; i < 100; i += 10) {
    rect(580 - i,y+ i, tamaño, tamaño);
    rect(700 - i,200+ i, tamaño, tamaño);
  }
  for (int i = 0; i < 140; i += 10) {
    rect(630 - i,y+ i, tamaño, tamaño);
  }
  for (int i = 0; i < 200; i += 10) {
    rect(690 - i,y+ i, tamaño, tamaño);
  }
  for (int i = 0; i < 150; i += 10) {
    rect(700 - i,150+ i, tamaño, tamaño);
  }
  
  for (int i = 0; i < 60; i += 10) {
    rect(700 - i,250+ i, tamaño, tamaño);
  }
  }
  }
