rng default
n=5;
w=randi(10,n,1); % weights
rpre=abs(randn(n,1)*10); % input: rates of input neurons
taus=10;
dt=0.1;

T=100;
t=0:dt:T;
I=zeros(size(t));
rpost=zeros(size(t));

I(1)=-200;

for i=1:numel(t)

    dIdt=(w'*rpre-I(i))/taus;
    rpost(i)=max(I(i),0);

    I(i+1)=I(i)+dIdt*dt;
end

plot(t,rpost)
hold on



