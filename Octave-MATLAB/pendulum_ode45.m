% Nonlinear pendulum solved with ode45, compared with small-angle solution
g = 9.81; L = 1.0;
omega = sqrt(g / L);
theta0 = 1.0;                 % initial angle (rad)

f = @(t, y) [y(2); -(g / L) * sin(y(1))];
tspan = linspace(0, 10, 500);
opts = odeset('RelTol', 1e-9, 'AbsTol', 1e-9);
[t, y] = ode45(f, tspan, [theta0; 0], opts);

small_angle = theta0 * cos(omega * t);

figure('visible', 'off');
plot(t, y(:, 1), 'LineWidth', 1.5); hold on;
plot(t, small_angle, '--', 'LineWidth', 1.5);
xlabel('time (s)'); ylabel('angle (rad)');
title(sprintf('Pendulum, initial angle = %.1f rad', theta0));
legend('Full nonlinear (ode45)', 'Small-angle');

print('-dpng', '-r150', 'octave/pendulum_ode45.png');