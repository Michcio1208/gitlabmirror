% Zad 1
clear all;
w=0.15;
a=-3;b=3;
xx=linspace(a,b,2001);
y=@(x) 0.5*(tanh((x+1)/w)-tanh((x-1)/w));
yy=y(xx);
N_tab1=5:41;

for i=1:numel(N_tab1)
N=N_tab1(i);
j=1:N;
x_r=linspace(a,b,N);
x_cz=0.5*((b-a).*cos((2.*j-1)*pi/(2*N))+a+b);

[wsp_r,~,mu_r]=polyfit(x_r,y(x_r),N-1);
[wsp_cz,~,mu_cz]=polyfit(x_cz,y(x_cz),N-1);
yy_r=polyval(wsp_r,xx,[],mu_r);
yy_cz=polyval(wsp_cz,xx,[],mu_cz);

blad_r(i)=max(abs(yy-yy_r));
blad_cz(i)=max(abs(yy-yy_cz));

if N==21
figure;
plot(xx,yy,'k--')
hold on;
plot(xx,yy_r,'r')
plot(x_r,y(x_r),'o')
plot(xx,yy_cz,'b')
plot(x_cz,y(x_cz),'s')
legend('oryginal','rownolegle','wezly r','czebyszew','wezly cz')
hold off;
fprintf('min dla r to %.4f\n',min(blad_r))
fprintf('min dla c to %.4f\n',min(blad_cz))
end

end

figure;
semilogy(N_tab1,blad_r,'-o',N_tab1,blad_cz,'-s')
legend('blad r','blad_cz')

%% ZAD 2
clear all;
w=0.15;
a=-3;b=3;
xx=linspace(a,b,2001);
y=@(x) 0.5*(tanh((x+1)/w)-tanh((x-1)/w));
yy=y(xx);

N_tab_2=8:4:80;


