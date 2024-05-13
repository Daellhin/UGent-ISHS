#include <Arduino.h>
#include <driver/timer.h>
#include <esp32-hal-timer.h>

hw_timer_t* timer = NULL;

const int clkPin = 5;
const int setPin = 18;

int stepState = 0;
int count = 0;
int halver = false;

void setAdressDataBus(int data) {
  pinMode(34, 1 == ((data >> 7) & 1));
  pinMode(35, 1 == ((data >> 6) & 1));
  pinMode(32, 1 == ((data >> 5) & 1));
  pinMode(33, 1 == ((data >> 4) & 1));
  pinMode(25, 1 == ((data >> 3) & 1));
  pinMode(26, 1 == ((data >> 2) & 1));
  pinMode(27, 1 == ((data >> 1) & 1));
  pinMode(14, 1 == ((data >> 0) & 1));
}

void IRAM_ATTR onTimer() {
  digitalWrite(clkPin, !digitalRead(clkPin));
  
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
  pinMode(clkPin, OUTPUT);
  pinMode(setPin, OUTPUT);

  // position vector (7 downto 0)
  pinMode(34, OUTPUT);
  pinMode(35, OUTPUT);
  pinMode(32, OUTPUT);
  pinMode(33, OUTPUT);
  pinMode(25, OUTPUT);
  pinMode(26, OUTPUT);
  pinMode(27, OUTPUT);
  pinMode(14, OUTPUT);

  // Initialize timer: to generate a clock signal with a period of 20 ms
  timer = timerBegin(0, 80, true); // 80 as prescaler (80MHz clock)
  timerAttachInterrupt(timer, &onTimer, true);
  timerAlarmWrite(timer, 10000, true); // Half period 10000 us = 10 ms
  timerAlarmEnable(timer);
}

void loop() {
  // Your main code here

}
