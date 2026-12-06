%% zadanie 1
clear all
a=0;b=1;
d=0.12;
xx=linspace(0,1,2001);
y_f=@(x) 5*d*(0.2969*sqrt(x)-0.1260*x-0.3516*x.^2+0.2843*x.^3-0.1015*x.^4);
yy_f=y_f(xx);
N_tab=4:30;


for i=1:numel(N_tab)
N=N_tab(i);
%rownodlegle
x_r=linspace(a,b,N);
%wsp_r=polyfit(x_r,y_f(x_r),N-1);
[wsp_r, ~, mu_r] = polyfit(x_r, y_f(x_r), N-1);
yy_r=polyval(wsp_r,xx,[],mu_r);
[blad_r(i),idx_r]=max(abs(yy_f-yy_r));

%czebyszew
j=1:N;
x_cz=((b-a).*cos((2.*j-1).*pi/(2.*N))+a+b)/2;
[wsp_cz, ~, mu_cz] = polyfit(x_cz, y_f(x_cz), N-1);
yy_cz=polyval(wsp_cz,xx,[],mu_cz);
[blad_cz(i),idx_cz]=max(abs(yy_f-yy_cz));

if N==12
figure
plot(xx,y_f(xx),'k-')
hold on;
plot(xx,yy_r,'r--')
plot(x_r,y_f(x_r),'bo')
plot(xx,-y_f(xx),'k-')
plot(xx,-yy_r,'r--')
plot(x_r,-y_f(x_r),'bo')
legend('oryginal','interpolacja','wezly')
grid on; axis equal;title("rozklad rownomierny")
hold off 

figure
plot(xx,y_f(xx),'k-')
hold on;
plot(xx,yy_cz,'r--')
plot(x_cz,y_f(x_cz),'bo')
plot(xx,-y_f(xx),'k-')
plot(xx,-yy_cz,'r--')
plot(x_cz,-y_f(x_cz),'bo')
legend('oryginal','interpolacja','wezly')
grid on; axis equal;title("rozklad czebyszewa")
hold off 


end

if N==30
x_max_r_30=xx(idx_r);
x_max_cz_30=xx(idx_cz);

end

end

figure
semilogy(N_tab,blad_r,'-o',N_tab,blad_cz,'-s')
legend('rownomierny','czebyszew')

printf("max blad dla N=30 rownomiernego to %.4f (blad %e)",x_max_r_30,x_max_r_30)