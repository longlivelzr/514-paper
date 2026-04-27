clear; close all; clc; format long;

k  = 6.22e-19;
n1 = 2000;
n2 = 2000;
n3 = 3000;

f = @(x) k*(n1 - x/2).^4 .* (n3 - 3*x/4).^3;

t0 = 0;
x0 = 0;
h  = 0.001;
N  = round(0.2/h);

t = zeros(N+1,1);
x = zeros(N+1,1);
t(1) = t0;
x(1) = x0;

for i = 1:N
    k1 = f(x(i));
    k2 = f(x(i) + 0.5*h*k1);
    k3 = f(x(i) + 0.5*h*k2);
    k4 = f(x(i) + h*k3);

    x(i+1) = x(i) + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
    t(i+1) = t(i) + h;
end

fprintf('x(0.2) = %.10f\n', x(end));

figure;
plot(t,x,'LineWidth',1.8);
grid on;
xlabel('t');
ylabel('x(t)');
title('RK4 approximation for the KOH reaction model');
exportgraphics(gcf,'q1_rk4_plot.png','Resolution',300);