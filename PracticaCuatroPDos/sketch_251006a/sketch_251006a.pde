import processing.net.*;

Client client;

String dato = "";
//int rgb[] = {0,255,0};
ArrayList<Float> lista = new ArrayList<Float>();

void setup(){
  size(800,400);
  try{
    client = new Client(this,"192.168.100.38",8888);
  
    print("Conectado a la ESP32");
  }catch(Exception error){
    println("Error en la conexion");
  }
}

void draw(){
  int ancho = 50;
  int espacio = 80;
  int base = 300;
  int x = 20;
  
  background(255);
  textSize(22);
  fill(0,0,0);
  text("Grafica WiFi",15,35);
  
  if(client.available() > 0){
    String mensaje = client.readStringUntil('\n');
    if(mensaje != null){
      dato = mensaje.trim();
      lista.add(float(dato));
      
      println(dato);
      if(lista.size() > 15){
        lista.remove(0);
      }
      //Dividimos y extraemos los valores de la cadena
      //String dato_fragmentado[] = dato.split("-");
      //rgb[0] = int(dato_fragmentado[0]);
      //rgb[1] = int(dato_fragmentado[1]);
      //rgb[2] = int(dato_fragmentado[2]);
      
      //Liberamos la variable
      //dato = "";
    }
  }
  beginShape();
    noFill();
      for(int i = 0; i < lista.size();i++){
        float y = lista.get(i);
        stroke(255);
        fill(120,80,220);
        //Imprimimos el valor capturado del microcontrolador
        text(y,x,(base - y) - 10);
        //Construimos la grafica de barras acorde alos datos capturados
        rect(x,base - y,ancho,y);
        //Actualizamos el ultimo cambio de la grafica de barras creada
        x += espacio;
      }
  endShape();
}
