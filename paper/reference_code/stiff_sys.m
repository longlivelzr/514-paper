clear all; close all; clc; format long;


y0 = [3;0]; tmax=3;

%plot the true solution
ytrue = @(t) [exp(-100*t)+2*exp(-t/10);
                -exp(-100*t)+exp(-t/10)];

%make the approximations
hs=[1/160,1/80,1/40,1/20,1/10];
A = [-33.4,66.6;33.3,-66.7];

for i=1:length(hs)
    h = hs(i);

    its = tmax/h;
    y=zeros(2,its+1);
    y(:,1)=y0;
    th = linspace(0,tmax,its+1);
    %Implement Euler's method
    for j=1:its
        y(:,j+1) = (eye(2)+h*A)*y(:,j) ;
    end
    
    
    figure(i)
    ts = linspace(0,tmax,900);
    plot(ts,ytrue(ts),'LineWidth',1.5)
    hold on
    plot(th,y,'LineWidth',1.5)
    hold off
    
end

figure(i+1)
ts = linspace(0,tmax,900);
plot(ts,ytrue(ts),'LineWidth',1.5)