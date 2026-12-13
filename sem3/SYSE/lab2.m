%% ========================================================================
%  ZADANIE 2.1 - FILTR RC - WYKRES 1: Charakterystyka amplitudowa A(f)
% =========================================================================
Rwy = 50;
R = 5e3;
C = 22e-9;

f = linspace(0, 12e3, 2000);       % zakres częstotliwości [Hz]
f0 = [0.5, 1, 2, 4, 6, 10] * 1e3;  % punkty z zadania [Hz]

H_RC = @(freq) (1j*2*pi*freq*R*C) ./ (1 + 1j*2*pi*freq*(Rwy+R)*C);
A_f  = abs(H_RC(f));
A_f0 = abs(H_RC(f0));

figure('Name', 'Zad 2.1 - Filtr RC: A(f)');
plot(f/1e3, A_f, 'b-', 'LineWidth', 1.8); hold on;
plot(f0/1e3, A_f0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

for k = 1:length(f0)
    text(f0(k)/1e3, A_f0(k) - 0.055, sprintf('(%.1f; %.4f)', f0(k)/1e3, A_f0(k)), ...
        'HorizontalAlignment', 'center', 'FontSize', 8, 'Color', 'r');
end

grid on;
ylim([0 1.1]);
xlabel('Częstotliwość f [kHz]');
ylabel('Amplituda A(f) [-]');
title('Zadanie 2.1 (Filtr RC): Charakterystyka amplitudowa A(f)');
legend('A(f) teoretyczna', 'Punkty dla f_0', 'Location', 'southeast');

%% ========================================================================
%  ZADANIE 2.1 - FILTR RC - WYKRES 2: Charakterystyka fazowa phi(f)
% =========================================================================
Rwy = 50;
R = 5e3;
C = 22e-9;

f = linspace(1, 12e3, 2000);       % od 1 Hz, aby uniknąć nieciągłości w f = 0
f0 = [0.5, 1, 2, 4, 6, 10] * 1e3;

H_RC = @(freq) (1j*2*pi*freq*R*C) ./ (1 + 1j*2*pi*freq*(Rwy+R)*C);
phi_deg  = rad2deg(angle(H_RC(f)));
phi_f0_r = angle(H_RC(f0));
phi_f0_d = rad2deg(phi_f0_r);

figure('Name', 'Zad 2.1 - Filtr RC: phi(f)');
plot(f/1e3, phi_deg, 'b-', 'LineWidth', 1.8); hold on;
plot(f0/1e3, phi_f0_d, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

for k = 1:length(f0)
    text(f0(k)/1e3 + 0.15, phi_f0_d(k) + 3.5, ...
        sprintf('%.2f° (%.2f rad)', phi_f0_d(k), phi_f0_r(k)), ...
        'FontSize', 8, 'Color', 'r');
end

grid on;
ylim([0 95]);
xlabel('Częstotliwość f [kHz]');
ylabel('Faza \phi(f) [^\circ]');
title('Zadanie 2.1 (Filtr RC): Charakterystyka fazowa \phi(f)');
legend('\phi(f) teoretyczna', 'Punkty dla f_0', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 2.1 - FILTR RC - WYKRES 3: Krzywa Nyquista
% =========================================================================
Rwy = 50;
R = 5e3;
C = 22e-9;

f_pos = logspace(0, 6, 3000);      % f > 0
f_neg = -f_pos;                    % f < 0
f0 = [0.5, 1, 2, 4, 6, 10] * 1e3;

H_RC = @(freq) (1j*2*pi*freq*R*C) ./ (1 + 1j*2*pi*freq*(Rwy+R)*C);
H_pos = H_RC(f_pos);
H_neg = H_RC(f_neg);
H_f0  = H_RC(f0);

figure('Name', 'Zad 2.1 - Filtr RC: Krzywa Nyquista');
plot(real(H_pos), imag(H_pos), 'b-', 'LineWidth', 1.8); hold on;
plot(real(H_neg), imag(H_neg), 'b--', 'LineWidth', 1.2);
plot(real(H_f0), imag(H_f0), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

for k = 1:length(f0)
    text(real(H_f0(k)), imag(H_f0(k)) + 0.045, ...
        sprintf('%.1f kHz\n(%.2f; %.2f)', f0(k)/1e3, real(H_f0(k)), imag(H_f0(k))), ...
        'HorizontalAlignment', 'center', 'FontSize', 7.5, 'Color', 'r');
end

grid on; axis equal;
xlim([-0.1 1.15]); ylim([-0.6 0.65]);
xline(0, 'k-'); yline(0, 'k-');
xlabel('Re\{H(f)\}');
ylabel('Im\{H(f)\}');
title('Zadanie 2.1 (Filtr RC): Krzywa Nyquista');
legend('f > 0', 'f < 0', 'Punkty dla f_0', 'Location', 'southeast');

%% ========================================================================
%  ZADANIE 2.1 - FILTR RC - WYKRES 4: Odpowiedź skokowa k(t)
% =========================================================================
Rwy = 50;
R = 5e3;
C = 22e-9;

tau_RC = (Rwy + R) * C;
K_RC   = R / (Rwy + R);            % max{k(t)}
t_10   = tau_RC * log(10);         % czas osiągnięcia 10% wartości maksymalnej
k_10   = 0.1 * K_RC;

t = linspace(-50e-6, 600e-6, 2000);
u_skok = double(t >= 0);
k_RC   = K_RC * exp(-t / tau_RC) .* u_skok;

figure('Name', 'Zad 2.1 - Filtr RC: Odpowiedź skokowa');
plot(t*1e6, u_skok, 'k--', 'LineWidth', 1.2); hold on;
plot(t*1e6, k_RC, 'b-', 'LineWidth', 1.8);
plot(0, K_RC, 'gs', 'MarkerFaceColor', 'g', 'MarkerSize', 7);
plot(t_10*1e6, k_10, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);

% Linie pomocnicze dla t_10%
plot([t_10*1e6, t_10*1e6], [0, k_10], 'r:', 'LineWidth', 1.2);
plot([0, t_10*1e6], [k_10, k_10], 'r:', 'LineWidth', 1.2);

text(15, K_RC - 0.04, sprintf('max\\{k(t)\\} = %.4f', K_RC), 'Color', [0 0.5 0], 'FontSize', 9);
text(t_10*1e6 + 15, k_10 + 0.06, sprintf('t_{10%%} = %.2f \\mus\nk = %.4f', t_10*1e6, k_10), ...
    'Color', 'r', 'FontSize', 9);

grid on;
xlim([-50 600]); ylim([-0.05 1.12]);
xlabel('Czas t [\mus]');
ylabel('Amplituda [V]');
title('Zadanie 2.1 (Filtr RC): Odpowiedź skokowa k(t)');
legend('Skok jednostkowy 1(t)', 'Odpowiedź skokowa k_{RC}(t)', ...
    'max\{k(t)\}', 'Punkt t_{10%}', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 2.1 - FILTR RL - WYKRES 5: Charakterystyka amplitudowa A(f)
% =========================================================================
Rwy = 50;
R = 100;
L = 10e-3;

f = linspace(0, 12e3, 2000);
f0 = [0.5, 1, 2, 4, 6, 10] * 1e3;

H_RL = @(freq) R ./ ((Rwy + R) + 1j*2*pi*freq*L);
A_f  = abs(H_RL(f));
A_f0 = abs(H_RL(f0));

figure('Name', 'Zad 2.1 - Filtr RL: A(f)');
plot(f/1e3, A_f, 'b-', 'LineWidth', 1.8); hold on;
plot(f0/1e3, A_f0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

for k = 1:length(f0)
    text(f0(k)/1e3 + 0.15, A_f0(k) + 0.035, sprintf('(%.1f; %.4f)', f0(k)/1e3, A_f0(k)), ...
        'FontSize', 8, 'Color', 'r');
end

grid on;
ylim([0 0.8]);
xlabel('Częstotliwość f [kHz]');
ylabel('Amplituda A(f) [-]');
title('Zadanie 2.1 (Filtr RL): Charakterystyka amplitudowa A(f)');
legend('A(f) teoretyczna', 'Punkty dla f_0', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 2.1 - FILTR RL - WYKRES 6: Charakterystyka fazowa phi(f)
% =========================================================================
Rwy = 50;
R = 100;
L = 10e-3;

f = linspace(0, 12e3, 2000);
f0 = [0.5, 1, 2, 4, 6, 10] * 1e3;

H_RL = @(freq) R ./ ((Rwy + R) + 1j*2*pi*freq*L);
phi_deg  = rad2deg(angle(H_RL(f)));
phi_f0_r = angle(H_RL(f0));
phi_f0_d = rad2deg(phi_f0_r);

figure('Name', 'Zad 2.1 - Filtr RL: phi(f)');
plot(f/1e3, phi_deg, 'b-', 'LineWidth', 1.8); hold on;
plot(f0/1e3, phi_f0_d, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

for k = 1:length(f0)
    text(f0(k)/1e3 + 0.15, phi_f0_d(k) + 3.5, ...
        sprintf('%.2f° (%.2f rad)', phi_f0_d(k), phi_f0_r(k)), ...
        'FontSize', 8, 'Color', 'r');
end

grid on;
ylim([-90 5]);
xlabel('Częstotliwość f [kHz]');
ylabel('Faza \phi(f) [^\circ]');
title('Zadanie 2.1 (Filtr RL): Charakterystyka fazowa \phi(f)');
legend('\phi(f) teoretyczna', 'Punkty dla f_0', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 2.1 - FILTR RL - WYKRES 7: Krzywa Nyquista
% =========================================================================
Rwy = 50;
R = 100;
L = 10e-3;

f_pos = logspace(0, 6, 3000);
f_neg = -f_pos;
f0 = [0.5, 1, 2, 4, 6, 10] * 1e3;

H_RL = @(freq) R ./ ((Rwy + R) + 1j*2*pi*freq*L);
H_pos = H_RL(f_pos);
H_neg = H_RL(f_neg);
H_f0  = H_RL(f0);

figure('Name', 'Zad 2.1 - Filtr RL: Krzywa Nyquista');
plot(real(H_pos), imag(H_pos), 'b-', 'LineWidth', 1.8); hold on;
plot(real(H_neg), imag(H_neg), 'b--', 'LineWidth', 1.2);
plot(real(H_f0), imag(H_f0), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

for k = 1:length(f0)
    text(real(H_f0(k)), imag(H_f0(k)) - 0.04, ...
        sprintf('%.1f kHz\n(%.2f; %.2f)', f0(k)/1e3, real(H_f0(k)), imag(H_f0(k))), ...
        'HorizontalAlignment', 'center', 'FontSize', 7.5, 'Color', 'r');
end

grid on; axis equal;
xlim([-0.1 0.8]); ylim([-0.45 0.4]);
xline(0, 'k-'); yline(0, 'k-');
xlabel('Re\{H(f)\}');
ylabel('Im\{H(f)\}');
title('Zadanie 2.1 (Filtr RL): Krzywa Nyquista');
legend('f > 0', 'f < 0', 'Punkty dla f_0', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 2.1 - FILTR RL - WYKRES 8: Odpowiedź skokowa k(t)
% =========================================================================
Rwy = 50;
R = 100;
L = 10e-3;

tau_RL = L / (Rwy + R);
K_RL   = R / (Rwy + R);            % max{k(t)} = 2/3
t_90   = tau_RL * log(10);         % czas osiągnięcia 90% wartości maksymalnej
k_90   = 0.9 * K_RL;

t = linspace(-50e-6, 500e-6, 2000);
u_skok = double(t >= 0);
k_RL   = K_RL * (1 - exp(-t / tau_RL)) .* u_skok;

figure('Name', 'Zad 2.1 - Filtr RL: Odpowiedź skokowa');
plot(t*1e6, u_skok, 'k--', 'LineWidth', 1.2); hold on;
plot(t*1e6, k_RL, 'b-', 'LineWidth', 1.8);
yline(K_RL, 'g--', 'LineWidth', 1.2);
plot(t_90*1e6, k_90, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);

% Linie pomocnicze dla t_90%
plot([t_90*1e6, t_90*1e6], [0, k_90], 'r:', 'LineWidth', 1.2);
plot([0, t_90*1e6], [k_90, k_90], 'r:', 'LineWidth', 1.2);

text(310, K_RL + 0.045, sprintf('max\\{k(t)\\} = %.4f', K_RL), 'Color', [0 0.5 0], 'FontSize', 9);
text(t_90*1e6 + 15, k_90 - 0.12, sprintf('t_{90%%} = %.2f \\mus\nk = %.4f', t_90*1e6, k_90), ...
    'Color', 'r', 'FontSize', 9);

grid on;
xlim([-50 500]); ylim([-0.05 1.12]);
xlabel('Czas t [\mus]');
ylabel('Amplituda [V]');
title('Zadanie 2.1 (Filtr RL): Odpowiedź skokowa k(t)');
legend('Skok jednostkowy 1(t)', 'Odpowiedź skokowa k_{RL}(t)', ...
    'Asymptota max\{k(t)\}', 'Punkt t_{90%}', 'Location', 'southeast');

%% ========================================================================
%  ZADANIE 2.2 - FILTR RLC (Rys. 2.9) - WYKRES 9: Charakterystyka amplitudowa
% =========================================================================
Rwy = 50;
R = 50;
Rc = Rwy + R;
L = 10e-3;
C = 47e-9;

f = linspace(0, 15e3, 4000);
H_22 = @(freq) 1 ./ ((1 - (2*pi*freq).^2*L*C) + 1j*2*pi*freq*Rc*C);

f_max = sqrt(1/(L*C) - Rc^2/(2*L^2)) / (2*pi);
A_f   = abs(H_22(f));
A_max = abs(H_22(f_max));

figure('Name', 'Zad 2.2 - Filtr RLC: A(f)');
plot(f/1e3, A_f, 'b-', 'LineWidth', 1.8); hold on;
plot(f_max/1e3, A_max, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
plot([f_max/1e3, f_max/1e3], [0, A_max], 'r:', 'LineWidth', 1.2);
plot([0, f_max/1e3], [A_max, A_max], 'r:', 'LineWidth', 1.2);

text(f_max/1e3 + 0.4, A_max - 0.25, ...
    sprintf('f_{max} = %.2f Hz (%.4f kHz)\nA(f_{max}) = %.4f', f_max, f_max/1e3, A_max), ...
    'Color', 'r', 'FontSize', 9);

grid on;
ylim([0 5.2]);
xlabel('Częstotliwość f [kHz]');
ylabel('Amplituda A(f) [-]');
title('Zadanie 2.2 (Filtr RLC, rys. 2.9): Charakterystyka amplitudowa A(f)');
legend('A(f) teoretyczna', 'Maksimum (f_{max}, A(f_{max}))', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 2.2 - FILTR RLC (Rys. 2.9) - WYKRES 10: Charakterystyka fazowa
% =========================================================================
Rwy = 50;
R = 50;
Rc = Rwy + R;
L = 10e-3;
C = 47e-9;

f = linspace(0, 15e3, 4000);
% Ciągła faza w przedziale [-180°, 0°] (poprzez -atan2 mianownika)
phi_22 = @(freq) -atan2(2*pi*freq*Rc*C, 1 - (2*pi*freq).^2*L*C);

f_max = sqrt(1/(L*C) - Rc^2/(2*L^2)) / (2*pi);
phi_f_deg   = rad2deg(phi_22(f));
phi_max_rad = phi_22(f_max);
phi_max_deg = rad2deg(phi_max_rad);

figure('Name', 'Zad 2.2 - Filtr RLC: phi(f)');
plot(f/1e3, phi_f_deg, 'b-', 'LineWidth', 1.8); hold on;
plot(f_max/1e3, phi_max_deg, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
plot([f_max/1e3, f_max/1e3], [-180, phi_max_deg], 'r:', 'LineWidth', 1.2);
plot([0, f_max/1e3], [phi_max_deg, phi_max_deg], 'r:', 'LineWidth', 1.2);

text(f_max/1e3 + 0.4, phi_max_deg + 14, ...
    sprintf('f_{max} = %.2f Hz\n\\phi(f_{max}) = %.2f° (%.4f rad)', f_max, phi_max_deg, phi_max_rad), ...
    'Color', 'r', 'FontSize', 9);

grid on;
ylim([-185 5]);
yticks(-180:30:0);
xlabel('Częstotliwość f [kHz]');
ylabel('Faza \phi(f) [^\circ]');
title('Zadanie 2.2 (Filtr RLC, rys. 2.9): Charakterystyka fazowa \phi(f)');
legend('\phi(f) teoretyczna', 'Punkt (f_{max}, \phi(f_{max}))', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 2.3 - FILTR PASMOWO-ZAPOROWY RLC - WYKRES 11: Charakterystyka A(f)
% =========================================================================
Rwy = 50;
R = 50;
Rc = Rwy + R;
L = 10e-3;
f0_target = 2e3;                           % 2 kHz
C = 1 / (4 * pi^2 * f0_target^2 * L);      % ~633.26 nF

f = linspace(0, 6e3, 4000);
H_23 = @(freq) (1 - (2*pi*freq).^2*L*C) ./ ...
               ((1 - (2*pi*freq).^2*L*C) + 1j*2*pi*freq*Rc*C);

A_f = abs(H_23(f));

figure('Name', 'Zad 2.3 - Filtr RLC zaporowy: A(f)');
plot(f/1e3, A_f, 'b-', 'LineWidth', 1.8); hold on;
plot(f0_target/1e3, 0, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 7);
xline(f0_target/1e3, 'r:', 'LineWidth', 1.2);

text(f0_target/1e3 + 0.15, 0.12, ...
    sprintf('f_0 = %.1f kHz, A(f_0) = 0\nC = %.2f nF', f0_target/1e3, C*1e9), ...
    'Color', 'r', 'FontSize', 9);

grid on;
ylim([-0.05 1.1]);
xlabel('Częstotliwość f [kHz]');
ylabel('Amplituda A(f) [-]');
title('Zadanie 2.3 (Filtr pasmowo-zaporowy RLC, rys. 2.10): Charakterystyka A(f)');
legend('A(f) teoretyczna', 'Zero charakterystyki f_0 = 2 kHz', 'Location', 'southeast');

%% ========================================================================
%  ZADANIE 2.3 - FILTR PASMOWO-ZAPOROWY RLC - WYKRES 12: Charakterystyka phi(f)
% =========================================================================
Rwy = 50;
R = 50;
Rc = Rwy + R;
L = 10e-3;
f0_target = 2e3;
C = 1 / (4 * pi^2 * f0_target^2 * L);

% Rozdzielamy zakres przed i po f0, aby nie rysować pionowej kreski w punkcie skoku fazy
f_lewo  = linspace(0, f0_target - 1, 2000);
f_prawo = linspace(f0_target + 1, 6e3, 2000);

H_23 = @(freq) (1 - (2*pi*freq).^2*L*C) ./ ...
               ((1 - (2*pi*freq).^2*L*C) + 1j*2*pi*freq*Rc*C);

phi_lewo  = rad2deg(angle(H_23(f_lewo)));
phi_prawo = rad2deg(angle(H_23(f_prawo)));

figure('Name', 'Zad 2.3 - Filtr RLC zaporowy: phi(f)');
plot(f_lewo/1e3, phi_lewo, 'b-', 'LineWidth', 1.8); hold on;
plot(f_prawo/1e3, phi_prawo, 'b-', 'LineWidth', 1.8, 'HandleVisibility', 'off');
xline(f0_target/1e3, 'r--', 'LineWidth', 1.2);
plot([f0_target/1e3, f0_target/1e3], [-90, 90], 'ro', 'MarkerSize', 6, 'LineWidth', 1.5);

text(f0_target/1e3 + 0.15, -75, 'Skok fazy o +180^\circ przy f_0 = 2 kHz', ...
    'Color', 'r', 'FontSize', 9);

grid on;
ylim([-100 100]);
yticks(-90:30:90);
xlabel('Częstotliwość f [kHz]');
ylabel('Faza \phi(f) [^\circ]');
title('Zadanie 2.3 (Filtr pasmowo-zaporowy RLC, rys. 2.10): Charakterystyka fazowa \phi(f)');
legend('\phi(f) teoretyczna', 'f_0 = 2 kHz', 'Granice skoku fazy (\pm90^\circ)', 'Location', 'southeast');

%% ========================================================================
%  ZADANIE 2.3 - WYKRES 13: Rozkład zer i biegunów transmitancji H(s)
% =========================================================================
Rwy = 50;
R = 50;
Rc = Rwy + R;
L = 10e-3;
f0_target = 2e3;
C = 1 / (4 * pi^2 * f0_target^2 * L);

L_poly = [L*C, 0, 1];              % wielomian licznika L(s)
M_poly = [L*C, Rc*C, 1];           % wielomian mianownika M(s)

zera    = roots(L_poly);           % s_z = +- j * 2*pi*f0
bieguny = roots(M_poly);

figure('Name', 'Zad 2.3 - Zera i bieguny H(s)');
plot(real(zera)/1e3, imag(zera)/1e3, 'bo', 'MarkerSize', 9, 'LineWidth', 2); hold on;
plot(real(bieguny)/1e3, imag(bieguny)/1e3, 'rx', 'MarkerSize', 9, 'LineWidth', 2);
xline(0, 'k-'); yline(0, 'k-');

text(real(zera(1))/1e3 + 0.4, imag(zera(1))/1e3, ...
    sprintf('s_{z1} = +j%.2f\\cdot10^3 rad/s', imag(zera(1))/1e3), 'Color', 'b', 'FontSize', 8.5);
text(real(zera(2))/1e3 + 0.4, imag(zera(2))/1e3, ...
    sprintf('s_{z2} = -j%.2f\\cdot10^3 rad/s', abs(imag(zera(2)))/1e3), 'Color', 'b', 'FontSize', 8.5);

grid on; axis equal;
xlim([-10 10]); ylim([-16 16]);
xlabel('Re\{s\} [\cdot10^3 rad/s]');
ylabel('Im\{s\} [\cdot10^3 rad/s]');
title('Zadanie 2.3: Rozkład zer i biegunów transmitancji H(s)');
legend('Zera transmitancji (o)', 'Bieguny transmitancji (x)', 'Location', 'northwest');