#include <Arduino.h>
#include <driver/timer.h>
#include <esp32-hal-timer.h>

hw_timer_t* timer = NULL;

const int clkPin = 22;
const int setPin = 21;
const int clkPin2 = 23;

int stepState = 0;
int count = 0;
bool halver = false;

void setAdressDataBus(int data) {
  // Serial.print("--");
  // Serial.println(data);
  digitalWrite(19, 1 == ((data >> 7) & 1));
  // Serial.print(19);
  // Serial.print("-)");
  // Serial.println((data >> 7) & 1);
  digitalWrite(18, 1 == ((data >> 6) & 1));
  // Serial.print(18);
  // Serial.print("-)");
  // Serial.println((data >> 6) & 1);
  digitalWrite(5, 1 == ((data >> 5) & 1));
  // Serial.print(5);
  // Serial.print("-)");
  // Serial.println((data >> 5) & 1);
  digitalWrite(14, 1 == ((data >> 4) & 1));
  // Serial.print(14);
  // Serial.print("-)");
  // Serial.println((data >> 4) & 1);
  digitalWrite(12, 1 == ((data >> 3) & 1));
  // Serial.print(12);
  // Serial.print("-)");
  // Serial.println((data >> 3) & 1);
  digitalWrite(4, 1 == ((data >> 2) & 1));
  // Serial.print(4);
  // Serial.print("-)");
  // Serial.println((data >> 2) & 1);
  digitalWrite(0, 1 == ((data >> 1) & 1));
  // Serial.print(0);
  // Serial.print("-)");
  // Serial.println((data >> 1) & 1);
  digitalWrite(2, 1 == ((data >> 0) & 1));
  // Serial.print(2);
  // Serial.print("-)");
  // Serial.println((data >> 0) & 1);
}

void IRAM_ATTR onTimer() {
  digitalWrite(clkPin, !digitalRead(clkPin));
  digitalWrite(clkPin2, !digitalRead(clkPin));
  halver = !halver;
  if (halver) {
    switch (stepState) {
    case 0:
      // adress + set
      setAdressDataBus(1);
      digitalWrite(setPin, HIGH);
      break;
    case 1:
      setAdressDataBus(count);
      digitalWrite(setPin, HIGH);
      count = (count + 32) % 256;
      break;
    case 2:
      // wait
      digitalWrite(setPin, LOW);
      break;
    }
    stepState = (stepState + 1) % 3;
  }
}

void setup() {
  //Serial.begin(9600);

  pinMode(clkPin, OUTPUT);
  pinMode(clkPin2, OUTPUT);
  pinMode(setPin, OUTPUT);
  pinMode(0, OUTPUT);

  // position vector (7 downto 0)
  pinMode(19, OUTPUT);
  pinMode(18, OUTPUT);
  pinMode(5, OUTPUT);
  pinMode(14, OUTPUT);
  pinMode(12, OUTPUT);
  pinMode(4, OUTPUT);
  pinMode(0, OUTPUT);
  pinMode(2, OUTPUT);

  // Initialize timer: to generate a clock signal with a period of 20 ms
  timer = timerBegin(0, 80, true); // 80 as prescaler (80MHz clock)
  timerAttachInterrupt(timer, &onTimer, true);
  timerAlarmWrite(timer, 10000, true); // Half period 10000 us = 10 ms
  timerAlarmEnable(timer);
}

void loop() {
  // Your main code here
  digitalWrite(0, HIGH);
  delay(500);
  digitalWrite(0, LOW);
  delay(500);
}
