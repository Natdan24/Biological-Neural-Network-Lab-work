taue=0.1;
taui=0.2;

dt=0.0001; % time step
T=20; % simulation time
n=round(T/dt); % number of simulated values
t=(0:n-1)*dt;

Iext=zeros(n,3); % constant external input to each neuron
Iext(round(2/dt):round(5/dt),2)=0.01; % short input to neuron 1
Iext(round(10/dt):round(13/dt),3)=0.01; % short input to neuron 3
%Iext(round(1/dt):round(7/dt),1)=0.01; % longer input to neuron 1
%Iext(round(1/dt):round(7/dt),2)=0.008; % longer input to neuron 2
%Iext(round(1/dt):round(7/dt),3)=0.009; % longer input to neuron 2

re=zeros(n,3); % firing rate of the 3 excitatory neurons
ri=zeros(n,1); % firing rate of the inhibitory neuron

% initial values, all excitatory neurons have the same output
Ie=[1 1 1]'*0.0083;
re(1,:)=max(Ie',0);
Ii=0.025;
ri(1,:)=max(Ii',0);

Wei=[1 1 1]; % projection to inhibitory

wie=0.5;
Wie=-[1;...
    1;...
    1]*wie;

ce=0.01; % bias term, applied to all excitatory neurons
wee=1.2;vee=0.1; % excitatory weights ... wee-1>=vee condition for short-term memory
Wee=[wee vee vee;...
    vee wee vee;...
    vee vee wee];

for i=1:n-1

    dIedt=(ce+Wee*re(i,:)'+Wie*ri(i,:)'+Iext(i,:)'-Ie)/taue; % differential equation for neuron dynamics
    Ie=Ie+dIedt*dt; % numerical intergation, Euler-1-step method
    re(i+1,:)=max(Ie',0); % nonlinear function

    dIidt=(Wei*re(i,:)'-Ii)/taui; % differential equation for neuron dynamics
    Ii=Ii+dIidt*dt; % numerical intergation, Euler-1-step method
    ri(i+1,:)=max(Ii',0); % nonlinear function

end
%
figure
subplot(2,1,1)
plot(t,Iext,'LineWidth',2)
legend('I_e_x_t1','I_e_x_t2','I_e_x_t3')
xlabel('time')
ylabel('input')
set(gca,'FontSize',16)
subplot(2,1,2)
plot(t,re,t,ri,'--','LineWidth',2)
legend('r_e1','r_e2','r_e3','r_i')
xlabel('time')
ylabel('activity')
set(gca,'FontSize',16)
%ylim([0 1.1])
figure
imagesc(imresize([re ri]',[1000 1000],"nearest"))