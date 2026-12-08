%% Zad1
clear all;
w=0.1;a=-3;b=4;
xx=linspace(a,b,2001);
y=@(x) 0.5*(tanh((x+1)/w)-tanh((x-2)/w));
yy=y(xx);
N_tab_1=5:41;

for i=1:numel(N_tab_1)
N=N_tab_1(i);
j=1:N;
x_r=linspace(a,b,N);
x_cz=0.5*((b-a).*cos((2.*j-1)*pi/(2*N))+a+b);

[wsp,~,mu]=polyfit(x_r,y(x_r),N-1);
yy_r=polyval(wsp,xx,[],mu);
[wsp,~,mu]=polyfit(x_cz,y(x_cz),N-1);
yy_cz=polyval(wsp,xx,[],mu);

blad_r(i)=max(abs(yy-yy_r));
blad_cz(i)=max(abs(yy-yy_cz));

if N==25
figure; 
plot(xx,yy,'k--')
hold on;
plot(xx,yy_r,'b')
plot(x_r,y(x_r),'bo')
plot(xx,yy_cz,'r')
plot(x_cz,y(x_cz),'ro')
legend('oryginal','rownod','wezly r','czebyszew','wezly cz')
hold off;
end
end

figure;
semilogy(N_tab_1,blad_r,'-o',N_tab_1,blad_cz,'-s')
legend('r','cz')


%% Zad2
clear all;
w=0.1;a=-3;b=4;
xx=linspace(a,b,2001);
y=@(x) 0.5*(tanh((x+1)/w)-tanh((x-2)/w));
yy=y(xx);
N_tab_2=8:4:80;

x_25=linspace(a,b,25);
yy_l=interp1(x_25,y(x_25),xx);
yy_s=spline(x_25,y(x_25),xx);
yy_p=pchip(x_25,y(x_25),xx);

fprintf("\ndla interp1 N=25 max to %.6f\n",max(yy_l));
fprintf("dla spline N=25 max to %.6f\n",max(yy_s));
fprintf("dla pchip N=25 max to %.6f\n",max(yy_p));

figure;
subplot(3,1,1)
plot(xx,yy_l)
hold on;
plot(xx,yy,'k--')
hold off;
legend('interp1','orygianl')
subplot(3,1,2)
plot(xx,yy_s)
hold on;
plot(xx,yy,'k--')
hold off;
legend('spline','orygianl')
subplot(3,1,3)
plot(xx,yy_p)
hold on;
plot(xx,yy,'k--')
hold off;
legend('pchip','orygianl')

for i=1:numel(N_tab_2)
N=N_tab_2(i);
x_n=linspace(a,b,N);

yy_l=interp1(x_n,y(x_n),xx);
yy_s=spline(x_n,y(x_n),xx);
yy_p=pchip(x_n,y(x_n),xx);

blad_l(i)=max(abs(yy-yy_l));
blad_s(i)=max(abs(yy-yy_s));
blad_p(i)=max(abs(yy-yy_p));
end

figure;
semilogy(N_tab_2,blad_l,'r',N_tab_2,blad_s,'b',N_tab_2,blad_p,'g')
legend('interp1','spline','pchip')

x_40=linspace(a,b,40);
x_1=linspace(a,b,20);
x_2=linspace(-1-0.3,-1+0.3,10);
x_3=linspace(2-0.3,2+0.3,10);
x_c=sort(unique([x_1 x_2 x_3]));
fprintf('liczba wezlow x_c to %d\n',numel(x_c));

yy_sc=spline(x_c,y(x_c),xx);
yy_pc=pchip(x_c,y(x_c),xx);

blad_sc=max(abs(yy-yy_sc));
blad_pc=max(abs(yy-yy_pc));

yy_s40=spline(x_40,y(x_40),xx);
yy_p40=pchip(x_40,y(x_40),xx);

blad_s40=max(abs(yy-yy_s40));
blad_p40=max(abs(yy-yy_p40));

fprintf('\nblad sc %.6e\n',blad_sc)
fprintf('blad pc %.6e\n',blad_pc)
fprintf('blad s40 %.6e\n',blad_s40)
fprintf('blad p40 %.6e\n',blad_p40)


%% Zad 3 
clear all;
w=0.1;a=-3;b=4;
xx=linspace(a,b,2001);
y=@(x) 0.5*(tanh((x+1)/w)-tanh((x-2)/w));
yy=y(xx);
M=200;
k=1:M;
xk=a+(b-a).*((k-1)/(M-1));
yk=y(xk)+0.05*sin(29.*k.^2);
N_tab3=2:40;

for i=1:numel(N_tab3)
N=N_tab3(i);
[wsp,~,mu]=polyfit(xk,yk,N);
yy_k=polyval(wsp,xx,[],mu);
yy_dane=polyval(wsp,xk,[],mu);

blad_k(i)=max(abs(yy-yy_k));
blad_sk(i)=sqrt(mean((yk-yy_dane).^2));

if N==4
figure;
plot(xx,yy,'k--')
hold on;
plot(xx,yy_k)
plot(xk,yk,'o')
legend('oryginal','aproks','dane')
title('N=4')
end
if N==20
figure;
plot(xx,yy,'k--')
hold on;
plot(xx,yy_k)
plot(xk,yk,'o')
legend('oryginal','aproks','dane')
title('N=16')
end

end
[~,idx]=min(blad_k);
n=N_tab3(idx);
[wsp,~,mu]=polyfit(xk,yk,n);
yy_min=polyval(wsp,xx,[],mu);
figure;
plot(xk,yk,'o')
hold on;
plot(xx,yy,'k--')
plot(xx,yy_min)
legend('orygianl','dane','best')
title('best')

figure;
semilogy(N_tab3,blad_k,N_tab3,blad_sk)
legend("blad k",'blad sk')




M_tab=[25 40 60 100 150 200 300 400];

for j=1:numel(M_tab)
m=M_tab(j);
k=1:m;


x_m=a+(b-a).*((k-1)/(m-1));
y_m=y(x_m)+0.05*sin(29.*k.^2);
[wp,~,mu]=polyfit(x_m,y_m,20);
yy_m=polyval(wp,xx,[],mu);
yy_dane_m=polyval(wp,x_m,[],mu);
blad_m(j)=max(abs(yy-yy_m));
blad_sk_m(j)=sqrt(mean((y_m-yy_dane_m).^2));

end

figure;
semilogy(M_tab,blad_m,'-o',M_tab,blad_sk_m,'-s')
legend('blad m','blad sk m')