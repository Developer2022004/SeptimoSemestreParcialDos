#include <WiFi.h>
#define buzzer 16
#define boton 21

bool activacion_canal = false;
const char* ssid = "Mega-2.4G-57AE";
const char* password = "RT2tXTARhB";

WiFiServer server(8888);
WiFiClient cliente;

void setup() {
  // put your setup code here, to run once:
  pinMode(boton,INPUT_PULLUP);
  pinMode(buzzer,OUTPUT);
  Serial.begin(115200);

  //Configuramos WiFi
  WiFi.begin(ssid,password);
  while(WiFi.status() != WL_CONNECTED){
    delay(1000);
    Serial.println("Conectandose....");
  }
  Serial.println("Cliente conectado");
  Serial.println(WiFi.localIP());

  //Preparamos el servidor
  server.begin();
}

void activarComunicacion(){

}

void loop() {
  // put your main code here, to run repeatedly:
  int estado_boton = digitalRead(boton);
  //Serial.println(a);
  delay(250);
  if(estado_boton){
    activacion_canal = !activacion_canal;
  }else{
    noTone(buzzer);
    // Serial.println("Sin sonido");
  }

  if(activacion_canal){
    tone(buzzer,3100);
    Serial.println("Sonido");
    delay(1000);
    noTone(buzzer);

    int g = random(0,255);
    if(!cliente || !cliente.connected()){
      cliente = server.available();
    }
    cliente.println(g);
  }
}
