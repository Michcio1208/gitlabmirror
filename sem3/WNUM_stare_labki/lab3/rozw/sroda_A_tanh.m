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
x_21=linspace(a,b,21);
y21_s=spline(x_21,y(x_21),xx);
y21_l=interp1(x_21,y(x_21),xx);
y21_p=pchip(x_21,y(x_21),xx);

figure;
subplot(3,1,1)
plot(xx,yy,'k--')
hold on;
plot(xx,y21_s,'r')
hold off;
legend('oryginal','spline')
subplot(3,1,2)
plot(xx,yy,'k--')
hold on;
plot(xx,y21_l,'b')
hold off;
legend('oryginal','interp1')
subplot(3,1,3)
plot(xx,yy,'k--')
hold on;
plot(xx,y21_p,'g')
hold off;
legend('oryginal','pchip')

fprintf("minimalna wartosc dla spline to %.6f\n",min(y21_s))
fprintf("minimalna wartosc dla pchip to %.6f\n",min(y21_p))
fprintf("minimalna wartosc dla interp to %.6f\n",min(y21_l))

for i=1:numel(N_tab_2)
N=N_tab_2(i);
x_n=linspace(a,b,N);
y_s=spline(x_n,y(x_n),xx);
y_l=interp1(x_n,y(x_n),xx);
y_p=pchip(x_n,y(x_n),xx);

blad_s(i)=max(abs(yy-y_s));
blad_l(i)=max(abs(yy-y_l));
blad_p(i)=max(abs(yy-y_p));
end

figure;
semilogy(N_tab_2,blad_s,'-o',N_tab_2,blad_p,'-s',N_tab_2,blad_l,'-^')
legend('spline','pchip','interp1','Location','best')



x_1=linspace(a,b,20);
x_2=linspace(-1.3,-0.7,10);
x_3=linspace(0.7,1.3,10);
x_c1=[x_1 x_2 x_3];
x_c1=sort(x_c1,1,"ascend");
x_c=unique(x_c1);
x_40=linspace(a,b,40);

y_sc=spline(x_c,y(x_c),xx);
y_pc=pchip(x_c,y(x_c),xx);

blad_sc=max(abs(yy-y_sc));
blad_pc=max(abs(yy-y_pc));

y_s40=spline(x_40,y(x_40),xx);
y_p40=pchip(x_40,y(x_40),xx);

blad_s40=max(abs(yy-y_s40));
blad_p40=max(abs(yy-y_p40));

fprintf("\nblad dla xc spline to %.6f\n",blad_sc)
fprintf("blad dla xc pchip to %.6f\n",blad_pc)
fprintf("blad dla x40 spline to %.6f\n",blad_s40)
fprintf("blad dla x40 pchip to %.6f\n",blad_p40)

figure;
plot(x_c,y(x_c),'-o')
hold on;
plot(x_40,y(x_40),'-s')





%% ZAD 3
clear all;
w=0.15;
a=-3;b=3;
xx=linspace(a,b,2001);
y=@(x) 0.5*(tanh((x+1)/w)-tanh((x-1)/w));
yy=y(xx);
M=200;
k=1:M;
xk=a+(b-a).*((k-1)/(M-1));
yk=y(xk)+0.05*sin(29.*k.^2);
N_tab_3=2:40;

for i=1:numel(N_tab_3)
N=N_tab_3(i);
[wsp,~,mu]=polyfit(xk,yk,N);
yy_k=polyval(wsp,xx,[],mu);
yy_dane=polyval(wsp,xk,[],mu);
blad_k(i)=max(abs(yy-yy_k));
blad_sk(i)=sqrt(mean((yk-yy_dane).^2));

if N==4 
figure;
plot(xk,yk,'o')
hold on;
plot(xx, yy, 'k--');
plot(xx,yy_k,'r')
legend('punkty','f','aproksymacja')
title("N=",N)

fprintf("dla N=%d blad to %.6f \n",N,blad_k(i))
fprintf("dla N=%d blad sk to %.6f \n",N,blad_sk(i))
hold off;
end

if N==16
figure;
plot(xk,yk,'o')
hold on;
plot(xx, yy, 'k--');
plot(xx,yy_k,'r')
legend('punkty','f','aproksymacja')
title("N=",N)

fprintf("dla N=%d blad to %.6f \n",N,blad_k(i))
fprintf("dla N=%d blad sk to %.6f \n",N,blad_sk(i))
hold off;
end
end

figure;
semilogy(N_tab_3,blad_k,'-o',N_tab_3,blad_sk,'-s')
legend('blad','blad sk')


[~,idx]=min(blad_k);
idx_min=N_tab_3(idx);
[wsp,~,mu]=polyfit(xk,yk,idx_min);
yy_k_min=polyval(wsp,xx,[],mu);
figure;
plot(xk,yk,'o')
hold on;
plot(xx, yy, 'k--');
plot(xx,yy_k_min,'r')
legend('punkty','f','aproksymacja')
title("N=",idx_min)

fprintf("dla N=%d blad to %.6f \n",idx_min,blad_k(idx))
fprintf("dla N=%d blad sk to %.6f \n",idx_min,blad_sk(idx))

M1_tab=[20 30 50 80 120 200 300 400];

for j=1:numel(M1_tab)
M1=M1_tab(j);
k1=1:M1;
xk1=linspace(a,b,M1);
yk1=y(xk1)+0.05*sin(29.*k1.^2);
[wsp1,~,mu1]=polyfit(xk1,yk1,16);
yy_dane=polyval(wsp1,xk1,[],mu1);
yy_k1=polyval(wsp1,xx,[],mu1);
blad_k1(j)=max(abs(yy-yy_k1));
blad_sk1(j)=sqrt(mean((yk1-yy_dane).^2));
end

figure;
semilogy(M1_tab,blad_k1,'-o',M1_tab,blad_sk1,'-s')
legend('blad','blad sk')
xlabel('M')