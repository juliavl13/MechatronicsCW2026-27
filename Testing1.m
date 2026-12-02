clear 
close all
clc
a = arduino(); %establish connection with the board.
writeDigitalPin(a,'D13',0); %blink off
pause(1); %add 1 second delay
writeDigitalPin(a,'D13',1); %blink on
pause(1); %add 1 second delay
writeDigitalPin(a,'D13',0); %blink off
