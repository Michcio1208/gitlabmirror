%% ========================================================================
%  ZADANIE 1a: Charakterystyka amplitudowa A(w) i fazowa phi(w)
% =========================================================================
w = linspace(-8, 8, 2000);
H = 1 ./ (1 + 1j*w);
A = abs(H);
phi = angle(H);                     % równoważne -atan(w)

w_char = [-1, 0, 1];
A_char = 1 ./ sqrt(1 + w_char.^2);
phi_char = -atan(w_char);

figure('Name', 'Zadanie 1a: Charakterystyki A(w) i phi(w)');

% --- Wykres a) Charakterystyka amplitudowa ---
subplot(2, 1, 1);
plot(w, A, 'b-', 'LineWidth', 1.8); hold on;
plot(w_char, A_char, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);
plot([-1, -1], [0, 1/sqrt(2)], 'r:', [1, 1], [0, 1/sqrt(2)], 'r:', ...
    [-1, 1], [1/sqrt(2), 1/sqrt(2)], 'r:', 'LineWidth', 1.1);
xline(0, 'k-'); yline(0, 'k-');

text(0.15, 1.03, '\omega = 0, A = 1', 'Color', 'r', 'FontSize', 8.5);
text(1.15, 1/sqrt(2) + 0.05, '\omega = 1, A = 1/\surd2', 'Color', 'r', 'FontSize', 8.5);
text(-3.2, 1/sqrt(2) + 0.05, '\omega = -1, A = 1/\surd2', 'Color', 'r', 'FontSize', 8.5);

grid on;
xlim([-8 8]); ylim([0 1.15]);
xlabel('Pulsacja \omega [rad/s]');
ylabel('A(\omega) [-]');
title('Zadanie 1a: Charakterystyka amplitudowa A(\omega) = 1 / \surd(1 + \omega^2)');
legend('A(\omega)', 'Punkty charakterystyczne', 'Location', 'northeast');

% --- Wykres b) Charakterystyka fazowa ---
subplot(2, 1, 2);
plot(w, phi, 'b-', 'LineWidth', 1.8); hold on;
plot(w_char, phi_char, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);
yline(pi/2, 'k--', 'LineWidth', 1);
yline(-pi/2, 'k--', 'LineWidth', 1);
plot([-1, -1], [0, pi/4], 'r:', [0, -1], [pi/4, pi/4], 'r:', ...
    [1, 1], [0, -pi/4], 'r:', [0, 1], [-pi/4, -pi/4], 'r:', 'LineWidth', 1.1);
xline(0, 'k-'); yline(0, 'k-');

text(1.2, -pi/4 + 0.15, '\omega = 1, \phi = -\pi/4', 'Color', 'r', 'FontSize', 8.5);
text(-3.4, pi/4 - 0.15, '\omega = -1, \phi = +\pi/4', 'Color', 'r', 'FontSize', 8.5);

grid on;
xlim([-8 8]); ylim([-pi/2 - 0.3, pi/2 + 0.3]);
yticks([-pi/2, -pi/4, 0, pi/4, pi/2]);
yticklabels({'-\pi/2', '-\pi/4', '0', '\pi/4', '\pi/2'});
xlabel('Pulsacja \omega [rad/s]');
ylabel('\phi(\omega) [rad]');
title('Zadanie 1a: Charakterystyka fazowa \phi(\omega) = -arctg(\omega)');
legend('\phi(\omega)', 'Punkty charakterystyczne', 'Asymptoty \pm\pi/2', 'Location', 'northeast');

%% ========================================================================
%  ZADANIE 1b: Krzywa Nyquista układu H(s) = 1 / (1 + s)
% =========================================================================
w_pos = logspace(-3, 3, 3000);      % omega > 0
w_neg = -w_pos;                     % omega < 0

H_pos = 1 ./ (1 + 1j*w_pos);
H_neg = 1 ./ (1 + 1j*w_neg);

figure('Name', 'Zadanie 1b: Krzywa Nyquista');
plot(real(H_pos), imag(H_pos), 'b-', 'LineWidth', 1.8); hold on;
plot(real(H_neg), imag(H_neg), 'b--', 'LineWidth', 1.4);

% Punkty charakterystyczne
pts_re = [1, 0.5, 0.5, 0];
pts_im = [0, -0.5, 0.5, 0];
plot(pts_re, pts_im, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

% Strzałki kierunku wzrostu pulsacji omega
quiver(0.55, -sqrt(0.25 - 0.05^2), -0.1, 0, 0, 'b', 'LineWidth', 1.5, 'MaxHeadSize', 1.5, 'HandleVisibility', 'off');
quiver(0.45,  sqrt(0.25 - 0.05^2),  0.1, 0, 0, 'b', 'LineWidth', 1.5, 'MaxHeadSize', 1.5, 'HandleVisibility', 'off');

xline(0, 'k-'); yline(0, 'k-');

text(1.03, 0.05, '\omega = 0 (1 + 0j)', 'Color', 'r', 'FontSize', 8.5);
text(0.5, -0.58, '\omega = 1 (0.5 - 0.5j)', 'HorizontalAlignment', 'center', 'Color', 'r', 'FontSize', 8.5);
text(0.5,  0.58, '\omega = -1 (0.5 + 0.5j)', 'HorizontalAlignment', 'center', 'Color', 'r', 'FontSize', 8.5);
text(-0.28, -0.08, '\omega \rightarrow \pm\infty (0 + 0j)', 'Color', 'r', 'FontSize', 8.5);

grid on; axis equal;
xlim([-0.35 1.35]); ylim([-0.7 0.7]);
xlabel('Re\{H(\omega)\}');
ylabel('Im\{H(\omega)\}');
title('Zadanie 1b: Krzywa Nyquista układu H(s) = 1 / (1 + s)');
legend('\omega > 0', '\omega < 0', 'Punkty charakterystyczne', 'Location', 'northeast');