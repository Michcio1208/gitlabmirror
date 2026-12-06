%% Parametry wspólne (Laboratorium 3, grupa A)
clear all; clc; close all;

d = 0.12;
a = 0; b = 1;
y_fun = @(x) 5*d*(0.2969*sqrt(x) - 0.1260*x - 0.3516*x.^2 + 0.2843*x.^3 - 0.1015*x.^4);

xx = linspace(a, b, 2001);
yy_orig = y_fun(xx);

%% Zad. 1: Interpolacja wielomianowa profilu skrzydła (N = 4..30)
N_tab1 = 4:30;
blad_eq = zeros(size(N_tab1));
blad_cz = zeros(size(N_tab1));

for i = 1:numel(N_tab1)
    N = N_tab1(i);

    % (a) Węzły równoodległe (z centrowaniem/skalowaniem mu jak w Zad 8b)
    x_eq = linspace(a, b, N);
    [wsp_eq, ~, mu_eq] = polyfit(x_eq, y_fun(x_eq), N-1);
    yy_eq = polyval(wsp_eq, xx, [], mu_eq);
    [blad_eq(i), idx_eq] = max(abs(yy_orig - yy_eq));

    % (b) Węzły Czebyszewa (wzór z treści zadania dla j = 1..N)
    j = 1:N;
    x_czeb = 0.5*((b-a).*cos((2.*j - 1).*pi/(2.*N)) + a + b);
    [wsp_cz, ~, mu_cz] = polyfit(x_czeb, y_fun(x_czeb), N-1);
    yy_cz = polyval(wsp_cz, xx, [], mu_cz);
    [blad_cz(i), idx_cz] = max(abs(yy_orig - yy_cz));

    % Rysunki profilu dla N = 12 (obie powierzchnie, równe skale osi)
    if N == 12
        figure;
        plot(xx, yy_orig, 'k-'); hold on;
        plot(xx, yy_eq, 'r--');
        plot(x_eq, y_fun(x_eq), 'bo');
        plot(xx, -yy_orig, 'k-');
        plot(xx, -yy_eq, 'r--');
        plot(x_eq, -y_fun(x_eq), 'bo');
        hold off; grid on; axis equal;
        xlabel('x'); ylabel('y');
        legend("Profil oryginalny", "Wielomian", "Węzły", 'Location', 'best');
        title("Zad 1a: Profil skrzydła, węzły równoodległe (N = 12)");

        figure;
        plot(xx, yy_orig, 'k-'); hold on;
        plot(xx, yy_cz, 'r--');
        plot(x_czeb, y_fun(x_czeb), 'bo');
        plot(xx, -yy_orig, 'k-');
        plot(xx, -yy_cz, 'r--');
        plot(x_czeb, -y_fun(x_czeb), 'bo');
        hold off; grid on; axis equal;
        xlabel('x'); ylabel('y');
        legend("Profil oryginalny", "Wielomian", "Węzły", 'Location', 'best');
        title("Zad 1b: Profil skrzydła, węzły Czebyszewa (N = 12)");
    end

    % Położenie największego błędu dla N = 30
    if N == 30
        x_max_eq30 = xx(idx_eq);
        x_max_cz30 = xx(idx_cz);
    end
end

% (c) Wykres błędu w funkcji N (skala półlogarytmiczna)
figure;
semilogy(N_tab1, blad_eq, '-o', N_tab1, blad_cz, '-s');
grid on; xlabel('N'); ylabel('Błąd (norma maksimum)');
legend("Węzły równoodległe", "Węzły Czebyszewa", 'Location', 'best');
title("Zad 1c: Błąd interpolacji wielomianowej w funkcji N");

fprintf('=== ZAD 1 ===\n');
fprintf('Położenie max błędu dla N = 30 (równoodległe): x = %.4f (błąd = %.4e)\n', x_max_eq30, blad_eq(end));
fprintf('Położenie max błędu dla N = 30 (Czebyszewa):   x = %.4f (błąd = %.4e)\n\n', x_max_cz30, blad_cz(end));

%% Zad. 2: Interpolacja funkcjami sklejanymi 3. stopnia (N = 5..60)
N_tab2 = 5:60;
blad2_a = zeros(size(N_tab2));
blad2_b = zeros(size(N_tab2));
blad2_c = zeros(size(N_tab2));

for i = 1:numel(N_tab2)
    N = N_tab2(i);
    k = 1:N;

    xa = linspace(a, b, N);
    xb = 0.5*(1 - cos((k - 1)*pi/(N - 1)));
    xc = ((k - 1)/(N - 1)).^2;

    ya = spline(xa, y_fun(xa), xx);
    yb = spline(xb, y_fun(xb), xx);
    yc = spline(xc, y_fun(xc), xx);

    blad2_a(i) = max(abs(yy_orig - ya));
    blad2_b(i) = max(abs(yy_orig - yb));
    blad2_c(i) = max(abs(yy_orig - yc));

    % Fragment profilu x in [0, 0.05] dla N = 10
    if N == 10
        figure;
        plot(xx, yy_orig, 'k-', 'LineWidth', 1.5); hold on;
        plot(xx, ya, 'r--');
        plot(xx, yb, 'b-.');
        plot(xx, yc, 'g-');
        plot(xa, y_fun(xa), 'ro');
        plot(xb, y_fun(xb), 'bo');
        plot(xc, y_fun(xc), 'go');
        hold off; grid on;
        xlim([0 0.05]);
        xlabel('x'); ylabel('y');
        legend("y(x)", "(a) równoodległe", "(b) kosinusowe", "(c) kwadratowe", ...
               "Węzły (a)", "Węzły (b)", "Węzły (c)", 'Location', 'southeast');
        title("Zad 2: Fragment profilu x \in [0, 0.05] dla N = 10");
    end
end

figure;
semilogy(N_tab2, blad2_a, '-o', N_tab2, blad2_b, '-s', N_tab2, blad2_c, '-^');
grid on; xlabel('N'); ylabel('Błąd (norma maksimum)');
legend("(a) równoodległe", "(b) kosinusowe", "(c) kwadratowe", 'Location', 'best');
title("Zad 2: Błąd splajnu kubicznego w funkcji N");

% Najmniejsze N dające błąd < 1e-3 (lub 'brak')
fprintf('=== ZAD 2 ===\n');
nazwy2 = {'(a) równoodległe', '(b) kosinusowe', '(c) kwadratowe'};
bledy2 = {blad2_a, blad2_b, blad2_c};
for r = 1:3
    pos = find(bledy2{r} < 1e-3, 1);
    if isempty(pos)
        fprintf('Rozkład %s: brak\n', nazwy2{r});
    else
        fprintf('Rozkład %s: najmniejsze N = %d (błąd = %.4e)\n', nazwy2{r}, N_tab2(pos), bledy2{r}(pos));
    end
end
fprintf('\n');

%% Zad. 3: Aproksymacja zakłóconych pomiarów (M = 40, stopnie n = 1..16)
M = 40;
k = 1:M;
x_m = (k - 1) / (M - 1);
y_m = y_fun(x_m) + 0.004 * sin(53 * k.^2); % argument sinusa w radianach

n_tab = 1:16;
blad3_y    = zeros(size(n_tab)); % norma max względem czystego y (2001 pkt)
blad3_dane = zeros(size(n_tab)); % błąd średniokwadratowy (RMSE) w M pkt

for i = 1:numel(n_tab)
    n = n_tab(i);
    [wsp, ~, mu] = polyfit(x_m, y_m, n);

    yy_apr = polyval(wsp, xx, [], mu);
    ym_apr = polyval(wsp, x_m, [], mu);

    blad3_y(i)    = max(abs(yy_orig - yy_apr));
    blad3_dane(i) = sqrt(mean((y_m - ym_apr).^2));
end

% (c) Błąd splajnu kubicznego opartego na wszystkich M zakłóconych danych
yy_spl_m = spline(x_m, y_m, xx);
blad3_spl = max(abs(yy_orig - yy_spl_m));

figure;
semilogy(n_tab, blad3_y, '-o', n_tab, blad3_dane, '-s'); hold on;
plot([1 16], [blad3_spl blad3_spl], 'k--', 'LineWidth', 1.4);
hold off; grid on;
xlabel('Stopień wielomianu n'); ylabel('Błąd');
legend("Błąd wzgl. czystego y (max)", "Błąd wzgl. danych (RMSE)", ...
       "Splajn kubiczny (błąd wzgl. y)", 'Location', 'best');
title("Zad 3: Aproksymacja wielomianowa a splajn na zakłóconych danych");

[min_ey, idx_ey] = min(blad3_y);
[min_ed, idx_ed] = min(blad3_dane);

fprintf('=== ZAD 3 ===\n');
fprintf('Najmniejszy błąd względem czystego y: stopień n = %d (błąd = %.4e)\n', n_tab(idx_ey), min_ey);
fprintf('Najmniejszy błąd względem danych:     stopień n = %d (błąd = %.4e)\n', n_tab(idx_ed), min_ed);
fprintf('Błąd splajnu kubicznego wzgl. y:      %.4e\n', blad3_spl);

%% Zad. 4: Wyjaśnienie zjawisk numerycznych z Zad. 1-3
% ZAD 1 (Interpolacja wielomianowa):
% 1. Funkcja y(x) zawiera składnik sqrt(x), którego pochodne nie są ciągłe
%    i rosną nieograniczenie przy x -> 0. Zgodnie ze wzorem na błąd interpolacji
%    (Materiały interpolacja, wzór (55), str. 13-15), brak gładkości i duże
%    wartości pochodnych wyższych rzędów silnie pogarszają jakość odwzorowania.
% 2. Dla węzłów równoodległych zwiększanie liczby węzłów N (stopnia wielomianu)
%    wywołuje efekt Rungego - gwałtowny wzrost oscylacji i błędu przy brzegach
%    przedziału, gdzie lokalna gęstość węzłów jest najmniejsza (str. 13-15).
% 3. Węzły Czebyszewa zagęszczają punkty przy krańcach przedziału [0, 1],
%    minimalizując wpływ wielomianu Newtona w błędzie interpolacji (str. 14).
%    Tłumią efekt Rungego, ale przez brak gładkości sqrt(x) w x = 0 największy
%    błąd dla N = 30 nadal pozostaje przy krawędzi natarcia (blisko x = 0).
% 4. Zastosowanie centrowania i skalowania [wsp,~,mu] = polyfit(...) usuwa
%    problem złego uwarunkowania macierzy Vandermonde'a dla dużych stopni N
%    (Materiały interpolacja, str. 5-7; Lab3_tutorial, sekcja Interpolacja
%    wielomianowa; Zadania przykładowe, Zad 8b).
%
% ZAD 2 (Splajn kubiczny):
% 1. Podział na podprzedziały z wielomianami 3. stopnia i ciągłością 1. oraz 2.
%    pochodnej eliminuje globalny efekt Rungego i izoluje problematyczny obszar
%    przy x = 0 do pierwszych podprzedziałów (Materiały interpolacja, str. 16-17).
% 2. Rozkład węzłów decyduje o dokładności przy x = 0: węzły równoodległe (a)
%    mają tam najrzadszą siatkę i najwolniej zmniejszają błąd; węzły kosinusowe (b)
%    zagęszczają oba końce przedziału; węzły kwadratowe (c) x_k = ((k-1)/(N-1))^2
%    najmocniej zagęszczają okolice x = 0 (kompensując kształt sqrt(x)), dzięki
%    czemu osiągają próg błędu < 1e-3 przy najmniejszym N.
%
% ZAD 3 (Aproksymacja vs splajn dla danych z szumem):
% 1. Dane pomiarowe mają postać Y_i = f(x_i) + szum (Materiały aproksymacja,
%    wzór (1), str. 1). Interpolacja (splajn kubiczny) z definicji musi przejść
%    przez każdy zaburzony punkt, więc odtwarza szum i ma duży błąd względem
%    czystego profilu y(x) (Materiały interpolacja, str. 3).
% 2. Aproksymacja średniokwadratowa nie przechodzi przez węzły i wygładza szum
%    (Materiały aproksymacja, str. 1-3).
% 3. Błąd względem zaszumionych danych (RMSE) spada monotonicznie ze wzrostem
%    stopnia n i osiąga minimum dla n = 16, bo wielomian coraz ściślej dopasowuje
%    się do samych punktów pomiarowych (zbliżając się do interpolacji, str. 8).
%    Natomiast błąd względem czystego y(x) najpierw maleje (zbyt niski stopień
%    nie oddaje kształtu - Przykład 2, str. 6), osiąga minimum dla pośredniego
%    stopnia, a dla wyższych stopni znów rośnie, bo wielomian zaczyna odwzorowywać
%    zakłócenia zamiast prawdziwej funkcji (str. 8-10).