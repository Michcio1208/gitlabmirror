clear; clc; close all;

%% Parametry wspólne (Zadanie domowe 1.1)
A = 0.5;          % amplituda [V]
f0 = 2;           % częstotliwość podstawowa [kHz]
n = 0:10;         % numery harmonicznych (0 do 20 kHz)
f = n * f0;       % oś częstotliwości [kHz]
n_pos = 1:10;

%% 1. Sygnał prostokątny d = 0.5 (wzór 1.26)
d1 = 0.5;
X1 = [A*(2*d1 - 1), (2*A*sin(pi*n_pos*d1)./(pi*n_pos)) .* exp(-1j*pi*n_pos*d1)];
X1(abs(X1) < 1e-12) = 0;

A1 = abs(X1);
phi1 = rad2deg(angle(X1));
phi1(A1 == 0) = NaN; % brak prążka fazy dla zerowej amplitudy
THD1 = sqrt(sum(A1(3:end).^2)) / A1(2) * 100;

figure('Name', 'Zad 1.1 - Prostokątny d=0.5');
subplot(2,1,1);
stem(f, A1, 'b', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
grid on; xlim([-0.5 20.5]); xticks(0:2:20);
xlabel('Częstotliwość f [kHz]'); ylabel('Amplituda A_n [V]');
title(sprintf('Sygnał prostokątny (d = 0.5) - widmo amplitudowe (THD = %.2f%%)', THD1));
legend('Widmo amplitudowe A_n', 'Location', 'northeast');

subplot(2,1,2);
stem(f, phi1, 'r', 'LineWidth', 1.5, 'MarkerFaceColor', 'r');
grid on; xlim([-0.5 20.5]); ylim([-180 180]); xticks(0:2:20); yticks(-180:45:180);
xlabel('Częstotliwość f [kHz]'); ylabel('Faza \phi_n [^\circ]');
title('Sygnał prostokątny (d = 0.5) - widmo fazowe');
legend('Widmo fazowe \phi_n', 'Location', 'northeast');

%% 2. Sygnał prostokątny d = 0.2 (wzór 1.26)
d2 = 0.2;
X2 = [A*(2*d2 - 1), (2*A*sin(pi*n_pos*d2)./(pi*n_pos)) .* exp(-1j*pi*n_pos*d2)];
X2(abs(X2) < 1e-12) = 0;

A2 = abs(X2);
phi2 = rad2deg(angle(X2));
phi2(A2 == 0) = NaN;
THD2 = sqrt(sum(A2(3:end).^2)) / A2(2) * 100;

figure('Name', 'Zad 1.1 - Prostokątny d=0.2');
subplot(2,1,1);
stem(f, A2, 'b', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
grid on; xlim([-0.5 20.5]); xticks(0:2:20);
xlabel('Częstotliwość f [kHz]'); ylabel('Amplituda A_n [V]');
title(sprintf('Sygnał prostokątny (d = 0.2) - widmo amplitudowe (THD = %.2f%%)', THD2));
legend('Widmo amplitudowe A_n', 'Location', 'northeast');

subplot(2,1,2);
stem(f, phi2, 'r', 'LineWidth', 1.5, 'MarkerFaceColor', 'r');
grid on; xlim([-0.5 20.5]); ylim([-200 200]); xticks(0:2:20); yticks(-180:36:180);
xlabel('Częstotliwość f [kHz]'); ylabel('Faza \phi_n [^\circ]');
title('Sygnał prostokątny (d = 0.2) - widmo fazowe');
legend('Widmo fazowe \phi_n', 'Location', 'northeast');

%% 3. Sygnał trójkątny d = 0.5 (wzór 1.29)
d3 = 0.5;
X3 = [0, -1j * (A * sin(pi*n_pos*d3)) ./ (pi^2 * n_pos.^2 * d3 * (1 - d3))];
X3(abs(X3) < 1e-12) = 0;

A3 = abs(X3);
phi3 = rad2deg(angle(X3));
phi3(A3 == 0) = NaN;
THD3 = sqrt(sum(A3(3:end).^2)) / A3(2) * 100;

figure('Name', 'Zad 1.1 - Trójkątny d=0.5');
subplot(2,1,1);
stem(f, A3, 'b', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
grid on; xlim([-0.5 20.5]); xticks(0:2:20);
xlabel('Częstotliwość f [kHz]'); ylabel('Amplituda A_n [V]');
title(sprintf('Sygnał trójkątny (d = 0.5) - widmo amplitudowe (THD = %.2f%%)', THD3));
legend('Widmo amplitudowe A_n', 'Location', 'northeast');

subplot(2,1,2);
stem(f, phi3, 'r', 'LineWidth', 1.5, 'MarkerFaceColor', 'r');
grid on; xlim([-0.5 20.5]); ylim([-180 180]); xticks(0:2:20); yticks(-180:45:180);
xlabel('Częstotliwość f [kHz]'); ylabel('Faza \phi_n [^\circ]');
title('Sygnał trójkątny (d = 0.5) - widmo fazowe');
legend('Widmo fazowe \phi_n', 'Location', 'northeast');

%% 4. Sygnał AM (Zadanie domowe 1.3, wzór 1.41)
F0 = 2.0;         % częstotliwość nośna [kHz]
f0_am = 0.2;      % częstotliwość modulująca [kHz]
m = 0.5;          % głębokość modulacji

% Widmo dla dodatnich częstotliwości (dla dwustronnego dodaj ujemne odbicie)
f_am = [F0 - f0_am, F0, F0 + f0_am];
A_am = [m*A/4, A/2, m*A/4];

figure('Name', 'Zad 1.3 - Widmo AM');
stem(f_am, A_am, 'k', 'LineWidth', 1.5, 'MarkerFaceColor', 'k');
grid on; xlim([0 3]); ylim([0 0.3]); xticks(0:0.2:3);
xlabel('Częstotliwość f [kHz]'); ylabel('Amplituda |Y| [V]');
title('Widmo amplitudowe sygnału AM (F_0 = 2 kHz, f_0 = 200 Hz, A = 0.5 V, m = 0.5)');
legend('Prążki widma AM (nośna i wstęgi boczne)', 'Location', 'northeast');

%% Wypisanie wartości THD w konsoli
fprintf('THD (prostokątny d=0.5): %.2f%%\n', THD1);
fprintf('THD (prostokątny d=0.2): %.2f%%\n', THD2);
fprintf('THD (trójkątny d=0.5):   %.2f%%\n', THD3)