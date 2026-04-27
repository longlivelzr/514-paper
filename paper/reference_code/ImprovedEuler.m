clear all; close all; clc; format long;


y0 = 2; tmax=2;

%plot the true solution
ytrue = @(t) (1-t).*(2-t)./(1+t);
ts = linspace(0,tmax,500);
plot(ts,ytrue(ts),'LineWidth',1.5)
hold on


%make the approximations
hs=[0.2,0.1,0.05,0.025];

%define RHS function g(t) so that the true solution is ytrue
g = @(t) -(t.^4-6*t.^3+12*t.^2-14*t+9)./(1+t).^2;

for i=1:length(hs)
    h = hs(i);

    its = tmax/h;
    y=zeros(its+1,1);
    y(1)=y0;
    th = linspace(0,tmax,its+1);
    %Implement Improved Euler's method
    for j=1:its
        fj = y(j)^2 + g(th(j));
        y(j+1) = y(j) + 0.5*h*(fj + (y(j)+h*fj)^2 + g(th(j+1)) );
    end
    
    
    plot(th,y,'LineWidth',1.5)
    hold on
    
    %calculate error
    err(i) = max( abs(ytrue(th)'-y))
end
legend('y','y^{0.2}','y^{0.1}','y^{0.05}','y^{0.025}','FontSize',12,'Location','northeast')