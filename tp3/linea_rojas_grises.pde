void dibujarLineas(){
int contadorColumna = 0;
  for (int x = 400; x <= width; x += tamañoCelda) { 
    if (contadorColumna % 2 == 0) {
      stroke(230, 0, 0);
      strokeWeight(1.5);
      } 
    line(x, 0, x, height);
    
    contadorColumna++;
  }
  
   for (int y = 0; y <= height; y += tamañoCelda) {
      stroke(80);
   strokeWeight(1.5);
     line(400, y, width, y);
  }
 
}
