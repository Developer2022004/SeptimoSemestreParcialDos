
int valor = 50;
int valor2 = 100;
int valor3 = 250;
int valor4 = 260;

int ancho = 50;
int espacio = 50;
int base = 300;
int x = 70;

ArrayList<Float> datos = new ArrayList<Float>();

void setup(){
  size(600,400);
  datos.add(50.0);
  datos.add(150.0);
  datos.add(250.0);
  datos.add(80.0);
  datos.add(10.0);
}

void draw(){
  background(255);
  //Lineas de referencia
  stroke(255,0,0);
  line(45,300,width - 20,base);
  line(45,30,45,300);
  ////Fin Grafica
  textSize(24);
  fill(180);
  text(valor2,120,200 - 10);
  stroke(180);
  rect(120,200,50,valor2);
  //Fin grafica
  textSize(24);
  fill(80,120,0);
  text(valor3,200,50 - 10);
  stroke(130);
  rect(200,50,50,valor3);
  //Fin Grafica
  textSize(24);
  fill(0);
  text(valor4,280,30);
  stroke(0);
  rect(280,40,50,valor4);
  ////Fin Grafica
}
