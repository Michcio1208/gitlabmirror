%% Wspólne dane dla Zadań 1-5 oraz 7
clear all; clc; close all;

a = 1; b = 10;
f = @(x) log(x);
g = @(x) (x/5).*(x <= 5) + 1.*(x > 5);

%% ZAD 1: Interpolacja f(x) i g(x) dla N = 7 (1a równoodległe, 1b Czebyszew, 1c sklejane)
N = 7;
xx = linspace(a, b, 200);

% --- 1a) Węzły równoodległe (polyfit, polyval) ---
x = linspace(a, b, N);

wsp_f = polyfit(x, f(x), numel(x)-1);
yy_f = polyval(wsp_f, xx);
blad_f_1a = max(abs(yy_f - f(xx)));

wsp_g = polyfit(x, g(x), numel(x)-1);
yy_g = polyval(wsp_g, xx);
blad_g_1a = max(abs(yy_g - g(xx)));

fprintf('Zad 1a (równoodległe): błąd f = %.4e, błąd g = %.4e\n', blad_f_1a, blad_g_1a);

figure;
plot(x, f(x), 'ko');
hold on;
plot(xx, f(xx));
plot(xx, yy_f);
hold off;
legend("Węzły", "funkcja interpolowana", "wielomian interpolujący", 'Location', 'southeast');
title("Zad 1a: f(x) = ln(x), węzły równoodległe (N=7)");

figure;
plot(x, g(x), 'ko');
hold on;
plot(xx, g(xx));
plot(xx, yy_g);
hold off;
legend("Węzły", "funkcja interpolowana", "wielomian interpolujący", 'Location', 'southeast');
title("Zad 1a: g(x), węzły równoodległe (N=7)");

% --- 1b) Węzły Czebyszewa ---
j = 0:N-1;
x_czeb = ((b-a).*cos(((2.*j+1).*pi)/(2.*N)) + a + b)/2;

wsp_f = polyfit(x_czeb, f(x_czeb), numel(x_czeb)-1);
yy_f = polyval(wsp_f, xx);
blad_f_1b = max(abs(yy_f - f(xx)));

wsp_g = polyfit(x_czeb, g(x_czeb), numel(x_czeb)-1);
yy_g = polyval(wsp_g, xx);
blad_g_1b = max(abs(yy_g - g(xx)));

fprintf('Zad 1b (Czebyszew):    błąd f = %.4e, błąd g = %.4e\n', blad_f_1b, blad_g_1b);

figure;
plot(x_czeb, f(x_czeb), 'ko');
hold on;
plot(xx, f(xx));
plot(xx, yy_f);
hold off;
legend("Węzły Czebyszewa", "funkcja interpolowana", "wielomian interpolujący", 'Location', 'southeast');
title("Zad 1b: f(x) = ln(x), węzły Czebyszewa (N=7)");

figure;
plot(x_czeb, g(x_czeb), 'ko');
hold on;
plot(xx, g(xx));
plot(xx, yy_g);
hold off;
legend("Węzły Czebyszewa", "funkcja interpolowana", "wielomian interpolujący", 'Location', 'southeast');
title("Zad 1b: g(x), węzły Czebyszewa (N=7)");

% --- 1c) Funkcje sklejane (interp1: linear, spline, pchip) ---
yy_f_lin = interp1(x, f(x), xx, 'linear');
yy_f_spl = interp1(x, f(x), xx, 'spline');
yy_f_pch = interp1(x, f(x), xx, 'pchip');

yy_g_lin = interp1(x, g(x), xx, 'linear');
yy_g_spl = interp1(x, g(x), xx, 'spline');
yy_g_pch = interp1(x, g(x), xx, 'pchip');

fprintf('Zad 1c (f): linear=%.4e, spline=%.4e, pchip=%.4e\n', ...
    max(abs(yy_f_lin-f(xx))), max(abs(yy_f_spl-f(xx))), max(abs(yy_f_pch-f(xx))));
fprintf('Zad 1c (g): linear=%.4e, spline=%.4e, pchip=%.4e\n', ...
    max(abs(yy_g_lin-g(xx))), max(abs(yy_g_spl-g(xx))), max(abs(yy_g_pch-g(xx))));

figure;
plot(x, f(x), 'ko');
hold on;
plot(xx, f(xx));
plot(xx, yy_f_lin);
plot(xx, yy_f_spl);
plot(xx, yy_f_pch);
hold off;
legend("Węzły", "oryginał", "linear", "spline", "pchip", 'Location', 'southeast');
title("Zad 1c: f(x) = ln(x), funkcje sklejane (N=7)");

figure;
plot(x, g(x), 'ko');
hold on;
plot(xx, g(xx));
plot(xx, yy_g_lin);
plot(xx, yy_g_spl);
plot(xx, yy_g_pch);
hold off;
legend("Węzły", "oryginał", "linear", "spline", "pchip", 'Location', 'southeast');
title("Zad 1c: g(x), funkcje sklejane (N=7)");

%% ZAD 2: Powtórzenie Zad 1a, 1b, 1c dla N = 2..15 i wykres błędów (semilogy)
N_tab = 2:15;
xx = linspace(a, b, 200);

% Kolumny: [1a_rown, 1b_czeb, 1c_linear, 1c_spline, 1c_pchip]
bledy_f = zeros(numel(N_tab), 5);
bledy_g = zeros(numel(N_tab), 5);

figure;
for i = 1:numel(N_tab)
    N = N_tab(i);
    x = linspace(a, b, N);
    j = 0:N-1;
    x_czeb = ((b-a).*cos(((2.*j+1).*pi)/(2.*N)) + a + b)/2;

    % Obliczenia dla f(x)
    yf_eq  = polyval(polyfit(x, f(x), N-1), xx);
    yf_cz  = polyval(polyfit(x_czeb, f(x_czeb), N-1), xx);
    yf_lin = interp1(x, f(x), xx, 'linear');
    yf_spl = interp1(x, f(x), xx, 'spline');
    yf_pch = interp1(x, f(x), xx, 'pchip');
    bledy_f(i, :) = [max(abs(yf_eq-f(xx))), max(abs(yf_cz-f(xx))), ...
                     max(abs(yf_lin-f(xx))), max(abs(yf_spl-f(xx))), max(abs(yf_pch-f(xx)))];

    % Obliczenia dla g(x)
    yg_eq  = polyval(polyfit(x, g(x), N-1), xx);
    yg_cz  = polyval(polyfit(x_czeb, g(x_czeb), N-1), xx);
    yg_lin = interp1(x, g(x), xx, 'linear');
    yg_spl = interp1(x, g(x), xx, 'spline');
    yg_pch = interp1(x, g(x), xx, 'pchip');
    bledy_g(i, :) = [max(abs(yg_eq-g(xx))), max(abs(yg_cz-g(xx))), ...
                     max(abs(yg_lin-g(xx))), max(abs(yg_spl-g(xx))), max(abs(yg_pch-g(xx)))];

    % Podgląd w jednym oknie z pauzą
    subplot(1, 2, 1);
    plot(x, f(x), 'ko'); hold on;
    plot(xx, f(xx)); plot(xx, yf_eq); plot(xx, yf_cz); plot(xx, yf_spl);
    hold off;
    title(['Zad 2: f(x), N = ' num2str(N)]);
    legend("Węzły", "oryginał", "równ.", "Czeb.", "spline", 'Location', 'southeast');

    subplot(1, 2, 2);
    plot(x, g(x), 'ko'); hold on;
    plot(xx, g(xx)); plot(xx, yg_eq); plot(xx, yg_cz); plot(xx, yg_spl);
    hold off;
    title(['Zad 2: g(x), N = ' num2str(N)]);
    legend("Węzły", "oryginał", "równ.", "Czeb.", "spline", 'Location', 'southeast');

    pause; % naciśnij dowolny klawisz, aby przejść do kolejnego N
end

figure;
subplot(1, 2, 1);
semilogy(N_tab, bledy_f(:,1), '-o', N_tab, bledy_f(:,2), '-s', ...
         N_tab, bledy_f(:,3), '--^', N_tab, bledy_f(:,4), ':d', N_tab, bledy_f(:,5), '-.*');
grid on; xlabel('N'); ylabel('Błąd max');
title('Zad 2: Błędy interpolacji f(x)');
legend("równoodległe", "Czebyszew", "linear", "spline", "pchip", 'Location', 'best');

subplot(1, 2, 2);
semilogy(N_tab, bledy_g(:,1), '-o', N_tab, bledy_g(:,2), '-s', ...
         N_tab, bledy_g(:,3), '--^', N_tab, bledy_g(:,4), ':d', N_tab, bledy_g(:,5), '-.*');
grid on; xlabel('N'); ylabel('Błąd max');
title('Zad 2: Błędy interpolacji g(x)');
legend("równoodległe", "Czebyszew", "linear", "spline", "pchip", 'Location', 'best');

%% ZAD 3: N = 5, baza naturalna (bez polyfit), Newtona, Lagrange'a + cond(A)
N = 5;
x = linspace(a, b, N);
xx = linspace(a, b, 200);

% 3a) Macierz A dla bazy naturalnej (Vandermonde'a: potęgi od N-1 do 0)
A_nat = zeros(N, N);
for k = 1:N
    A_nat(:, k) = x'.^(N - k);
end

% 3b) Macierz A dla bazy Newtona (kolumny N_0(x), N_1(x), ...)
A_newt = zeros(N, N);
A_newt(:, 1) = 1;
for k = 2:N
    A_newt(:, k) = A_newt(:, k-1) .* (x' - x(k-1));
end

fprintf('Zad 3: cond(A_naturalna) = %.4e, cond(A_Newtona) = %.4e\n', cond(A_nat), cond(A_newt));
% Wniosek: cond(A_Newtona) jest wyraźnie mniejszy niż cond(A_naturalna)
% (macierz Vandermonde'a jest źle uwarunkowana numerycznie).

funkcje = {f, g};
nazwy = {'f(x) = ln(x)', 'g(x)'};

for nr = 1:2
    fun = funkcje{nr};
    y = fun(x);
    y_orig = fun(xx);

    % 3a) Postać naturalna (rozwiązanie układu A_nat * wsp = y')
    wsp_nat = A_nat \ y';
    yy_nat = polyval(wsp_nat, xx);

    % 3b) Postać Newtona
    wsp_newt = A_newt \ y';
    yy_newt = wsp_newt(1) * ones(size(xx));
    Nk = ones(size(xx));
    for k = 2:N
        Nk = Nk .* (xx - x(k-1));
        yy_newt = yy_newt + wsp_newt(k) * Nk;
    end

    % 3c) Postać Lagrange'a
    yy_lag = zeros(size(xx));
    for n = 1:N
        L = ones(size(xx));
        for k = 1:N
            if k ~= n
                L = L .* (xx - x(k)) / (x(n) - x(k));
            end
        end
        yy_lag = yy_lag + y(n) * L;
    end

    fprintf('Zad 3 (%s) - błędy: nat=%.4e, Newt=%.4e, Lag=%.4e\n', ...
        nazwy{nr}, max(abs(yy_nat-y_orig)), max(abs(yy_newt-y_orig)), max(abs(yy_lag-y_orig)));

    figure;
    plot(x, y, 'ko'); hold on;
    plot(xx, y_orig, 'k-');
    plot(xx, yy_nat, 'b-');
    plot(xx, yy_newt, 'r--');
    plot(xx, yy_lag, 'g:');
    hold off;
    legend("Węzły", "oryginał", "naturalna", "Newton", "Lagrange", 'Location', 'southeast');
    title(['Zad 3: ' nazwy{nr} ' (N=5)']);
end

%% ZAD 4: Aproksymacja wielomianowa g(x) (12 węzłów, stopnie N = 2..10)
x = linspace(a, b, 12);
y = g(x);
xx = linspace(a, b, 201);

stopnie = 2:10;
blad4 = zeros(size(stopnie));

figure;
for i = 1:numel(stopnie)
    st = stopnie(i);
    wsp = polyfit(x, y, st);
    yy = polyval(wsp, xx);
    blad4(i) = max(abs(yy - g(xx)));

    subplot(3, 3, i);
    plot(x, y, 'ko'); hold on;
    plot(xx, g(xx));
    plot(xx, yy);
    hold off;
    title(['Stopień N = ' num2str(st)]);
    if i == 1
        legend("Węzły", "oryginał", "aproks.", 'Location', 'southeast');
    end
end

figure;
semilogy(stopnie, blad4, '-o');
grid on; xlabel('Stopień wielomianu N'); ylabel('Błąd max');
title('Zad 4: Błąd aproksymacji wielomianowej g(x)');
legend("Błąd max (201 pkt)", 'Location', 'best');

%% ZAD 5: Najlepszy stopień aproksymacji w funkcji liczby węzłów Nw = N+1
% Dla N = 1 zakres stopni 1..(N-1) jest pusty, więc zaczynamy od N = 2.
N_tab5 = 2:12;
xx = linspace(a, b, 201);

opt_st_f = zeros(size(N_tab5)); min_blad_f = zeros(size(N_tab5));
opt_st_g = zeros(size(N_tab5)); min_blad_g = zeros(size(N_tab5));

for i = 1:numel(N_tab5)
    N = N_tab5(i);
    x = linspace(a, b, N+1);

    bf = zeros(1, N-1);
    bg = zeros(1, N-1);
    for st = 1:(N-1)
        bf(st) = max(abs(polyval(polyfit(x, f(x), st), xx) - f(xx)));
        bg(st) = max(abs(polyval(polyfit(x, g(x), st), xx) - g(xx)));
    end

    [min_blad_f(i), opt_st_f(i)] = min(bf);
    [min_blad_g(i), opt_st_g(i)] = min(bg);
end

figure;
plot(N_tab5, opt_st_f, '-o', N_tab5, opt_st_g, '-s');
grid on; xlabel('N (Nw = N+1)'); ylabel('Najlepszy stopień');
title('Zad 5a: Stopień najdokładniejszego wielomianu');
legend("f(x) = ln(x)", "g(x)", 'Location', 'best');

figure;
semilogy(N_tab5, min_blad_f, '-o', N_tab5, min_blad_g, '-s');
grid on; xlabel('N (Nw = N+1)'); ylabel('Najmniejszy błąd max');
title('Zad 5b: Błąd najlepszej aproksymacji');
legend("f(x) = ln(x)", "g(x)", 'Location', 'best');

%% ZAD 6: Interpolacja exp(sin(x)) - wielomiany vs interpft() (Nw = 3..15)
% Przyjęto pełny okres [0, 2*pi) (w PDF zapis "(0,2)" ma ucięty symbol pi),
% bez powielania punktu końcowego, zgodnie z wymogami interpft().
L = 2*pi;
f6 = @(x) exp(sin(x));
xx6 = (0:255) * L / 256;
y6_orig = f6(xx6);

Nw_tab = 3:15;
blad_poly6 = zeros(size(Nw_tab));
blad_trig6 = zeros(size(Nw_tab));

figure;
for i = 1:numel(Nw_tab)
    Nw = Nw_tab(i);
    x = (0:Nw-1) * L / Nw;
    y = f6(x);

    wsp = polyfit(x, y, Nw-1);
    yy_poly = polyval(wsp, xx6);
    yy_trig = interpft(y, 256);

    blad_poly6(i) = norm(y6_orig - yy_poly, 2);
    blad_trig6(i) = norm(y6_orig - yy_trig, 2);

    plot(x, y, 'ko'); hold on;
    plot(xx6, y6_orig);
    plot(xx6, yy_poly);
    plot(xx6, yy_trig);
    hold off;
    title(['Zad 6: exp(sin(x)), Nw = ' num2str(Nw)]);
    legend("Węzły", "oryginał", "polyfit", "interpft", 'Location', 'best');
    pause; % naciśnij dowolny klawisz
end

figure;
semilogy(Nw_tab, blad_poly6, '-o', Nw_tab, blad_trig6, '-s');
grid on; xlabel('Liczba węzłów Nw'); ylabel('Błąd (norma 2)');
title('Zad 6: Błąd interpolacji wielomianowej i trygonometrycznej');
legend("Wielomiany (polyfit)", "Trygonometryczna (interpft)", 'Location', 'best');

%% ZAD 7: Aproksymacja g(x) funkcjami wymiernymi R2,2 i R3,3 (lsqcurvefit)
xdata = linspace(a, b, 15);
ydata = g(xdata);
xx = linspace(a, b, 201);

% Modele zgodne ze składnią z Lab3_tutorial (wyraz wolny mianownika = 1)
model_R22 = @(wsp_mod, xdata) (wsp_mod(1)*xdata.^2 + wsp_mod(2)*xdata + wsp_mod(3)) ./ ...
                              (wsp_mod(4)*xdata.^2 + wsp_mod(5)*xdata + 1);
model_R33 = @(wsp_mod, xdata) (wsp_mod(1)*xdata.^3 + wsp_mod(2)*xdata.^2 + wsp_mod(3)*xdata + wsp_mod(4)) ./ ...
                              (wsp_mod(5)*xdata.^3 + wsp_mod(6)*xdata.^2 + wsp_mod(7)*xdata + 1);

wsp_mod0_22 = [0, 0.2, 0, 0, 0];
wsp_mod0_33 = [0, 0, 0.2, 0, 0, 0, 0];

wsp_22 = lsqcurvefit(model_R22, wsp_mod0_22, xdata, ydata);
wsp_33 = lsqcurvefit(model_R33, wsp_mod0_33, xdata, ydata);

yy_22 = model_R22(wsp_22, xx);
yy_33 = model_R33(wsp_33, xx);

fprintf('Zad 7: błąd max R2,2 = %.4e, błąd max R3,3 = %.4e\n', ...
    max(abs(yy_22 - g(xx))), max(abs(yy_33 - g(xx))));

figure;
plot(xdata, ydata, 'ko'); hold on;
plot(xx, g(xx));
plot(xx, yy_22);
plot(xx, yy_33);
hold off;
legend("Węzły (15)", "funkcja g(x)", "R_{2,2}", "R_{3,3}", 'Location', 'southeast');
title("Zad 7: Aproksymacja funkcjami wymiernymi (lsqcurvefit)");

%% ZAD 8: Ekstrapolacja liczby ludności USA (1900-2020)
x = 1900:10:2010;
y = [75.995, 91.972, 105.711, 123.203, 131.669, 150.697, ...
     179.323, 203.212, 226.505, 249.633, 281.422, 308.746];
n = numel(x) - 1;

xx = 1900:0.5:2020;
rok2019 = 2019;
real2019 = 330.348;

% a) polyfit i polyval
wsp_a = polyfit(x, y, n);
yy_a = polyval(wsp_a, xx);
y19_a = polyval(wsp_a, rok2019);

% b) polyfit z centrowaniem i skalowaniem (mu)
[wsp_b, S, mu] = polyfit(x, y, n);
yy_b = polyval(wsp_b, xx, [], mu);
y19_b = polyval(wsp_b, rok2019, [], mu);

% c) splajn kubiczny
yy_c = spline(x, y, xx);
y19_c = spline(x, y, rok2019);

% d) ekstrapolacja liniowa
yy_d = interp1(x, y, xx, 'linear', 'extrap');
y19_d = interp1(x, y, rok2019, 'linear', 'extrap');

fprintf('\nZad 8 - Rok 2019 (faktyczna = %.3f mln):\n', real2019);
fprintf('  a) polyfit zwykły:    %.3f mln (błąd = %.3f)\n', y19_a, abs(y19_a - real2019));
fprintf('  b) polyfit z mu:      %.3f mln (błąd = %.3f)\n', y19_b, abs(y19_b - real2019));
fprintf('  c) spline:            %.3f mln (błąd = %.3f)\n', y19_c, abs(y19_c - real2019));
fprintf('  d) linear extrap:     %.3f mln (błąd = %.3f)\n', y19_d, abs(y19_d - real2019));

figure;
plot(x, y, 'bs'); hold on;
plot(xx, yy_a, 'r-');
plot(xx, yy_b, 'm--');
plot(xx, yy_c, 'g-');
plot(xx, yy_d, 'c-.');
plot(rok2019, y19_a, 'r^');
plot(rok2019, y19_b, 'mv');
plot(rok2019, y19_c, 'gd');
plot(rok2019, y19_d, 'c*');
plot(rok2019, real2019, 'ko', 'MarkerSize', 8, 'LineWidth', 2);
hold off; grid on;
xlim([1900 2022]); ylim([50 450]);
xlabel('Rok'); ylabel('Ludność [mln]');
title('Zad 8: Ekstrapolacja liczby ludności USA');
legend("Dane", "a) polyfit", "b) polyfit (mu)", "c) spline", "d) linear extrap", ...
       "2019 (a)", "2019 (b)", "2019 (c)", "2019 (d)", "2019 (faktyczna)", 'Location', 'northwest');