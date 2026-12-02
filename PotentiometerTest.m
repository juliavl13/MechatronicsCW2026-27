clear all;close all;clc

arduinoObj = arduino(); %board connection
tic %start the stopwatch timer
while 1 %set up an always-running loop
    PotVal=readVoltage(arduinoObj, 'A0') %read from the potentiometer
    PhoVal=readVoltage(arduinoObj, 'A1') %read from the photodiode
    writePWMVoltage(arduinoObj, 'D9', 5-PhoVal) %blink the LED
    pause(0.1) %wait 0.1 second in each loop
end
