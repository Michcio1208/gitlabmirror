
x=[0 3 6];
y=[1 20.0855 403.4288];
[wsp]=polyfit(x,y,2);
wynik=diff(polyval(wsp,[0 6]))