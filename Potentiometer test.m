clear;
close all;
clc;

arduinoObj=arduino

tic
while 1
    PotVal=readVoltage(arduinoObj,'A0')
    writePWMVoltage(arduinoObj,'D9',PotVal)
    pause(0.1)
end