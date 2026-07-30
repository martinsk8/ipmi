
PImage photo;
float tamañoCelda = 15;

void setup() {
  size(800, 400);
  background(228,232,12);
  
  photo=loadImage("29.png");
}
  
  void draw() {
    pushMatrix();
    translate(200,200);
    image(photo,-200,-200,400,400);
    popMatrix();
    
    dibujarCuadrados(400,100,15);
 
        if (mousePressed == true){
    background(random(0,250));
     } else if (keyPressed==true){
          background(228,232,12);
     }
       
       rotate(PI/300);
       dibujarLineas();
    }
  
