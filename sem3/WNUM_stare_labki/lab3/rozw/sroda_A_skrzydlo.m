%% Zad1
clear all;
d=0.12;a=0;b=1;
y=@(x) 5*d*(0.2969*sqrt(x)-0.1260*x-0.3516*x.^2+0.2843*x.^3-0.1015*x.^4);
xx=linspace(a,b,2001);
yy=y(xx);
N_tab1=4:30;

for i=1:numel(N_tab1)
N=N_tab1(i);
j=1:N;
x_r=linspace(a,b,N);
x_cz=0.5*((b-a).*cos((2.*j-1)*pi/(2*N))+a+b);
[wsp,~,mu]=polyfit(x_r,y(x_r),N-1);
yy_r=polyval(wsp,xx,[],mu);
[wsp,~,mu]=polyfit(x_cz,y(x_cz),N-1);
yy_cz=polyval(wsp,xx,[],mu);
[blad_r(i),idx_r]=max(abs(yy-yy_r));
[blad_cz(i),idx_cz]=max(abs(yy-yy_cz));

if N==12
figure;
plot(xx,yy,'k--')
hold on;
plot(x_r,y(x_r),'bo')
plot(xx,yy_r,'b')
plot(x_cz,y(x_cz),'ro')
plot(xx,yy_cz,'r')
plot(xx,-yy,'k--')
plot(x_r,-y(x_r),'bo')
plot(xx,-yy_r,'b')
plot(x_cz,-y(x_cz),'ro')
plot(xx,-yy_cz,'r')
legend('oryginal','wezly r','rownod','wezly cz','czebyszew')
title("N=12")

end
if N == 30
    x_max_eq30 = xx(idx_r);
    x_max_cz30 = xx(idx_cz);
end

end

fprintf("polozenie max err dla n=30 dla r to %.6f a dla cz %.6f \n",xx(idx_r),xx(idx_cz));

figure;
semilogy(N_tab1,blad_r,N_tab1,blad_cz)
legend("rownod",'czebyszew')

%% Zad 2
clear all;
d=0.12;a=0;b=1;
y=@(x) 5*d*(0.2969*sqrt(x)-0.1260*x-0.3516*x.^2+0.2843*x.^3-0.1015*x.^4);
xx=linspace(a,b,2001);
yy=y(xx);
N_tab2=5:60;

for i=1:numel(N_tab2)
N=N_tab2(i);
k=1:N;
xr=linspace(a,b,N);
xk=((k-1)/(N-1)).^2;
xcos=0.5*(1-cos((k-1).*pi/(N-1)));

yyr=spline(xr,y(xr),xx);
yyk=spline(xk,y(xk),xx);
yycos=spline(xcos,y(xcos),xx);

blad_r(i)=max(abs(yy-yyr));
blad_k(i)=max(abs(yy-yyk));
blad_cos(i)=max(abs(yy-yycos));

if N==10
figure;
plot(xx,yy,'k--')
hold on;
plot(xx,yyr,'b')
plot(xr,y(xr),'bo')
plot(xx,yyk,'r')
plot(xk,y(xk),'ro')
plot(xx,yycos,'g')
plot(xcos,y(xcos),'go')
plot(xx,-yy,'k--')
plot(xx,-yyr,'b')
plot(xr,-y(xr),'bo')
plot(xx,-yyk,'r')
plot(xk,-y(xk),'ro')
plot(xx,-yycos,'g')
plot(xcos,-y(xcos),'go')
legend('oryginal','wezly r','k','wezly k','cos','wezly cos','Location','best')
xlim([0 0.05])
title("N=10")
end

end

idxr=find(blad_r<1e-3,1);
idxk=find(blad_k<1e-3,1);
idxcos=find(blad_cos<1e-3,1);

if isempty(idxr)
fprintf("\ndla r nie ma takiego N\n")
else
fprintf('\ndla r takie N to %d\n',N_tab2(idxr))
end
if isempty(idxk)
fprintf("dla k nie ma takiego N\n")
else
fprintf('dla k takie N to %d\n',N_tab2(idxk))
end
if isempty(idxcos)
fprintf("dla cos nie ma takiego N\n")
else
fprintf('dla cos takie N to %d\n',N_tab2(idxcos))
end

figure;
semilogy(N_tab2,blad_r,'-o',N_tab2,blad_k,'-s',N_tab2,blad_cos,'-^')
legend("rownod","k","cos")


%% Zad3 
clear all;
d=0.12;a=0;b=1;
y=@(x) 5*d*(0.2969*sqrt(x)-0.1260*x-0.3516*x.^2+0.2843*x.^3-0.1015*x.^4);
xx=linspace(a,b,2001);
yy=y(xx);

M=40;
N_tab3=1:16;
k=1:M;
xk=(k-1)./(M-1);
yk=y(xk)+0.004.*sin(53*k.^2);

for i=1:numel(N_tab3)
N=N_tab3(i);
[wsp,~,mu]=polyfit(xk,yk,N);
yy_k=polyval(wsp,xx,[],mu);
yy_dane=polyval(wsp,xk,[],mu);
blad_k(i)=max(abs(yy-yy_k));
blad_sk(i)=mean(sqrt(yk-yy_dane));

yy_s=spline(xk,yk,xx);
blad_s(i)=max(abs(yy-yy_s));

end
[~,idx_f]=min(blad_k);
[~,idx_dane]=min(blad_sk);
fprintf('najmniejszy blad wzgledem funkcji ma N= %d\n',N_tab3(idx_f));
fprintf('najmniejszy blad wzgledem danych ma N= %d\n',N_tab3(idx_dane));

figure;
semilogy(N_tab3,blad_k,'-o',N_tab3,blad_sk,'-s')
hold on;
semilogy(N_tab3,blad_s)
legend('blad k','blad sk','spline','Location','Best')