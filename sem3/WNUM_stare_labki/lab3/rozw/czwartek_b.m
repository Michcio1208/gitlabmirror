%% ZAD1
Is=1e-9;n_male=2;vt=0.0259;a=0.3;b=0.7;
y=@(u) Is*(exp(u/(n_male*vt))-1);
xx=linspace(a,b,1001);
yy=y(xx);
N_tab1=4:20;

for i=1:numel(N_tab1)
N=N_tab1(i);
j=1:N;
x_r=linspace(a,b,N);
x_cz=0.5*((b-a).*cos((2.*j-1)*pi/(2*N))+a+b);

[wsp_r,~,mu_r]=polyfit(x_r,y(x_r),N-1);
[wsp_cz,~,mu_cz]=polyfit(x_cz,y(x_cz),N-1);
yy_r=polyval(wsp_r,xx,[],mu_r);
yy_cz=polyval(wsp_cz,xx,[],mu_cz);
blad_r(i)=max(abs(yy-yy_r)./yy);
blad_cz(i)=max(abs(yy-yy_cz)./yy);

if N==12
figure;
subplot(2,1,1)
plot(xx,yy,'k--')
hold on;
plot(xx,yy_r,'r')
plot(xx,yy_cz,'b')
plot(x_r,y(x_r),'bo')
plot(x_cz,y(x_cz),'ro')
legend('oryginal','rownod','czebyszew','wezly r','wezly cz')
subplot(2,1,2)
semilogy(xx,yy,'k--')
hold on;
semilogy(xx,yy_r,'r')
semilogy(xx,yy_cz,'b')
semilogy(x_r,y(x_r),'bo')
semilogy(x_cz,y(x_cz),'ro')
legend('oryginal','rownod','czebyszew','wezly r','wezly cz')
end
end
figure;
semilogy(N_tab1,blad_r,'r',N_tab1,blad_cz,'b')
legend('rownod','czebyszew');
%% ZAD 2
Is=1e-9;n_male=2;vt=0.0259;a=0.3;b=0.7;
y=@(u) Is*(exp(u/(n_male*vt))-1);
xx=linspace(a,b,1001);
yy=y(xx);
