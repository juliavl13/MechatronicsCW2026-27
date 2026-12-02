clear all;
close all;
clc;

arduinoObj = arduino();
ultrasonicObj=ultrasonic(arduinoObj,'D12','D11' );
distance=readDistance(ultrasonicObj);

readings = zeros(1, 50);
for i = 1:50
    readings(i) = readDistance(ultrasonicObj);
    pause(0.1);
end


M = mean(readings);
disp(M)
S = std(readings);
disp(S)

windowSize = 3; %talk in report about changing window size
smoothedMean = movmean(readings, windowSize);

figure(1)
plot(readings,'b-*','LineWidth',1.0);
hold on;
plot(smoothedMean,'g-','LineWidth',1.5);
yline(M,'r--','LineWidth',1.0);
hold off;
legend('Readings','Moving average', 'Mean');
xlabel('Reading Number');
ylabel('Distance (mm)');
ylim([min(readings),max(readings)]);
grid on
