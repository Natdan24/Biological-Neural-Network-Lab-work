% dI/dt=(w*rpre-I)/tau
% rpost=F(I)

w=[1 2 3 2 1]; % synaptic weights for 5 input neurons
tau=1; % time constant

dt=0.1;

T=10; % simulation time
n=round(T/dt); % number of simulated values
t=(0:n-1)*dt;
I=0; % initial value for synaptic input current

rpost=zeros(n,1); % output firing rate

% input firing rates
rpre=ones(n,size(w,2))*sum(w)/size(w,2);
rpre(round(n/2):end,:)=repmat(w,round(n/2)+1,1);

for i=1:n
    %dIdt=(sum(w.*rpre)-I)/tau;    
    dIdt=(w*rpre(i,:)'-I)/tau; % differential equation
    rpost(i)=max(I,0); % nonlinear function
    I=I+dIdt*dt; % numerical intergation, Euler-1-step method
end

plot(t,rpost,'LineWidth',2)

