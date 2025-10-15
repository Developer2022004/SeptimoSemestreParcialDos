import processing.serial.*;

Serial puerto;
String dato = "";
String t ="",h ="",tf ="";
int tope_lista = 30;

float temperaturaC = 0.0;
float temperaturaF = 0.0;
float humedad_f = 0.0;

ArrayList<Float> humedad = new ArrayList<Float>();
ArrayList<Float> temperatura = new ArrayList<Float>();
ArrayList<Float> temperatura_f = new ArrayList<Float>();

void setup(){
  size(800,700);
  print(puerto.list());
  puerto = new Serial(this,"COM9",115200);
  puerto.bufferUntil('\n');
}

void draw(){
  background(255,255,255);
  //Pintamos de color las lineas rectas y de graficas
  stroke(255,0,0);
  fill(0);
  textSize(34);
  text("Temperaturas y Humedad",(width/4) + 40,50);
  textSize(24);
  
  //Temperatura en centigrados
  text("Temperatura C:",(width/5) - 75,150);
  text(temperaturaC,(width/3) - 25,150);
  line(20,150,780,150);
  line(20,300,780,300);
  
  //Temperatura en Farenheight
  text("Temperatura F:",(width/5) - 75,325);
  text(temperaturaF,(width/3) - 25,325);
  line(20,325,780,325);
  line(20,475,780,475);
  
  //Humedad
  text("Humedad:",(width/5) - 75,500);
  text(humedad_f,(width/4) - 10,500);
  line(20,500,780,500);
  line(20,650,780,650);
  
  //line(20,20,200,300);
  if(temperatura.size() > 1){
    noFill(); //Para no rellenar las graficas
    //Grafica de temperatura en C
    beginShape();
      for(int i = 0; i < temperatura.size();i++){
        float t = temperatura.get(i);
        float y = map(t,0,50,300,150);
        float x = map(i,0,tope_lista,20,480);
        vertex(x,y);
        temperaturaC = t;
      }
    endShape();
    //Grafica de temperatura en F.
    beginShape();
      for(int i = 0; i < temperatura_f.size();i++){
        float f = temperatura_f.get(i);
        float y = map(f,0,120,475,325);
        float x = map(i,0,tope_lista,20,480);
        vertex(x,y);
        temperaturaF = f;
      }
    endShape();
    //Grafica de humedad
    beginShape();
      for(int i = 0; i < humedad.size();i++){
        float h = humedad.get(i);
        float y = map(h,0,120,650,500);
        float x = map(i,0,tope_lista,20,480);
        vertex(x,y);
        humedad_f = h;
      }
    endShape();
  }
  /*
  for(int x = 0; x < tope_lista; x++){
    fill(0);
    textSize(34);
    text(temperatura.get(x),200,100 + (x + 50));
  }
  */
  //text("Temperatura: ",20,50);
  //text(t,20,70);
  //text("Humedad: ",140,50);
  //text(h,140,70);
  //text("Temperatura F: ",220,50);
  //text(tf,220,70);
}

void serialEvent(Serial puerto){
  dato = puerto.readStringUntil('\n');
  if(dato != null){
    dato = trim(dato);
    println(dato);
    //Buscamos el caracter y partimos la cadena
    String []val = dato.split("-");
    h = val[0];
    t = val[1];
    tf = val[2];
    
    humedad.add(float(h));
    temperatura.add(float(t));
    temperatura_f.add(float(tf));
    
    if(humedad.size() > tope_lista){
      humedad.remove(0);
      temperatura.remove(0);
      temperatura_f.remove(0);
    }
  }
}
