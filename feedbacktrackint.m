dt=0.001; % time step
T=5; % simulation time
n=round(T/dt); % number of simulated values
t=(0:n-1)*dt;
tau=0.1;

fct=0.99; % 

lag=round(0.1/dt);
% target=sin(2*pi*0.5*t);
target=ones(size(t));
target(t<1)=0;
% target=cumsum(target);
agent=zeros(size(target));
error=zeros(size(target));
dadt=0;

for i=1:n-1
    error(i)=target(i)-agent(i);
    if i>lag
        dadt=((error(i-lag)+fct*agent(i-1))-agent(i))/tau; % differential equation for dynamics
    elseif i>1
        dadt=(fct*agent(i-1)-agent(i))/tau;
    end
    agent(i+1)=agent(i)+dadt*dt; % numerical intergation, Euler-1-step method
end
figure('Position',[191   629   280   144])
plot(t,target,t,agent,'LineWidth',2)
set(gca,'FontSize',16)
%ylim([0 1.5])
xlim([t(1) t(end)])