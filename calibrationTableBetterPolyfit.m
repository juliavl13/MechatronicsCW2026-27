close all;
clear;
clc;

trueValues = [2 4 6 8 10 15 20 25 30 40 50 75 100 120 130 140 150 160 170]';
meanValues = [2.88 4.75 7.14 9.09 11.12 15.96 20.74 25.56 30.50 40.40 50.22 75.18 92.16 119.37 129.25 139.23 133.20 116.51 145.32]';

T = table(trueValues, meanValues, 'VariableNames', {'Distance_cm', 'SensorOutput_cm'})

idealOutput = trueValues;

idx = trueValues <= 140 & trueValues ~=100;                       
p = polyfit(trueValues(idx), meanValues(idx), 1);
m = p(1);
c = p(2);
fitOutput = polyval(p, trueValues(idx));

figure
plot(trueValues, meanValues, "o-",  "LineWidth", 1.5)
hold on
plot(trueValues, idealOutput, "--", "LineWidth", 1.5)
plot(trueValues(idx),fitOutput, "-", "LineWidth", 1)
hold off

xlabel("Distance (cm)", "FontSize", 16)
ylabel("Sensor Output (cm)", "FontSize", 16)
legend("Measured", "Ideal (output = distance)", ...
    sprintf("Linear Fit 0-140cm (y = %.3fx + %.2f)", m, c), ...
    "Location", "best", "FontSize", 13)
grid on
axis equal
