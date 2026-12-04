%% Wspólne definicje funkcji (Zadania 1-5 i 7)
clear; clc; close all;

a = 1; b = 10;
f = @(x) log(x);
g = @(x) (x/5).*(x <= 5) + 1.*(x > 5);

%% ZAD 1: Interpolacja wielomianowa (równoodległe, Czebyszew) i sklejane (N = 7)
N = 7;
xd = linspace(a, b, 200);
yf_orig = f(xd);
yg_orig = g(xd);

% --- 1a) Węzły równoodległe (polyfit, polyval) ---
x_eq = linspace(a, b, N);
pf_1a = polyfit(x_eq, f(x_eq), N-1);
pg_1a = polyfit(x_eq, g(x_eq), N-1);

yf_1a = polyval(pf_1a, xd);
yg_1a = polyval(pg_1a, xd);

err_f_1a = max(abs(yf_orig - yf_1a));
err_g_1a = max(abs(yg_orig - yg_1a));
fprintf('Zad 1a (równoodległe): błąd f = %.4e, błąd g = %.4e\n', err_f_1a, err_g_1a);

figure('Name', 'Zad 1a - f(x)');
plot(xd, yf_orig, 'r-', xd, yf_1a, 'b-', x_eq, f(x_eq), 'ko', 'LineWidth', 1.2);
grid on; xlabel('x'); ylabel('y');
title('Zad 1a: f(x) = ln(x), węzły równoodległe (N=7)');
legend('Oryginał', 'Wielomian', 'Węzły', 'Location', 'best');

figure('Name', 'Zad 1a - g(x)');
plot(xd, yg_orig, 'r-', xd, yg_1a, 'b-', x_eq, g(x_eq), 'ko', 'LineWidth', 1.2);
grid on; xlabel('x'); ylabel('y');
title('Zad 1a: g(x), węzły równoodległe (N=7)');
legend('Oryginał', 'Wielomian', 'Węzły', 'Location', 'best');

% --- 1b) Węzły Czebyszewa ---
j = 0:N-1;
x_cz = 0.5*(b-a)*cos((2*j+1)*pi/(2*N)) + 0.5*(a+b);

pf_1b = polyfit(x_cz, f(x_cz), N-1);
pg_1b = polyfit(x_cz, g(x_cz), N-1);

yf_1b = polyval(pf_1b, xd);
yg_1b = polyval(pg_1b, xd);

err_f_1b = max(abs(yf_orig - yf_1b));
err_g_1b = max(abs(yg_orig - yg_1b));
fprintf('Zad 1b (Czebyszew):    błąd f = %.4e, błąd g = %.4e\n', err_f_1b, err_g_1b);

figure('Name', 'Zad 1b - f(x)');
plot(xd, yf_orig, 'r-', xd, yf_1b, 'b-', x_cz, f(x_cz), 'ko', 'LineWidth', 1.2);
grid on; xlabel('x'); ylabel('y');
title('Zad 1b: f(x) = ln(x), węzły Czebyszewa (N=7)');
legend('Oryginał', 'Wielomian', 'Węzły', 'Location', 'best');

figure('Name', 'Zad 1b - g(x)');
plot(xd, yg_orig, 'r-', xd, yg_1b, 'b-', x_cz, g(x_cz), 'ko', 'LineWidth', 1.2);
grid on; xlabel('x'); ylabel('y');
title('Zad 1b: g(x), węzły Czebyszewa (N=7)');
legend('Oryginał', 'Wielomian', 'Węzły', 'Location', 'best');

% --- 1c) Funkcje sklejane (interp1: linear, spline, pchip) ---
yf_lin = interp1(x_eq, f(x_eq), xd, 'linear');
yf_spl = interp1(x_eq, f(x_eq), xd, 'spline');
yf_pch = interp1(x_eq, f(x_eq), xd, 'pchip');

yg_lin = interp1(x_eq, g(x_eq), xd, 'linear');
yg_spl = interp1(x_eq, g(x_eq), xd, 'spline');
yg_pch = interp1(x_eq, g(x_eq), xd, 'pchip');

fprintf('Zad 1c (f): linear=%.4e, spline=%.4e, pchip=%.4e\n', ...
    max(abs(yf_orig-yf_lin)), max(abs(yf_orig-yf_spl)), max(abs(yf_orig-yf_pch)));
fprintf('Zad 1c (g): linear=%.4e, spline=%.4e, pchip=%.4e\n', ...
    max(abs(yg_orig-yg_lin)), max(abs(yg_orig-yg_spl)), max(abs(yg_orig-yg_pch)));

figure('Name', 'Zad 1c - f(x)');
plot(xd, yf_orig, 'k-', xd, yf_lin, 'b--', xd, yf_spl, 'r-', xd, yf_pch, 'g-.', ...
     x_eq, f(x_eq), 'ko', 'LineWidth', 1.2);
grid on; xlabel('x'); ylabel('y');
title('Zad 1c: f(x) = ln(x), funkcje sklejane (N=7)');
legend('Oryginał', 'linear', 'spline', 'pchip', 'Węzły', 'Location', 'best');

figure('Name', 'Zad 1c - g(x)');
plot(xd, yg_orig, 'k-', xd, yg_lin, 'b--', xd, yg_spl, 'r-', xd, yg_pch, 'g-.', ...
     x_eq, g(x_eq), 'ko', 'LineWidth', 1.2);
grid on; xlabel('x'); ylabel('y');
title('Zad 1c: g(x), funkcje sklejane (N=7)');
legend('Oryginał', 'linear', 'spline', 'pchip', 'Węzły', 'Location', 'best');

%% ZAD 2: Powtórzenie Zad 1a, 1b, 1c dla N = 2..15 i wykres błędów (semilogy)
N_vec = 2:15;
xd = linspace(a, b, 200);
yf_orig = f(xd);
yg_orig = g(xd);

% Kolumny macierzy błędów: [1a_eq, 1b_cz, 1c_lin, 1c_spl, 1c_pch]
err_f = zeros(length(N_vec), 5);
err_g = zeros(length(N_vec), 5);

figure('Name', 'Zad 2 - Podgląd kolejnych N');
for idx = 1:length(N_vec)
    N = N_vec(idx);
    x_eq = linspace(a, b, N);
    j = 0:N-1;
    x_cz = 0.5*(b-a)*cos((2*j+1)*pi/(2*N)) + 0.5*(a+b);

    % Interpolacje dla f(x)
    yf_eq  = polyval(polyfit(x_eq, f(x_eq), N-1), xd);
    yf_cz  = polyval(polyfit(x_cz, f(x_cz), N-1), xd);
    yf_lin = interp1(x_eq, f(x_eq), xd, 'linear');
    yf_spl = interp1(x_eq, f(x_eq), xd, 'spline');
    yf_pch = interp1(x_eq, f(x_eq), xd, 'pchip');

    err_f(idx, :) = [max(abs(yf_orig-yf_eq)), max(abs(yf_orig-yf_cz)), ...
                     max(abs(yf_orig-yf_lin)), max(abs(yf_orig-yf_spl)), max(abs(yf_orig-yf_pch))];

    % Interpolacje dla g(x)
    yg_eq  = polyval(polyfit(x_eq, g(x_eq), N-1), xd);
    yg_cz  = polyval(polyfit(x_cz, g(x_cz), N-1), xd);
    yg_lin = interp1(x_eq, g(x_eq), xd, 'linear');
    yg_spl = interp1(x_eq, g(x_eq), xd, 'spline');
    yg_pch = interp1(x_eq, g(x_eq), xd, 'pchip');

    err_g(idx, :) = [max(abs(yg_orig-yg_eq)), max(abs(yg_orig-yg_cz)), ...
                     max(abs(yg_orig-yg_lin)), max(abs(yg_orig-yg_spl)), max(abs(yg_orig-yg_pch))];

    % Ilustracja w jednym oknie z pauzą (wciśnij dowolny klawisz)
    subplot(1, 2, 1);
    plot(xd, yf_orig, 'k-', xd, yf_eq, 'b-', xd, yf_cz, 'r--', xd, yf_spl, 'g-.', x_eq, f(x_eq), 'ko');
    grid on; xlabel('x'); ylabel('y'); title(sprintf('f(x), N = %d', N));
    legend('Oryginał', 'Wiel. równ.', 'Wiel. Czeb.', 'Spline', 'Węzły równ.', 'Location', 'best');

    subplot(1, 2, 2);
    plot(xd, yg_orig, 'k-', xd, yg_eq, 'b-', xd, yg_cz, 'r--', xd, yg_spl, 'g-.', x_eq, g(x_eq), 'ko');
    grid on; xlabel('x'); ylabel('y'); title(sprintf('g(x), N = %d', N));
    legend('Oryginał', 'Wiel. równ.', 'Wiel. Czeb.', 'Spline', 'Węzły równ.', 'Location', 'best');

    pause; % naciśnij dowolny klawisz, aby przejść do kolejnego N
end

figure('Name', 'Zad 2 - Błędy w funkcji N');
subplot(1, 2, 1);
semilogy(N_vec, err_f(:,1), '-o', N_vec, err_f(:,2), '-s', ...
         N_vec, err_f(:,3), '--^', N_vec, err_f(:,4), ':d', N_vec, err_f(:,5), '-.*');
grid on; xlabel('N'); ylabel('Błąd max'); title('Błąd interpolacji f(x) = ln(x)');
legend('Wiel. równ.', 'Wiel. Czeb.', 'linear', 'spline', 'pchip', 'Location', 'best');

subplot(1, 2, 2);
semilogy(N_vec, err_g(:,1), '-o', N_vec, err_g(:,2), '-s', ...
         N_vec, err_g(:,3), '--^', N_vec, err_g(:,4), ':d', N_vec, err_g(:,5), '-.*');
grid on; xlabel('N'); ylabel('Błąd max'); title('Błąd interpolacji g(x)');
legend('Wiel. równ.', 'Wiel. Czeb.', 'linear', 'spline', 'pchip', 'Location', 'best');

%% ZAD 3: N = 5, baza naturalna, Newtona i Lagrange'a + cond(A)
N = 5;
xw = linspace(a, b, N);
xd = linspace(a, b, 200);

% Macierz A dla bazy naturalnej (Vandermonde'a): kolumny x^(N-1) ... x^0
A_nat = zeros(N, N);
for k = 1:N
    A_nat(:, k) = xw'.^(N - k);
end

% Macierz A dla bazy Newtona (dolnotrójkątna): kolumny N_0(x), N_1(x), ...
A_newt = zeros(N, N);
A_newt(:, 1) = 1;
for k = 2:N
    A_newt(:, k) = A_newt(:, k-1) .* (xw' - xw(k-1));
end

fprintf('Zad 3: cond(A_naturalna) = %.4e, cond(A_Newtona) = %.4e\n', cond(A_nat), cond(A_newt));

funkcje = {f, g};
nazwy   = {'f(x) = ln(x)', 'g(x)'};

for idx = 1:2
    fun = funkcje{idx};
    yw = fun(xw);
    yd = fun(xd);

    % 3a) Postać naturalna (bez polyfit)
    p_nat = A_nat \ yw';
    y_nat = zeros(size(xd));
    for k = 1:N
        y_nat = y_nat + p_nat(k) * xd.^(N - k);
    end

    % 3b) Postać Newtona
    a_newt = A_newt \ yw';
    y_newt = a_newt(1) * ones(size(xd));
    Nk = ones(size(xd));
    for k = 2:N
        Nk = Nk .* (xd - xw(k-1));
        y_newt = y_newt + a_newt(k) * Nk;
    end

    % 3c) Postać Lagrange'a
    y_lag = zeros(size(xd));
    for n = 1:N
        L = ones(size(xd));
        for k = 1:N
            if k ~= n
                L = L .* (xd - xw(k)) / (xw(n) - xw(k));
            end
        end
        y_lag = y_lag + yw(n) * L;
    end

    fprintf('Zad 3 (%s) - błędy: nat=%.4e, Newt=%.4e, Lag=%.4e\n', ...
        nazwy{idx}, max(abs(yd-y_nat)), max(abs(yd-y_newt)), max(abs(yd-y_lag)));

    figure('Name', ['Zad 3 - ' nazwy{idx}]);
    plot(xd, yd, 'k-', xd, y_nat, 'b-', xd, y_newt, 'r--', xd, y_lag, 'g:', xw, yw, 'ko', 'LineWidth', 1.3);
    grid on; xlabel('x'); ylabel('y');
    title(['Zad 3: ' nazwy{idx} ' (N=5)']);
    legend('Oryginał', 'Naturalna', 'Newton', 'Lagrange', 'Węzły', 'Location', 'best');
end

%% ZAD 4: Aproksymacje wielomianowe g(x) (12 węzłów, stopnie N = 2..10)
xw = linspace(a, b, 12);
yw = g(xw);
xd = linspace(a, b, 201);
yd = g(xd);

stopnie = 2:10;
err4 = zeros(size(stopnie));

figure('Name', 'Zad 4 - Aproksymacje g(x)');
for idx = 1:length(stopnie)
    st = stopnie(idx);
    p = polyfit(xw, yw, st);
    y_apr = polyval(p, xd);
    err4(idx) = max(abs(yd - y_apr));

    subplot(3, 3, idx);
    plot(xd, yd, 'r-', xd, y_apr, 'b-', xw, yw, 'ko');
    grid on; xlabel('x'); ylabel('y');
    title(sprintf('Stopień = %d, błąd = %.3f', st, err4(idx)));
    if idx == 1
        legend('Oryginał', 'Aproks.', 'Węzły', 'Location', 'best');
    end
end

figure('Name', 'Zad 4 - Błąd aproksymacji');
semilogy(stopnie, err4, '-o', 'LineWidth', 1.5);
grid on; xlabel('Stopień wielomianu N'); ylabel('Błąd max (201 pkt)');
title('Zad 4: Błąd aproksymacji funkcji g(x) w funkcji stopnia');
legend('Błąd max', 'Location', 'best');

%% ZAD 5: Optymalny stopień aproksymacji w funkcji liczby węzłów Nw = N+1
% Uwaga: dla N = 1 przedział stopni 1..(N-1) jest pusty, dlatego liczymy od N = 2.
N_vec5 = 2:12;
xd = linspace(a, b, 201);

opt_deg_f = zeros(size(N_vec5)); min_err_f = zeros(size(N_vec5));
opt_deg_g = zeros(size(N_vec5)); min_err_g = zeros(size(N_vec5));

for idx = 1:length(N_vec5)
    N = N_vec5(idx);
    xw = linspace(a, b, N + 1); % Nw = N + 1 węzłów

    errs_f = zeros(1, N-1);
    errs_g = zeros(1, N-1);
    for st = 1:(N-1)
        errs_f(st) = max(abs(f(xd) - polyval(polyfit(xw, f(xw), st), xd)));
        errs_g(st) = max(abs(g(xd) - polyval(polyfit(xw, g(xw), st), xd)));
    end

    [min_err_f(idx), opt_deg_f(idx)] = min(errs_f);
    [min_err_g(idx), opt_deg_g(idx)] = min(errs_g);
end

figure('Name', 'Zad 5a - Optymalny stopień');
plot(N_vec5, opt_deg_f, '-o', N_vec5, opt_deg_g, '-s', 'LineWidth', 1.5);
grid on; xlabel('N (liczba węzłów Nw = N+1)'); ylabel('Najlepszy stopień');
title('Zad 5a: Stopień najdokładniejszego wielomianu aproksymującego');
legend('f(x) = ln(x)', 'g(x)', 'Location', 'best');

figure('Name', 'Zad 5b - Błąd najlepszej aproksymacji');
semilogy(N_vec5, min_err_f, '-o', N_vec5, min_err_g, '-s', 'LineWidth', 1.5);
grid on; xlabel('N (liczba węzłów Nw = N+1)'); ylabel('Minimalny błąd max');
title('Zad 5b: Błąd najlepszej aproksymacji');
legend('f(x) = ln(x)', 'g(x)', 'Location', 'best');

%% ZAD 6: Interpolacja f(x) = exp(sin(x)) - wielomiany vs interpft()
% Uwaga: funkcja exp(sin(x)) ma okres 2*pi (w PDF zapis "(0,2)" prawdopodobnie
% utracił symbol pi; interpft wymaga próbek z jednego pełnego okresu [0, 2*pi)).
L = 2*pi;
f6 = @(x) exp(sin(x));
xd6 = (0:255) * L / 256;
y6_orig = f6(xd6);

Nw_vec = 3:15;
err_poly6 = zeros(size(Nw_vec));
err_trig6 = zeros(size(Nw_vec));

figure('Name', 'Zad 6 - Kolejne interpolacje');
for idx = 1:length(Nw_vec)
    Nw = Nw_vec(idx);
    xw = (0:Nw-1) * L / Nw; % Nw równoodległych węzłów na okresie [0, 2*pi)
    yw = f6(xw);

    % Wielomianowa (polyfit/polyval)
    p = polyfit(xw, yw, Nw - 1);
    y_poly = polyval(p, xd6);

    % Trygonometryczna (interpft)
    y_trig = interpft(yw, 256);

    % Błąd: norma druga różnicy
    err_poly6(idx) = norm(y6_orig - y_poly, 2);
    err_trig6(idx) = norm(y6_orig - y_trig, 2);

    plot(xd6, y6_orig, 'k-', xd6, y_poly, 'b--', xd6, y_trig, 'r-.', xw, yw, 'ko', 'LineWidth', 1.2);
    grid on; xlabel('x'); ylabel('y');
    title(sprintf('Zad 6: exp(sin(x)), Nw = %d', Nw));
    legend('Oryginał', 'Wielomian', 'interpft', 'Węzły', 'Location', 'best');
    pause; % naciśnij dowolny klawisz
end

figure('Name', 'Zad 6 - Porównanie błędów');
semilogy(Nw_vec, err_poly6, '-o', Nw_vec, err_trig6, '-s', 'LineWidth', 1.5);
grid on; xlabel('Liczba węzłów Nw'); ylabel('Błąd (norma 2)');
title('Zad 6: Błąd interpolacji wielomianowej i trygonometrycznej');
legend('Wielomian (polyfit)', 'Trygonometryczna (interpft)', 'Location', 'best');

%% ZAD 7: Aproksymacja funkcjami wymiernymi R2,2 i R3,3 (lsqcurvefit)
xw = linspace(a, b, 15);
yw = g(xw);
xd = linspace(a, b, 201);
yd = g(xd);

% Definicje funkcji wymiernych (wyraz wolny mianownika unormowany do 1)
R22 = @(p, x) (p(1)*x.^2 + p(2)*x + p(3)) ./ (p(4)*x.^2 + p(5)*x + 1);
R33 = @(p, x) (p(1)*x.^3 + p(2)*x.^2 + p(3)*x + p(4)) ./ (p(5)*x.^3 + p(6)*x.^2 + p(7)*x + 1);

% Punkty startowe bez biegunów w [1, 10]
p0_22 = [0, 0.2, 0, 0, 0];
p0_33 = [0, 0, 0.2, 0, 0, 0, 0];

p22 = lsqcurvefit(R22, p0_22, xw, yw);
p33 = lsqcurvefit(R33, p0_33, xw, yw);

y_r22 = R22(p22, xd);
y_r33 = R33(p33, xd);

fprintf('Zad 7: błąd max R2,2 = %.4e, błąd max R3,3 = %.4e\n', ...
    max(abs(yd - y_r22)), max(abs(yd - y_r33)));

figure('Name', 'Zad 7 - Funkcje wymierne');
plot(xd, yd, 'k-', xd, y_r22, 'b--', xd, y_r33, 'r-.', xw, yw, 'ko', 'LineWidth', 1.3);
grid on; xlabel('x'); ylabel('y');
title('Zad 7: Aproksymacja g(x) funkcjami wymiernymi R_{2,2} i R_{3,3}');
legend('Oryginał g(x)', 'R_{2,2}', 'R_{3,3}', 'Węzły (15)', 'Location', 'best');

%% ZAD 8: Ekstrapolacja liczby ludności USA (1900-2020)
rok = 1900:10:2010;
pop = [75.995, 91.972, 105.711, 123.203, 131.669, 150.697, ...
       179.323, 203.212, 226.505, 249.633, 281.422, 308.746];
n = length(rok) - 1; % stopień wielomianu interpolującego = 11

xq = linspace(1900, 2020, 241);
rok_2019 = 2019;
pop_real_2019 = 330.348;

% a) Zwykła interpolacja wielomianowa
pa = polyfit(rok, pop, n);
ya = polyval(pa, xq);
y2019_a = polyval(pa, rok_2019);

% b) Wielomian z centrowaniem i skalowaniem
[pb, ~, mu] = polyfit(rok, pop, n);
yb = polyval(pb, xq, [], mu);
y2019_b = polyval(pb, rok_2019, [], mu);

% c) Splajn kubiczny
yc = spline(rok, pop, xq);
y2019_c = spline(rok, pop, rok_2019);

% d) Ekstrapolacja liniowa
yd_lin = interp1(rok, pop, xq, 'linear', 'extrap');
y2019_d = interp1(rok, pop, rok_2019, 'linear', 'extrap');

fprintf('\nZad 8 - Porównanie dla roku 2019 (faktyczna = %.3f mln):\n', pop_real_2019);
fprintf('  a) polyfit zwykły:     %.3f mln (błąd = %.3f)\n', y2019_a, abs(y2019_a - pop_real_2019));
fprintf('  b) polyfit skalowany:  %.3f mln (błąd = %.3f)\n', y2019_b, abs(y2019_b - pop_real_2019));
fprintf('  c) spline:             %.3f mln (błąd = %.3f)\n', y2019_c, abs(y2019_c - pop_real_2019));
fprintf('  d) linear extrap:      %.3f mln (błąd = %.3f)\n', y2019_d, abs(y2019_d - pop_real_2019));

figure('Name', 'Zad 8 - Ekstrapolacja ludności USA');
plot(rok, pop, 'bs', 'MarkerSize', 6, 'LineWidth', 1.2); hold on;
plot(xq, ya, 'r-', 'LineWidth', 1.2);
plot(xq, yb, 'm--', 'LineWidth', 1.2);
plot(xq, yc, 'g-', 'LineWidth', 1.4);
plot(xq, yd_lin, 'c-.', 'LineWidth', 1.4);
plot(rok_2019, y2019_a, 'r^', rok_2019, y2019_b, 'mv', ...
     rok_2019, y2019_c, 'gd', rok_2019, y2019_d, 'c*', 'MarkerSize', 8, 'LineWidth', 1.3);
plot(rok_2019, pop_real_2019, 'ko', 'MarkerSize', 9, 'LineWidth', 2);
hold off; grid on;
xlim([1900 2022]); ylim([50 450]);
xlabel('Rok'); ylabel('Liczba ludności [mln]');
title('Zad 8: Ekstrapolacja liczby ludności USA (1900-2020)');
legend('Dane (1900-2010)', 'a) polyfit', 'b) polyfit (mu)', 'c) spline', 'd) linear extrap', ...
       '2019 (a)', '2019 (b)', '2019 (c)', '2019 (d)', '2019 (rzeczywista)', 'Location', 'northwest');