#include <WiFi.h>
#include <WiFiUdp.h>
#include <HTTPClient.h>
#include <Arduino.h>
#include <AsyncTCP.h>
#include <ESPAsyncWebServer.h>

AsyncWebServer server(8080);

const char* PARAM_INPUT_1 = "input1";
const char* PARAM_INPUT_2 = "input2";
const char index_html[] PROGMEM = "l";

void notFound(AsyncWebServerRequest *request) {
  request->send(404, "text/plain", "Not found");
}

#define LEDPIN 15
#define LEDPIN_2 16
#define BUTTON_PIN 21 
#define magn_cap_h 12
#define magn_cap_l 13
const char* ssid = "ZTE_10061D";
const char* password = "2105732725";
const int udpPort = 12345;
const char* serverAddress = "192.168.1.100"; // Change this to your Node.js server IP address
const int serverPort = 3000; // Change this to your Node.js server port
const unsigned long longPressDuration = 3000; // Duration in milliseconds for a long button press
static bool UDPBroadcasting = false;
WiFiUDP udp;
int currentState;
int lastState = HIGH;
void setup() {
  pinMode(LEDPIN, OUTPUT);
  pinMode(LEDPIN_2, OUTPUT);
  Serial.begin(115200);
  pinMode(BUTTON_PIN, INPUT_PULLUP);
  pinMode(magn_cap_h, INPUT_PULLUP);
  pinMode(magn_cap_l, INPUT_PULLDOWN);

  WiFi.mode(WIFI_STA);
  WiFi.begin(ssid, password);
  Serial.print("Connecting to WiFi");
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("WiFi connected");

  // Initialize UDP
  udp.begin(udpPort);
  server.on("/", HTTP_GET, [](AsyncWebServerRequest *request){
    request->send_P(200, "text/html", index_html);
  });

  // Send a GET request to <ESP_IP>/get?input1=<inputMessage>
  server.on("/get", HTTP_GET, [] (AsyncWebServerRequest *request) {
    String inputMessage;
    String inputParam;
    // GET input1 value on <ESP_IP>/get?input1=<inputMessage>
    if (request->hasParam(PARAM_INPUT_1)) {
      inputMessage = request->getParam(PARAM_INPUT_1)->value();
      inputParam = PARAM_INPUT_1;
    }
     else if (request->hasParam(PARAM_INPUT_2)) {
      inputMessage = request->getParam(PARAM_INPUT_1)->value();
      inputParam = PARAM_INPUT_2;
    }
    else {
      inputMessage = "No message sent";
      inputParam = "none";
    }
    int cap_h=digitalRead(magn_cap_h);
    int cap_l=digitalRead(magn_cap_l);
    if(inputMessage=="onn_1" && cap_h==HIGH){
    digitalWrite(LEDPIN, HIGH); 
    }
    else if(inputMessage=="off_1"){
      digitalWrite(LEDPIN, LOW);
    }
     else if(inputMessage=="onn_2" && cap_l==HIGH ){
      digitalWrite(LEDPIN_2, HIGH);
    }
    else if (inputMessage=="off_2"){
      digitalWrite(LEDPIN_2, LOW);
    }
    Serial.println(inputMessage);
    request->send(200, "text/html", "HTTP GET request sent to your ESP on input field (" 
                                     + inputParam + ") with value: " + inputMessage +
                                     "<br><a href=\"/\">Return to Home Page</a>");
  });
  server.onNotFound(notFound);
  server.begin();
}

void loop() {
  checkButtonPress(); // Check if the button is pressed
  //handleClient(); // Handle incoming HTTP requests
  if (UDPBroadcasting) {
          startUDPBroadcast();
        }
        int cap_h=digitalRead(magn_cap_h);
        if(cap_h==LOW){
          digitalWrite(LEDPIN, LOW); 
     }

}

void checkButtonPress() {
   currentState= digitalRead(BUTTON_PIN);
   if(lastState == LOW && currentState == HIGH){ // Button pressed
      Serial.println("Button pressed");
        if (!UDPBroadcasting) {
          startUDPBroadcast();
        } else {
          stopUDPBroadcast();
        }
    }
    lastState = currentState;
}

// void handleClient() {
//   WiFiClient client = server.available(); // Check for incoming client connections
//   if (client) {
//     String request = client.readStringUntil('\r'); // Read the client's request
//     if (request.indexOf("/stopBroadcast") != -1) { // Check if the request is to stop UDP broadcasting
//       if (UDPBroadcasting) {
//         stopUDPBroadcast();
//         client.println("UDP broadcasting stopped");
//       } else {
//         client.println("UDP broadcasting not started");
//       }
//     }
//     client.flush(); // Clear the client buffer
//     client.stop(); // Close the connection
//   }
// }

void startUDPBroadcast() {
  UDPBroadcasting = true;
  udp.beginPacket("255.255.255.255", udpPort);
  udp.print("ESP32 garage");
  Serial.println("UDP responder start");
  udp.endPacket();
}

void stopUDPBroadcast() {
  UDPBroadcasting = false;
  Serial.println("UDP responder stopped");

  // // Send HTTP request to stop UDP broadcasting to the Node.js server
  // HTTPClient http;
  // http.begin("http://" + String(serverAddress) + ":" + String(serverPort) + "/stopBroadcast");
  // int httpResponseCode = http.GET();
  // if (httpResponseCode == 200) {
  //   Serial.println("HTTP request to stop UDP broadcasting sent successfully");
  // } else {
  //   Serial.println("Error sending HTTP request to stop UDP broadcasting");
  // }
  // http.end();
}
