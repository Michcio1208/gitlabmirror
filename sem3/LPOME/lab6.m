%% Ćwiczenie LP-6 – Wykresy do pytań kontrolnych (Zadania: 10, 13, 14, 25, 26, 27)
% Zapisz jako np. wykresy_LP6.m.
% Każdą sekcję (oznaczoną %%) można uruchomić osobno (Run Section)
% lub uruchomić cały skrypt, aby otworzyć wszystkie okna wykresów.

%% Zadanie 10: Charakterystyki I-U diody idealnej i rzeczywistej krzemowej
% Źródło w instrukcji: Rozdz. 4.3, str. 5-6 (Rys. 5.1a-c); Pyt. 10, str. 30.
% Uwaga: Instrukcja zawiera rysunek poglądowy (Rys. 5.1b) oraz zakres
% U_P = 0,6-0,7 V (bez wzoru analitycznego); krzywa diody rzeczywistej poniżej
% jest poglądowym odwzorowaniem kształtu z Rys. 5.1b dla U_P = 0,65 V.

figure('Name', 'Zadanie 10 - Charakterystyki I-U diod', 'NumberTitle', 'off', 'Color', 'w');

% Dioda idealna (Rys. 5.1a): U_P = 0 V, R_P = 0 Ohm, R_Z = inf
u_ideal = [-2, 0, 0];
i_ideal = [ 0, 0, 50];

% Dioda rzeczywista krzemowa (kształt z Rys. 5.1b, U_P ~ 0.6-0.7 V)
U_P = 0.65;
u_real = linspace(-2, 1.0, 1000);
i_real = zeros(size(u_real));
pos = u_real >= 0;
i_real(~pos) = 0.25 * u_real(~pos);                  % bardzo duża, lecz skończona R_Z
i_real(pos)  = 0.015 * (exp(u_real(pos)/0.105) - 1); % nieliniowe kolano przy U_P
i_real(i_real > 50) = NaN;

% Aproksymacja odcinkowo-liniowa (Rys. 5.1c)
R_P_approx = 7.0; % przykładowa rezystancja dynamiczna [Ohm] (R_P = ctg(alpha))
u_lin = linspace(U_P, 1.0, 200);
i_lin = (u_lin - U_P) / R_P_approx * 1e3; % [mA]
i_lin(i_lin > 50) = NaN;

hold on; grid on; box on;
xline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');

plot(u_ideal, i_ideal, 'r-',  'LineWidth', 2.2, 'DisplayName', 'Dioda idealna (U_P = 0 V, R_P = 0 \Omega, R_Z = \infty)');
plot(u_real,  i_real,  'b-',  'LineWidth', 2.2, 'DisplayName', 'Dioda rzeczywista krzemowa (kształt wg Rys. 5.1b)');
plot(u_lin,   i_lin,   'c--', 'LineWidth', 1.6, 'DisplayName', 'Aproksymacja odcinkowo-liniowa (Rys. 5.1c)');

% Charakterystyczne punkty
plot(0,   0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7, 'DisplayName', 'Punkt (0 V, 0 mA) – próg diody idealnej');
plot(U_P, 0, 'ko', 'MarkerFaceColor', 'y', 'MarkerSize', 7, 'DisplayName', 'Napięcie progowe U_P \approx 0.6-0.7 V (dioda Si)');

text(0.04, 3, '(0 V, 0 mA)', 'Color', 'r', 'FontWeight', 'bold');
text(U_P, -4.5, 'U_P \approx 0.6-0.7 V', 'Color', 'k', 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

xlim([-1.5, 1.1]);
ylim([-8, 50]);
xlabel('Napięcie u [V]');
ylabel('Prąd i [mA]');
title('Zadanie 10: Charakterystyki prądowo-napięciowe diody idealnej i rzeczywistej (Si)');
legend('Location', 'northwest');
hold off;

%% Zadanie 13: Jednopołówkowy przetwornik wartości średniej wyprostowanej (U_P = 0 V, R_P > 0 Ohm)
% Źródło w instrukcji: Rozdz. 4.3, str. 5-9 (Rys. 5.1c, 6.3a, 6.4a, wzory 6-16..6-18);
% Pyt. 13, str. 31 (schemat: katoda po stronie górnego zacisku źródła u(t)).
% Wartości przykładowe do wykreślenia: U_m = 5 V, R_P = 100 Ohm (treść nie narzuca liczb).

figure('Name', 'Zadanie 13 - Przetwornik jednopołówkowy (U_P=0, R_P>0)', 'NumberTitle', 'off', 'Color', 'w');

U_m = 5;            % przykładowa amplituda napięcia wejściowego [V]
R_P = 100;          % przykładowa rezystancja dynamiczna przewodzenia [Ohm]
I_m = U_m / R_P;    % amplituda prądu [A]
I_0 = -(1/pi)*I_m;  % wartość średnia prądu [A] (wzór 6-17 ze znakiem ujemnym)

wt = linspace(0, 4*pi, 2000);
u_in = U_m * sin(wt);

% Dioda przewodzi wyłącznie dla u(t) < 0 (katoda od strony wejścia), U_P = 0 V
i_out = zeros(size(wt));
i_out(u_in < 0) = u_in(u_in < 0) / R_P;

% Charakterystyka przejściowa i = f(u)
u_ch = linspace(-U_m, U_m, 500);
i_ch = zeros(size(u_ch));
i_ch(u_ch < 0) = u_ch(u_ch < 0) / R_P;

subplot(3, 1, 1);
hold on; grid on; box on;
xline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(u_ch, i_ch * 1e3, 'b-', 'LineWidth', 2, 'DisplayName', 'i = u / R_P dla u < 0;  i = 0 dla u \geq 0');
plot(0, 0, 'ro', 'MarkerFaceColor', 'r', 'DisplayName', 'U_P = 0 V');
xlabel('Napięcie wejściowe u [V]');
ylabel('Prąd i [mA]');
title('Zadanie 13a: Charakterystyka przejściowa diody (katoda od wejścia, U_P = 0 V, R_P > 0 \Omega)');
legend('Location', 'northwest');
hold off;

subplot(3, 1, 2);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_in, 'Color', [0 0.5 0], 'LineWidth', 1.8, 'DisplayName', 'u(t) = U_m sin(\omegat)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-U_m*1.2, U_m*1.2]);
xlabel('\omegat [rad]');
ylabel('u(t) [V]');
title('Zadanie 13b: Przebieg czasowy napięcia wejściowego u(t)');
legend('Location', 'northeast');
hold off;

subplot(3, 1, 3);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, i_out * 1e3, 'r-', 'LineWidth', 2, 'DisplayName', 'i(t) – prąd w obwodzie');
yline(I_0 * 1e3,  'b--', 'LineWidth', 1.5, 'DisplayName', sprintf('Wartość średnia I_0 = -I_m/\\pi \\approx %.2f mA', I_0*1e3));
yline(-I_m * 1e3, 'k:',  'LineWidth', 1.2, 'DisplayName', sprintf('-I_m = -U_m/R_P = %.1f mA', -I_m*1e3));
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-I_m*1.25*1e3, I_m*0.35*1e3]);
xlabel('\omegat [rad]');
ylabel('i(t) [mA]');
title('Zadanie 13c: Przebieg czasowy prądu i(t) (dla przykładowych U_m = 5 V, R_P = 100 \Omega)');
legend('Location', 'southeast');
hold off;

%% Zadanie 14: Jednopołówkowy przetwornik diodowy (dioda idealna), u(t) = -2 + 3*sin(wt)
% Źródło w instrukcji: Rozdz. 4.3, str. 5-8 (Rys. 6.2a, wzór 6-16); Pyt. 14, str. 31.

figure('Name', 'Zadanie 14 - Prostownik jednopołówkowy dla u(t) = -2 + 3sin(wt)', 'NumberTitle', 'off', 'Color', 'w');

wt = linspace(0, 4*pi, 2000);
u_we = -2 + 3 * sin(wt);

u_wy_std  = max(u_we, 0); % anoda od strony wejścia (Rys. 6.2a): przewodzi dla u(t) >= 0
u_wy_odwr = min(u_we, 0); % polaryzacja odwrotna (katoda od wejścia): przewodzi dla u(t) <= 0

subplot(2, 1, 1);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we,     'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = -2 + 3sin(\omegat)');
plot(wt, u_wy_std, 'r-',               'LineWidth', 2.2, 'DisplayName', 'u_{wy}(t) – anoda od wejścia (Rys. 6.2a)');
yline(-2, 'k:', 'LineWidth', 1.0, 'DisplayName', 'Składowa stała U_0 = -2 V');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-6, 2.5]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 14: Przetwornik jednopołówkowy (dioda idealna, anoda od wejścia – Rys. 6.2a)');
legend('Location', 'southwest');
hold off;

subplot(2, 1, 2);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we,      'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = -2 + 3sin(\omegat)');
plot(wt, u_wy_odwr, 'b--',              'LineWidth', 2.2, 'DisplayName', 'u_{wy}(t) – polaryzacja odwrotna (katoda od wejścia)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-6, 2.5]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 14 (uzupełnienie): Polaryzacja odwrotna (katoda od wejścia)');
legend('Location', 'southwest');
hold off;

%% Zadanie 25: Szeregowy przetwornik wartości szczytowej (dioda idealna, stan rozwarcia)
% Źródło w instrukcji: Rozdz. 4.4, str. 11 i 14 (Rys. 6.6, 6.7); Pyt. 25, str. 32.
% Amplituda U_m = 8 V; składowa stała: a) U_0 = +2 V, b) U_0 = -2 V; obie polaryzacje diody.

figure('Name', 'Zadanie 25 - Szeregowy przetwornik wartości szczytowej', 'NumberTitle', 'off', 'Color', 'w');

wt = linspace(0, 4*pi, 2000);
U_m = 8;

% Przypadek a) U_0 = +2 V
u_we_a     =  2 + U_m * sin(wt);
u_wy_a_pos =  10 * ones(size(wt)); % anoda od wejścia (Rys. 6.6) -> U_max = +10 V
u_wy_a_neg =  -6 * ones(size(wt)); % katoda od wejścia -> U_min = -6 V

subplot(2, 1, 1);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we_a,     'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = 2 + 8sin(\omegat)');
plot(wt, u_wy_a_pos, 'r-',               'LineWidth', 2.2, 'DisplayName', 'u_{wy}(t) = +10 V (anoda od wejścia, Rys. 6.6)');
plot(wt, u_wy_a_neg, 'b--',              'LineWidth', 2.2, 'DisplayName', 'u_{wy}(t) = -6 V (katoda od wejścia)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-12, 15]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 25a: Przetwornik szeregowy idealny (rozwarcie), U_m = 8 V, U_0 = +2 V');
legend('Location', 'northeast');
hold off;

% Przypadek b) U_0 = -2 V
u_we_b     = -2 + U_m * sin(wt);
u_wy_b_pos =   6 * ones(size(wt)); % anoda od wejścia (Rys. 6.6) -> U_max = +6 V
u_wy_b_neg = -10 * ones(size(wt)); % katoda od wejścia -> U_min = -10 V

subplot(2, 1, 2);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we_b,     'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = -2 + 8sin(\omegat)');
plot(wt, u_wy_b_pos, 'r-',               'LineWidth', 2.2, 'DisplayName', 'u_{wy}(t) = +6 V (anoda od wejścia, Rys. 6.6)');
plot(wt, u_wy_b_neg, 'b--',              'LineWidth', 2.2, 'DisplayName', 'u_{wy}(t) = -10 V (katoda od wejścia)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-14, 13]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 25b: Przetwornik szeregowy idealny (rozwarcie), U_m = 8 V, U_0 = -2 V');
legend('Location', 'northeast');
hold off;

%% Zadanie 26: Równoległy przetwornik wartości szczytowej (dioda idealna, stan rozwarcia)
% Źródło w instrukcji: Rozdz. 4.5, str. 14-16 (Rys. 6.12, 6.13, 6.15); Pyt. 26, str. 32.
% Amplituda U_m = 8 V; składowa stała: a) U_0 = +2 V, b) U_0 = -2 V; obie polaryzacje diody.
% Przetwornik równoległy nie reaguje na składową stałą -> wyjścia w a) i b) są identyczne.

figure('Name', 'Zadanie 26 - Równoległy przetwornik wartości szczytowej', 'NumberTitle', 'off', 'Color', 'w');

wt = linspace(0, 4*pi, 2000);
U_m = 8;

u_we_a =  2 + U_m * sin(wt);
u_we_b = -2 + U_m * sin(wt);

u_wy_anoda_masa  =  U_m + U_m * sin(wt); % anoda przy masie (Rys. 6.12, 6.13): 0..+16 V
u_wy_katoda_masa = -U_m + U_m * sin(wt); % katoda przy masie (Rys. 6.15): -16..0 V

subplot(2, 1, 1);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we_a,           'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = 2 + 8sin(\omegat)');
plot(wt, u_wy_anoda_masa,  'r-',               'LineWidth', 2.0, 'DisplayName', 'u_{wy}(t) = 8 + 8sin(\omegat) (anoda przy masie, Rys. 6.12)');
plot(wt, u_wy_katoda_masa, 'b--',              'LineWidth', 2.0, 'DisplayName', 'u_{wy}(t) = -8 + 8sin(\omegat) (katoda przy masie, Rys. 6.15)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-18, 22]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 26a: Przetwornik równoległy idealny (rozwarcie), U_m = 8 V, U_0 = +2 V');
legend('Location', 'northeast');
hold off;

subplot(2, 1, 2);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we_b,           'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = -2 + 8sin(\omegat)');
plot(wt, u_wy_anoda_masa,  'r-',               'LineWidth', 2.0, 'DisplayName', 'u_{wy}(t) = 8 + 8sin(\omegat) (anoda przy masie, Rys. 6.12)');
plot(wt, u_wy_katoda_masa, 'b--',              'LineWidth', 2.0, 'DisplayName', 'u_{wy}(t) = -8 + 8sin(\omegat) (katoda przy masie, Rys. 6.15)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-18, 22]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 26b: Przetwornik równoległy idealny (rozwarcie), U_m = 8 V, U_0 = -2 V');
legend('Location', 'northeast');
hold off;

%% Zadanie 27: Idealne przetworniki wartości szczytowej (szeregowy i równoległy) dla u(t) = 5 + 10*sin(wt)
% Źródło w instrukcji: Rozdz. 4.4, str. 11 i 14 (Rys. 6.6, 6.7);
% Rozdz. 4.5, str. 14-16 (Rys. 6.12, 6.13, 6.15); Pyt. 27, str. 32.

figure('Name', 'Zadanie 27 - Przetworniki szeregowy i równoległy dla u(t)=5+10sin(wt)', 'NumberTitle', 'off', 'Color', 'w');

wt = linspace(0, 4*pi, 2000);
u_we = 5 + 10 * sin(wt);

% Przetwornik szeregowy idealny (stan rozwarcia)
u_wy_szer_pos = 15 * ones(size(wt)); % anoda od wejścia (Rys. 6.6)
u_wy_szer_neg = -5 * ones(size(wt)); % katoda od wejścia (polaryzacja odwrotna)

% Przetwornik równoległy idealny (stan rozwarcia)
u_wy_rown_pos =  10 + 10 * sin(wt);  % anoda przy masie (Rys. 6.12): 0..+20 V
u_wy_rown_neg = -10 + 10 * sin(wt);  % katoda przy masie (Rys. 6.15): -20..0 V

subplot(2, 1, 1);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we,          'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = 5 + 10sin(\omegat)');
plot(wt, u_wy_szer_pos, 'r-',               'LineWidth', 2.2, 'DisplayName', 'u_{wy}(t) = +15 V (szeregowy, anoda od wejścia – Rys. 6.6)');
plot(wt, u_wy_szer_neg, 'b--',              'LineWidth', 1.8, 'DisplayName', 'u_{wy}(t) = -5 V (szeregowy, katoda od wejścia)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-8, 22]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 27a: Przetwornik szeregowy idealny dla u(t) = 5 + 10sin(\omegat) [V]');
legend('Location', 'northeast');
hold off;

subplot(2, 1, 2);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.8, 'HandleVisibility', 'off');
plot(wt, u_we,          'Color', [0 0.5 0], 'LineWidth', 1.6, 'DisplayName', 'u_{we}(t) = 5 + 10sin(\omegat)');
plot(wt, u_wy_rown_pos, 'r-',               'LineWidth', 2.0, 'DisplayName', 'u_{wy}(t) = 10 + 10sin(\omegat) (anoda przy masie – Rys. 6.12)');
plot(wt, u_wy_rown_neg, 'b--',              'LineWidth', 2.0, 'DisplayName', 'u_{wy}(t) = -10 + 10sin(\omegat) (katoda przy masie – Rys. 6.15)');
xticks(0:pi:4*pi);
xticklabels({'0', '\pi', '2\pi', '3\pi', '4\pi'});
xlim([0, 4*pi]);
ylim([-23, 28]);
xlabel('\omegat [rad]');
ylabel('Napięcie [V]');
title('Zadanie 27b: Przetwornik równoległy idealny dla u(t) = 5 + 10sin(\omegat) [V]');
legend('Location', 'northeast');
hold off;
%%
%% Przetwornik równoległy wartości szczytowej: przypadek U_m > |U_0|
% Źródła w instrukcji LP-6 (v. 2.0):
% - Rozdz. 4.3, str. 6 (U_P = 0.6..0.7 V dla diody krzemowej)
% - Rozdz. 4.5, str. 14-16 (Rys. 6.12, 6.13, 6.14, 6.15)
% - Zad. 3.4, str. 28-29 (parametry: f = 1 kHz, U_pp = 5 V -> U_m = 2.5 V, U_0 = 1 V)

clear; clc;

% --- Parametry sygnału i diody (możesz dowolnie zmieniać przy zachowaniu U_m > |U_0|) ---
U_m = 2.5;      % amplituda składowej przemiennej [V]
U_0 = 1.0;      % składowa stała [V] (|U_0| < U_m)
f   = 1e3;      % częstotliwość sygnału [Hz]
U_P = 0.6;      % napięcie progowe diody krzemowej [V]

t    = linspace(0, 3e-3, 2000); % 3 okresy dla f = 1 kHz [s]
t_ms = t * 1e3;                 % oś czasu [ms]

% --- Sygnał wejściowy ---
u_we = U_0 + U_m * sin(2 * pi * f * t);

% --- Sygnały wyjściowe: przetwornik równoległy idealny (rozwarcie, U_P = 0 V) ---
u_wy_id_anoda  =  U_m + U_m * sin(2 * pi * f * t); % anoda przy masie (Rys. 6.12, 6.13)
u_wy_id_katoda = -U_m + U_m * sin(2 * pi * f * t); % katoda przy masie (Rys. 6.15)

% --- Sygnały wyjściowe: dioda rzeczywista (rozwarcie, U_P > 0 V) ---
u_wy_rz_anoda  =  (U_m - U_P) + U_m * sin(2 * pi * f * t); % anoda przy masie (Rys. 6.14)
u_wy_rz_katoda = -(U_m - U_P) + U_m * sin(2 * pi * f * t); % katoda przy masie

% --- Rysowanie wykresów ---
figure('Name', 'Przetwornik równoległy (U_m > |U_0|)', 'NumberTitle', 'off', 'Color', 'w');

% Wykres 1: Przypadek idealny (U_P = 0 V)
subplot(2, 1, 1);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.9, 'HandleVisibility', 'off');

plot(t_ms, u_we,           'Color', [0 0.5 0], 'LineWidth', 1.7, ...
    'DisplayName', sprintf('u_{we}(t) = %g + %gsin(\\omegat) (U_m > |U_0|)', U_0, U_m));
plot(t_ms, u_wy_id_anoda,  'r-',               'LineWidth', 2.1, ...
    'DisplayName', sprintf('u_{wy}(t) idealny – anoda przy masie (Rys. 6.12), U_{sr} = +%g V', U_m));
plot(t_ms, u_wy_id_katoda, 'b--',              'LineWidth', 2.1, ...
    'DisplayName', sprintf('u_{wy}(t) idealny – katoda przy masie (Rys. 6.15), U_{sr} = -%g V', U_m));

yline( U_m, 'r:', 'LineWidth', 1.1, 'HandleVisibility', 'off');
yline(-U_m, 'b:', 'LineWidth', 1.1, 'HandleVisibility', 'off');

xlim([0, 3]);
ylim([-6.2, 7.2]);
xlabel('Czas t [ms]');
ylabel('Napięcie u [V]');
title(sprintf('Przetwornik równoległy idealny (U_P = 0 V, rozwarcie) dla U_m = %g V > U_0 = %g V', U_m, U_0));
legend('Location', 'northeast');
hold off;

% Wykres 2: Przypadek rzeczywisty (U_P = 0.6 V)
subplot(2, 1, 2);
hold on; grid on; box on;
yline(0, 'k-', 'LineWidth', 0.9, 'HandleVisibility', 'off');

plot(t_ms, u_we,           'Color', [0 0.5 0], 'LineWidth', 1.7, ...
    'DisplayName', sprintf('u_{we}(t) = %g + %gsin(\\omegat)', U_0, U_m));
plot(t_ms, u_wy_rz_anoda,  'r-',               'LineWidth', 2.1, ...
    'DisplayName', sprintf('u_{wy}(t) rzeczywisty – anoda przy masie (Rys. 6.14), min = -%g V', U_P));
plot(t_ms, u_wy_rz_katoda, 'b--',              'LineWidth', 2.1, ...
    'DisplayName', sprintf('u_{wy}(t) rzeczywisty – katoda przy masie, max = +%g V', U_P));

yline(-U_P, 'r:', 'LineWidth', 1.1, ...
    'DisplayName', sprintf('Przekroczenie osi 0 V o \\pm U_P = \\pm %g V', U_P));
yline( U_P, 'b:', 'LineWidth', 1.1, 'HandleVisibility', 'off');

xlim([0, 3]);
ylim([-5.8, 6.8]);
xlabel('Czas t [ms]');
ylabel('Napięcie u [V]');
title(sprintf('Przetwornik równoległy z diodą rzeczywistą (U_P = %g V, rozwarcie) dla U_m = %g V > U_0 = %g V', U_P, U_m, U_0));
legend('Location', 'northeast');
hold off;