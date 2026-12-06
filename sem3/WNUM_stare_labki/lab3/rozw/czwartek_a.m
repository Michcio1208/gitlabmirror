%% ZAD 1
clear all;
n=1.5;
Is=1e-12;
vt=0.0259;
a=0.3;b=0.7;
y=@(u) Is*(exp(u/(n*vt))-1);
xx=linspace(a,b,1001);
yy=y(xx);
N_tab1=4:20;

for i=1:numel(N_tab1)
N=N_tab1(i);
j=1:N;
x_r=linspace(a,b,N);
x_cz=0.5*((b-a).*cos(((2.*j-1)*pi)/(2*N))+a+b);

[wsp_r,~,mu_r]=polyfit(x_r,y(x_r),N-1);
[wsp_cz,~,mu_cz]=polyfit(x_cz,y(x_cz),N-1);
yy_r=polyval(wsp_r,xx,[],mu_r);
yy_cz=polyval(wsp_cz,xx,[],mu_cz);

blad_r(i)=max(abs(yy-yy_r)./yy);
blad_cz(i)=max(abs(yy-yy_cz)./yy);

if N==10
subplot(2,1,1)
semilogy(xx,yy,'k--')
hold on;
semilogy(xx,abs(yy_r));
semilogy(xx,abs(yy_cz));
semilogy(x_r,abs(y(x_r)),'o')
semilogy(x_cz,abs(y(x_cz)),'s')
legend('oryginal','rownodl','czeb','wezly rownod','wezly czeb')
hold off;

subplot(2,1,2)
plot(xx,yy,'k--')
hold on;
plot(xx,yy_r);
plot(xx,yy_cz);
plot(x_r,y(x_r),'o')
plot(x_cz,y(x_cz),'s')
legend('oryginal','rownodl','czeb','wezly rownod','wezly czeb')
hold off;
end

end

figure;
semilogy(N_tab1,blad_r,N_tab1,blad_cz)
legend('rownodl','czebyszew')

%% Zad2

N_tab2=4:20;
for i=1:numel(N_tab2)
N=N_tab2(i);
x_r2=linspace(a,b,N);
[wsp_r2,~,mu_r2]=polyfit(x_r2,log(y(x_r2)),N-1);
yy_r2=exp(polyval(wsp_r2,xx,[],mu_r2));

yc=spline(x_r2,y(x_r2),xx);
yp=pchip(x_r2,y(x_r2),xx);


blad_2c(i)=max(abs(yy-yc)./yy);
blad_ln(i)=max(abs(yy-yy_r2)./yy);
blad_2p(i)=max(abs(yy-yp)./yy);

end

blad_c_min=find(blad_2c<1e-3,1);
blad_p_min=find(blad_2p<1e-3,1);
blad_ln_min=find(blad_ln<1e-3,1);

if ~(isempty(blad_c_min))
fprintf('dla kubicznego to n to %d \n',N_tab2(blad_c_min))
else 
    fprintf('nie ma takiego dla kubicznego\n')
end
if ~(isempty(blad_p_min))
fprintf('dla pchip to n to %d\n',N_tab2(blad_p_min))
else 
    fprintf('nie ma takiego dla pchip\n')
end
if ~(isempty(blad_ln_min))
fprintf('dla ln to n to %d\n',N_tab2(blad_ln_min))
else 
    fprintf('nie ma takiego dla ln\n')
end
figure;
semilogy(N_tab2,blad_2c,'-r',N_tab2,blad_2p,'-s',N_tab2,blad_r,'k--',N_tab2,blad_ln,'-^')
    legend('kubiczny','pchip','zad1','ln')
    %% Zad 3 
clear all;
n=1.5;
Is=1e-12;
vt=0.0259;
a=0.3;b=0.7;
y=@(u) Is*(exp(u/(n*vt))-1);
xx=linspace(a,b,1001);
yy=y(xx);

M=25;

k=1:M;
xm=linspace(0.3,0.7,M);
ym=y(xm).*(1+0.03*sin(41*k.^2));
n_tab=1:8;

for i=1:numel(n_tab)
st=n_tab(i);
[wsp,~,mu]=polyfit(xm,ym,st);
yy_m=polyval(wsp,xx,[],mu);
YY_m(i, :) = yy_m;
blad(i)=max(abs(yy-yy_m)./yy);
end

[blad_min,idx_min]=min(blad);
yy_min=YY_m(idx_min,:);

p=polyfit(xm,log(ym),1); %ln(I)=p(1)*U+p(2)
n_est=1/(p(1)*vt);
Is_est=exp(p(2));
blad_Is=abs(Is-Is_est)/Is;
blad_n=abs(n-n_est)/n;

yy_b=Is_est*exp(xx/(n_est*vt));
blad_b=max(abs(yy-yy_b)./yy);

figure;
semilogy(xm,ym,'ko');
hold on;
semilogy(xx,abs(yy_min),'-r')
semilogy(xx,yy_b,'-b')
hold off;
legend('pomiary','najlepszy wiel','model z punktu b')
fprintf('Zad. 3(b): Is_est = %.4e A (blad wzgl. = %.4e)\n', Is_est, blad_Is);
fprintf('Zad. 3(b): n_est  = %.6f   (blad wzgl. = %.4e)\n', n_est, blad_n);
fprintf('Zad. 3(c): blad wzgl. najlepszego wielomianu (st. %d) = %.4e\n', n_tab(idx_min), blad_min);
fprintf('Zad. 3(c): blad wzgl. modelu z (b)                   = %.4e\n', blad_b);



