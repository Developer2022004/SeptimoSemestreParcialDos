import processing.net.*;

Client cliente;

String valor = "0";
ArrayList<Float> valores = new ArrayList<Float>();

void setup(){
  size(800,400);
  try{
    cliente = new Client(this,"192.168.100.38",8888);
  
    print("Conectado a la ESP32");
  }catch(Exception error){
    println("Error en la conexion");
  }
}

void draw(){
  int ancho = 50;
  int espacio = 50;
  int base = 300;
  int x = 70;
  
  background(255);
  textSize(22);
  fill(0,0,0);
  //text(valor,width / 2,height / 2);
  
  if(cliente.available() > 0){
    String mensaje = cliente.readStringUntil('\n');
    if(mensaje != null){
      valor = mensaje;
      valores.add(float(valor));
      
      println(valor);
      if(valores.size() > 15){
        valores.remove(0);
      }
    }
  }
  
  //Lineas de referencia
  stroke(255,0,0);
  line(45,300,width - 20,base);
  line(45,30,45,300);
  //graficas
  strokeWeight(10);
  for(int i = 0; i < valores.size(); i++){
    float altura = valores.get(i);
    stroke(0);
    float y = 300 - altura;
    point(x,y);
    textSize(14);
    fill(200);
    text(altura,x + ancho/2,base - altura - 10);
    
    //Actualizamos la ubicacion de X en la cuadricula acorde al ancho y espacio
    x += ancho + espacio;
  } 
}
