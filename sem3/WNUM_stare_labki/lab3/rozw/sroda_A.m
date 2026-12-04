%% Parametry wspólne (Laboratorium 3, grupa A)
clear; clc; close all;

d = 0.12;
a = 0; b = 1;
y_fun = @(x) 5*d*(0.2969*sqrt(x) - 0.1260*x - 0.3516*x.^2 + 0.2843*x.^3 - 0.1015*x.^4);

xd = linspace(a, b, 2001); % gęsta siatka 2001 równoodległych punktów
yd = y_fun(xd);

%% Zadanie 1: Interpolacja wielomianowa profilu skrzydła (N = 4..30)
N_vec1 = 4:30;
err1_eq = zeros(size(N_vec1));
err1_cz = zeros(size(N_vec1));

for idx = 1:length(N_vec1)
    N = N_vec1(idx);

    % (a) Węzły równoodległe
    x_eq = linspace(a, b, N);
    [p_eq, ~, mu_eq] = polyfit(x_eq, y_fun(x_eq), N - 1);
    y_eq = polyval(p_eq, xd, [], mu_eq);
    [err1_eq(idx), i_max_eq] = max(abs(yd - y_eq));

    % (b) Węzły Czebyszewa: x_j = 0.5*((b-a)*cos((2j-1)*pi/(2N)) + a + b)
    j = 1:N;
    x_cz = 0.5*((b - a)*cos((2*j - 1)*pi/(2*N)) + a + b);
    [p_cz, ~, mu_cz] = polyfit(x_cz, y_fun(x_cz), N - 1);
    y_cz = polyval(p_cz, xd, [], mu_cz);
    [err1_cz(idx), i_max_cz] = max(abs(yd - y_cz));

    % Rysunki profilu dla N = 12 (obie powierzchnie, równe skale osi)
    if N == 12
        figure('Name', 'Zad 1a - Profil N=12 (równoodległe)');
        plot(xd, yd, 'k-', xd, -yd, 'k-', 'LineWidth', 1.4); hold on;
        plot(xd, y_eq, 'r--', xd, -y_eq, 'r--', 'LineWidth', 1.2);
        plot(x_eq, y_fun(x_eq), 'bo', x_eq, -y_fun(x_eq), 'bo', 'MarkerSize', 6);
        hold off; grid on; axis equal;
        xlabel('x'); ylabel('y');
        title('Zad 1a: Profil skrzydła, węzły równoodległe (N = 12)');
        legend('Profil oryginalny', '', 'Wielomian', '', 'Węzły', '', 'Location', 'best');

        figure('Name', 'Zad 1b - Profil N=12 (Czebyszew)');
        plot(xd, yd, 'k-', xd, -yd, 'k-', 'LineWidth', 1.4); hold on;
        plot(xd, y_cz, 'r--', xd, -y_cz, 'r--', 'LineWidth', 1.2);
        plot(x_cz, y_fun(x_cz), 'bo', x_cz, -y_fun(x_cz), 'bo', 'MarkerSize', 6);
        hold off; grid on; axis equal;
        xlabel('x'); ylabel('y');
        title('Zad 1b: Profil skrzydła, węzły Czebyszewa (N = 12)');
        legend('Profil oryginalny', '', 'Wielomian', '', 'Węzły', '', 'Location', 'best');
    end

    % Zapamiętanie położenia największego błędu dla N = 30
    if N == 30
        x_err_eq30 = xd(i_max_eq);
        x_err_cz30 = xd(i_max_cz);
    end
end

% (c) Wykres błędu w funkcji N i położenie maksimum błędu dla N = 30
figure('Name', 'Zad 1c - Błąd interpolacji wielomianowej');
semilogy(N_vec1, err1_eq, '-o', N_vec1, err1_cz, '-s', 'LineWidth', 1.4);
grid on; xlabel('Liczba węzłów N'); ylabel('Błąd (norma maksimum)');
title('Zad 1c: Błąd interpolacji wielomianowej profilu w funkcji N');
legend('Węzły równoodległe', 'Węzły Czebyszewa', 'Location', 'best');

fprintf('=== ZADANIE 1 ===\n');
fprintf('Położenie max błędu dla N = 30 (równoodległe): x = %.4f (błąd = %.4e)\n', x_err_eq30, err1_eq(end));
fprintf('Położenie max błędu dla N = 30 (Czebyszewa):   x = %.4f (błąd = %.4e)\n\n', x_err_cz30, err1_cz(end));

%% Zadanie 2: Interpolacja funkcjami sklejanymi 3. stopnia (N = 5..60)
N_vec2 = 5:60;
err2_a = zeros(size(N_vec2));
err2_b = zeros(size(N_vec2));
err2_c = zeros(size(N_vec2));

for idx = 1:length(N_vec2)
    N = N_vec2(idx);
    k = 1:N;

    % Trzy rozkłady węzłów w [0, 1]
    xa = linspace(a, b, N);
    xb = 0.5*(1 - cos((k - 1)*pi/(N - 1)));
    xc = ((k - 1)/(N - 1)).^2;

    % Splajny kubiczne
    ya = spline(xa, y_fun(xa), xd);
    yb = spline(xb, y_fun(xb), xd);
    yc = spline(xc, y_fun(xc), xd);

    err2_a(idx) = max(abs(yd - ya));
    err2_b(idx) = max(abs(yd - yb));
    err2_c(idx) = max(abs(yd - yc));

    % Fragment profilu x in [0, 0.05] dla N = 10
    if N == 10
        figure('Name', 'Zad 2 - Fragment profilu [0, 0.05] dla N=10');
        plot(xd, yd, 'k-', 'LineWidth', 1.8); hold on;
        plot(xd, ya, 'r--', 'LineWidth', 1.3);
        plot(xd, yb, 'b-.', 'LineWidth', 1.3);
        plot(xd, yc, 'g-',  'LineWidth', 1.3);
        plot(xa, y_fun(xa), 'ro', xb, y_fun(xb), 'bo', xc, y_fun(xc), 'go', 'MarkerSize', 7, 'LineWidth', 1.2);
        hold off; grid on;
        xlim([0 0.05]);
        xlabel('x'); ylabel('y');
        title('Zad 2: Fragment profilu x \in [0, 0.05] dla N = 10');
        legend('Oryginał y(x)', '(a) równoodległe', '(b) kosinusowe', '(c) kwadratowe', ...
               'Węzły (a)', 'Węzły (b)', 'Węzły (c)', 'Location', 'southeast');
    end
end

figure('Name', 'Zad 2 - Błędy splajnów');
semilogy(N_vec2, err2_a, '-o', N_vec2, err2_b, '-s', N_vec2, err2_c, '-^', 'LineWidth', 1.3);
grid on; xlabel('Liczba węzłów N'); ylabel('Błąd (norma maksimum)');
title('Zad 2: Błąd interpolacji splajnem kubicznym w funkcji N');
legend('(a) równoodległe', '(b) kosinusowe', '(c) kwadratowe', 'Location', 'best');

% Najmniejsze N, dla którego błąd < 1e-3
fprintf('=== ZADANIE 2 ===\n');
rozk_nazwy = {'(a) równoodległe', '(b) kosinusowe', '(c) kwadratowe'};
rozk_bledy = {err2_a, err2_b, err2_c};
for r = 1:3
    pos = find(rozk_bledy{r} < 1e-3, 1, 'first');
    if isempty(pos)
        fprintf('Rozkład %s: brak (błąd nie spadł poniżej 1e-3)\n', rozk_nazwy{r});
    else
        fprintf('Rozkład %s: najmniejsze N = %d (błąd = %.4e)\n', ...
            rozk_nazwy{r}, N_vec2(pos), rozk_bledy{r}(pos));
    end
end
fprintf('\n');

%% Zadanie 3: Aproksymacja zaszumionych pomiarów (M = 40, stopnie n = 1..16)
M = 40;
k = 1:M;
x_m = (k - 1) / (M - 1);
y_m = y_fun(x_m) + 0.004 * sin(53 * k.^2); % zakłócenie (radiany)

n_vec = 1:16;
err3_y    = zeros(size(n_vec)); % norma max względem czystego y w 2001 pkt
err3_dane = zeros(size(n_vec)); % RMSE względem zaszumionych danych w M pkt

for idx = 1:length(n_vec)
    n = n_vec(idx);
    [p, ~, mu] = polyfit(x_m, y_m, n);

    y_apr_d = polyval(p, xd, [], mu);
    y_apr_m = polyval(p, x_m, [], mu);

    err3_y(idx)    = max(abs(yd - y_apr_d));
    err3_dane(idx) = sqrt(mean((y_m - y_apr_m).^2));
end

% (c) Błąd splajnu kubicznego opartego na wszystkich M zakłóconych pomiarach
y_spl_m = spline(x_m, y_m, xd);
err3_spl = max(abs(yd - y_spl_m));

figure('Name', 'Zad 3 - Aproksymacja vs splajn na danych z szumem');
semilogy(n_vec, err3_y, '-o', n_vec, err3_dane, '-s', 'LineWidth', 1.4); hold on;
plot([n_vec(1) n_vec(end)], [err3_spl err3_spl], '--k', 'LineWidth', 1.5);
hold off; grid on;
xlabel('Stopień wielomianu aproksymującego n');
ylabel('Błąd');
title('Zad 3: Błędy aproksymacji wielomianowej i splajnu kubicznego');
legend('Błąd wzgl. czystego y (norma max)', 'Błąd wzgl. danych (RMSE)', ...
       'Splajn kubiczny (błąd wzgl. y)', 'Location', 'best');

[min_ey, i_ey] = min(err3_y);
[min_ed, i_ed] = min(err3_dane);

fprintf('=== ZADANIE 3 ===\n');
fprintf('Najmniejszy błąd względem czystego y: stopień n = %d (błąd = %.4e)\n', n_vec(i_ey), min_ey);
fprintf('Najmniejszy błąd względem danych:     stopień n = %d (błąd = %.4e)\n', n_vec(i_ed), min_ed);
fprintf('Błąd splajnu kubicznego wzgl. y:      %.4e\n', err3_spl);

%% Zadanie 4: Wyjaśnienie zjawisk numerycznych z Zadań 1-3
% ZADANIE 1 (Interpolacja wielomianowa):
% 1. Brak gładkości funkcji przy x = 0: wzór profilu zawiera człon sqrt(x),
%    którego pochodne dążą do nieskończoności przy x -> 0. Zgodnie ze wzorem
%    na błąd interpolacji (konspekt interpolacja, wzór (55), str. 13-15),
%    duże wartości pochodnych wyższych rzędów silnie zwiększają błąd.
% 2. Efekt Rungego dla węzłów równoodległych: przy wzroście liczby węzłów N
%    (stopnia wielomianu) pojawiają się silne oscylacje na brzegach przedziału,
%    gdzie lokalna gęstość węzłów jest najmniejsza (konspekt interpolacja,
%    str. 13-15). Dla N = 30 błąd wielomianu na węzłach równoodległych rośnie
%    gwałtownie, a jego maksimum występuje przy brzegu przedziału.
% 3. Węzły Czebyszewa: zagęszczają węzły przy obu końcach przedziału [0, 1],
%    minimalizując czynnik wielomianu Newtona w błędzie interpolacji (str. 14).
%    Eliminują one wybuch błędu (efekt Rungego), jednak z powodu osobliwości
%    pochodnej sqrt(x) w x = 0 błąd maleje powoli, a maksimum błędu dla N = 30
%    koncentruje się tuż przy krawędzi natarcia (x bliskie 0).
% 4. Uwarunkowanie: użyto centrowania i skalowania [p,~,mu]=polyfit(...),
%    ponieważ klasyczna macierz Vandermonde'a przy wysokim N jest źle
%    uwarunkowana numerycznie (konspekt interpolacja, str. 5-7).
%
% ZADANIE 2 (Funkcje sklejane - splajny kubiczne):
% 1. Splajn kubiczny dzieli przedział na podprzedziały między sąsiednimi
%    węzłami i stosuje w nich wielomiany 3. stopnia z ciągłością 1. i 2.
%    pochodnej (konspekt interpolacja, str. 16-17). Dzięki temu nie występuje
%    globalny efekt Rungego, a problematyczny obszar przy x = 0 (stromy wzrost
%    sqrt(x)) zostaje lokalnie wyizolowany.
% 2. Wpływ rozkładu węzłów: w obszarze x in [0, 0.05] funkcja zmienia się
%    najgwałtowniej. Węzły równoodległe (a) są tam najrzadsze, więc błąd maleje
%    najwolniej. Węzły kosinusowe (b) zagęszczają siatkę na obu brzegach,
%    a węzły kwadratowe (c) x_k = ((k-1)/(N-1))^2 zagęszczają ją najsilniej
%    właśnie przy x = 0 (w nowej zmiennej t = sqrt(x) funkcja staje się
%    wielomianem gładkim), co daje najniższy błąd i najmniejsze wymagane N
%    do osiągnięcia progu 1e-3.
%
% ZADANIE 3 (Aproksymacja vs interpolacja danych z szumem):
% 1. Dane pomiarowe mają postać Y_i = f(x_i) + szum (konspekt aproksymacja,
%    wzór (1), str. 1). Interpolacja (splajn kubiczny) z definicji musi przejść
%    dokładnie przez wszystkie zaszumione punkty, więc odwzorowuje zakłócenia
%    i generuje dodatkowe oscylacje między węzłami (konspekt interpolacja, str. 3).
%    Dlatego jej błąd względem prawdziwego profilu y(x) jest duży.
% 2. Aproksymacja średniokwadratowa nie przechodzi przez węzły, lecz minimalizuje
%    sumę kwadratów residuów, dzięki czemu wygładza szum (konspekt aproksymacja,
%    str. 1-3).
% 3. Rozbieżność między błędem względem danych (RMSE) a błędem względem y(x):
%    - RMSE względem zaszumionych danych maleje monotonicznie ze wzrostem stopnia n,
%      więc osiąga minimum na największym badanym stopniu (n = 16), bo wielomian
%      coraz ściślej dopasowuje się do samych punktów pomiarowych (zbliżając się
%      do interpolacji, konspekt aproksymacja, str. 8).
%    - Błąd względem czystego profilu y(x) najpierw maleje (zbyt niski stopień nie
%      oddaje kształtu profilu - konspekt aproksymacja, Przykład 2, str. 6),
%      osiąga optimum dla pośredniego stopnia n, a dla wyższych stopni znów rośnie,
%      bo wielomian zaczyna odwzorowywać szum zamiast rzeczywistej zależności
%      (przeuczenie / zbliżanie się do interpolacji, str. 8-10).