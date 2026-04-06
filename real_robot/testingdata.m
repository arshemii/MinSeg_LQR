close all
clc

%%

ES = single(2*pi/720);
TS = 0.05;

figure(1);
plot(t_meas, 5*Voltage, 'b', t_meas, csi, 'r');