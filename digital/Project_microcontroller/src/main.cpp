#include <driver/timer.h>
#include <esp32-hal-timer.h>

hw_timer_t * timer = NULL;
hw_timer_t * servoTimer = NULL;

const int clkPin = 5;

void IRAM_ATTR onTimer() {
  digitalWrite(clkPin, !digitalRead(clkPin));
}

void IRAM_ATTR onServoTimer() {
  // Code to execute when the servo timer triggers
}

void setup() {
  // Initialize the timer, to generate a clock signal with a period of 20 ms
  timer = timerBegin(0, 80, true); // 80 is the prescaler (80MHz clock)
  timerAttachInterrupt(timer, &onTimer, true);
  timerAlarmWrite(timer, 20000, true); // 20000 us = 20 ms
  timerAlarmEnable(timer);

  // Initialize the servo timer
  servoTimer = timerBegin(1, 80, true);
  timerAttachInterrupt(servoTimer, &onServoTimer, true);
  timerAlarmWrite(servoTimer, 2, true); // 2 us = 0.002 ms, closest to 0.00196 ms
  timerAlarmEnable(servoTimer);

  pinMode(0, OUTPUT);
  pinMode(clkPin, OUTPUT);
}

void loop() {
  // Your main code here
  digitalWrite(0, HIGH);
  delay(500);
  digitalWrite(0, LOW);
  delay(500);
}
