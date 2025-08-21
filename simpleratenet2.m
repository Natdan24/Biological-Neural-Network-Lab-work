rng default
n=5;
w=randi(10,n,1); % weights
rpre=abs(randn(n,1)*10); % input: rates of input neurons
taus=10;
dt=0.1;

T=50;
t=0:dt:T;
I1=zeros(size(t));
rpost1=zeros(size(t));
I2=zeros(size(t));
rpost2=zeros(size(t));

I1(1)=100;
I2(1)=100;

v1=-2;
v2=2;

for i=1:numel(t)
    
    if i==1
        dI1dt=(w'*rpre-I1(i))/taus;
    else
        dI1dt=(v1*rpost2(i-1)+w'*rpre-I1(i))/taus;
    end

    rpost1(i)=max(I1(i),0);
    %rpost1(i)=I1(i);

    if i==1
        dI2dt=(-I2(i))/taus;
    else
        dI2dt=(v2*rpost1(i-1)-I2(i))/taus;
    end

    rpost2(i)=max(I2(i),0);
    %rpost2(i)=I2(i);

    I1(i+1)=I1(i)+dI1dt*dt;
    I2(i+1)=I2(i)+dI2dt*dt;
end

nexttile
plot(t,rpost1,t,rpost2)
nexttile
plot(t,I1(1:end-1),t,I2(1:end-1))


