%% ZAD1
clear all;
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

N_tab2=4:20;

for i=1:numel(N_tab2)
N=N_tab2(i);
x_n=linspace(a,b,N);
[wsp,~,mu]=polyfit(x_n,log(y(x_n)),N-1);
yy_log=polyval(wsp,xx,[],mu);
yy_exp=exp(yy_log);

yy_s=spline(x_n,y(x_n),xx);
yy_p=pchip(x_n,y(x_n),xx);

blad_exp(i)=max(abs(yy-yy_exp)./yy);
blad_s(i)=max(abs(yy-yy_s)./yy);
blad_p(i)=max(abs(yy-yy_p)./yy);
end

idx_e=find(blad_exp<1e-3,1);
idx_s=find(blad_s<1e-3,1);
idx_p=find(blad_p<1e-3,1);
idx_r=find(blad_r<1e-3,1);


if isempty(idx_e)
fprintf("nie ma takiego N dla exp\n")
else
    fprintf("Dla exp to N to %d\n",N_tab2(idx_e))
end
if isempty(idx_s)
fprintf("nie ma takiego N dla spline\n")
else
    fprintf("Dla spline to N to %d\n",N_tab2(idx_s))
end
if isempty(idx_p)
fprintf("nie ma takiego N dla pchip\n")
else
    fprintf("Dla pchip to N to %d\n",N_tab2(idx_p))
end
if isempty(idx_r)
fprintf("nie ma takiego N dla zad1\n")
else
    fprintf("Dla zad1 to N to %d\n",N_tab2(idx_r))
end

figure;
semilogy(N_tab2,blad_s,'b',N_tab2,blad_p,'r',N_tab2,blad_exp,'g',N_tab2,blad_r,'b')
legend('spline','pchip','exp','wielomian z zad1')

%% ZAD3
M=25;
k=1:M;
xm=linspace(a,b,M);
ym=y(xm).*(1+0.03*sin(41*k.^2));
N_tab3=1:8;

for i=1:numel(N_tab3)
N=N_tab3(i);
[wsp,~,mu]=polyfit(xm,ym,N);
yy_k=polyval(wsp,xx,[],mu);
blad(i)=max(abs(yy-yy_k)./yy);

end
%ln(Is)=p(2)*u+p(1)
wsp_3=polyfit(xm,log(ym),1);
n_est=1/(wsp_3(1)*vt);
Is_est=exp(wsp_3(2));
blad_est_n=abs(n_male-n_est)/n_male;
blad_est_Is=abs(Is-Is_est)/Is;
yy_log_3=Is_est*exp(xx/(n_est*vt));
blad_log_3=max(abs(yy-yy_log_3)./yy);
[~,idx__best]=min(blad);

fprintf("dla najlepszego z a) czyli N=%d blad wyniosł %.6f\n",N_tab3(idx__best),blad(idx__best));
fprintf("dla modelu z b) blad wyniosł %.6f\n",blad_log_3);

[wsp_best,~,mu]=polyfit(xm,ym,N_tab3(idx__best));
yy_k_best=polyval(wsp_best,xx,[],mu);

figure;
semilogy(xm,ym,'o')
hold on;
semilogy(xx,abs(yy_k_best),'r')
semilogy(xx,yy_log_3,'b')
legend('wezly','best',' b)')