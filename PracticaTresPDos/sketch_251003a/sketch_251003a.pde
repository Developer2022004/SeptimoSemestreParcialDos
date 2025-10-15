import processing.serial.*;

Serial puerto;

String dato = "";
ArrayList<Float> datos = new ArrayList<Float>();

void setup(){
  size(600,400);
  puerto = new Serial(this,"COM11",115200);
}

void draw(){
  int ancho = 50;
  int espacio = 50;
  int base = 300;
  int x = 70;
  
  background(255);
  //Lineas de referencia
  stroke(255,0,0);
  line(45,300,width - 20,base);
  line(45,30,45,300);
  //
  //graficas
  strokeWeight(10);
  for(int i = 0; i < datos.size(); i++){
    float altura = datos.get(i);
    
    //Grafico de Barras que cambia de color
    if(altura > 100){
      stroke(255,0,0);
      fill(255,0,0);
    }else{
      stroke(random(255),random(255),random(255));
      fill(random(255),random(255),random(255));
    }
    rect(x,base - altura,ancho,altura); //Grafico de barras
    
    //Grafico de puntos
    //stroke(0);
    //float y = 300 - altura;
    //point(x,y);
    //textSize(14);
    //fill(200);
    //text(altura,x + ancho/2,base - altura - 10);
    
    //Actualizamos la ubicacion de X en la cuadricula acorde al ancho y espacio
    x += ancho + espacio;
  } 
}

void serialEvent(Serial puerto){
  dato = puerto.readStringUntil('\n');
  if(dato != null){
    dato = trim(dato);
    print(dato);
    //datos.add(float(dato) * 10);
    datos.add(float(dato));
    
    if(datos.size() > 5){
      datos.remove(0);
    }
  }
}
