%   ECE401 - Perspectives in Electrical and Computer Engineering
%   Mason A. Lakis
%   Due Date November 2 2025
%   Template Code Sourced from Richard A. Messner

clear all;
close all;
figure;

%Define Function variables and calculations
%Side note: I know there are better ways to do this using for loops, I am
%new to the programming language
t = linspace(0, 0.080, 500);
R = 1000;
Vin = 100;
C1 = 0.00001;
tau1 = R * C1;
C2 = 0.000008;
tau2 = R * C2;
C3 = 0.000005;
tau3 = R * C3;
C4 = 0.000002;
tau4 = R * C4;
charge1 = Vin*(1-exp(-t./tau1));
charge2 = Vin*(1-exp(-t./tau2));
charge3 = Vin*(1-exp(-t./tau3));
charge4 = Vin*(1-exp(-t./tau4));


%plot values
plot(t,charge1);
hold on;
plot(t,charge2);
hold on;
plot(t,charge3);
hold on;
plot(t,charge4);
hold on;

%configure graph
axis([0 0.08 0 110]); 
title('Capacitor Charging');
xlabel('Time in seconds'); 
ylabel('Capacitor Voltage'); 

grid;
pause;
    