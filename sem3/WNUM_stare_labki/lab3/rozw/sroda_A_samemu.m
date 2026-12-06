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

fprintf("max blad dla N=30 rownomiernego to %.4f (blad %.4e)\n",x_max_r_30,blad_r(end))
fprintf("max blad dla N=30 czebyszewa to %.4f (blad %.4e)\n",x_max_cz_30,blad_cz(end))
%% ZAD 2 
clear all
a=0;b=1;
d=0.12;
xx=linspace(0,1,2001);
y_f=@(x) 5*d*(0.2969*sqrt(x)-0.1260*x-0.3516*x.^2+0.2843*x.^3-0.1015*x.^4);
yy_f=y_f(xx);


N_tab_2=5:60;

for i=1:numel(N_tab_2)
N=N_tab_2(i);
k=1:N;
xa=linspace(0,1,N);
xb=0.5*(1-cos(((k-1)*pi)/(N-1)));
xc=((k-1)/(N-1)).^2;

ya=spline(xa,y_f(xa),xx);
yb=spline(xb,y_f(xb),xx);
yc=spline(xc,y_f(xc),xx);

blad_a(i)=max(abs(yy_f-ya));
blad_b(i)=max(abs(yy_f-yb));
blad_c(i)=max(abs(yy_f-yc));


if N==10
figure;
plot(xx,y_f(xx),'k--') 
hold on;
plot(xx,ya,'b-')
plot(xx,yb,'r-');
plot(xx,yc,'g-')
plot(xa,y_f(xa),'bo')
plot(xb,y_f(xb),'ro')
plot(xc,y_f(xc),'go')
legend('oryginal','a','b','c','wezly a','wezly b','wezly c')
xlim([0 0.05]);
hold off;
end


end

blad_ma=find(blad_a<1e-3,1);
blad_mb=find(blad_b<1e-3,1);
blad_mc=find(blad_c<1e-3,1);


figure
semilogy(N_tab_2,blad_a,'-o',N_tab_2,blad_b,'-s',N_tab_2,blad_c,'-^')
legend('blad a ','blad b','blad c')
hold off;


if isempty(blad_ma)
fprintf('dla a nie ma takiego N\n')
else 
    fprintf('Dla a takie N to %d (blad %.e)\n',N_tab_2(blad_ma),blad_a(blad_ma))
end
if isempty(blad_mb)
fprintf('dla b nie ma takiego N\n')
else 
    fprintf('Dla b takie N to %d (blad %.4e)\n',N_tab_2(blad_mb),blad_b(blad_mb))
end
if isempty(blad_mc)
fprintf('dla c nie ma takiego N\n')
else 
    fprintf('Dla c takie N to %d (blad %.4e)\n',N_tab_2(blad_mc),blad_c(blad_mc))
end

%% ZAD3
clear all
a=0;b=1;
d=0.12;
xx=linspace(0,1,2001);
y_f=@(x) 5*d*(0.2969*sqrt(x)-0.1260*x-0.3516*x.^2+0.2843*x.^3-0.1015*x.^4);
yy_f=y_f(xx);

M=40;
k=1:M;
xm=((k-1)/(M-1));
ym=y_f(xm)+0.004*sin(53*k.^2);
n_tab=1:16;

for i=1:numel(n_tab)
    n=n_tab(i);
[wsp,~,mu]=polyfit(xm,ym,n);
yy_apr=polyval(wsp,xx,[],mu);
yy_k=polyval(wsp,xm,[],mu);
blad_y(i)=max(abs(yy_f-yy_apr));
blad_dane(i)=sqrt((mean((ym-yy_k).^2)));
end

yy_spl=spline(xm,ym,xx);
blad_spl=max(abs(yy_f-yy_spl));

figure;
semilogy(n_tab,blad_y,'-o',n_tab,blad_dane,'-s')
hold on;
plot([1 16],[blad_spl,blad_spl])
legend('blad funkcji','blad danych')