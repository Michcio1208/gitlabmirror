%% ZAD 1
clear all;
n=1.5;
Is=1e-12;
vt=0.0259;
a=0.3;b=0.7;
y=@(u) Is*(exp(u/(n*vt))-1);
N_tab1=4:20;

for i=1:numel(N_tab1)
N=N_tab1(i);
x_r=()

end