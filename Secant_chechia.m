% Secant - The Chechia
% Same equation and same start values as Regula Falsi
clc; clear; close all;

f = @(r) pi*r.^2 + 24*pi*r - 933;

x0 = 5;         % first guess
x1 = 15;        % second guess
tol = 1e-6;

for n = 1:50
    x2 = x1 - f(x1)*(x1 - x0) / (f(x1) - f(x0));   % new guess
    fprintf('%d   x0=%.6f   x1=%.6f   x2=%.6f   f(x2)=%.2e\n', n, x0, x1, x2, f(x2));
    if abs(f(x2)) < tol
        break
    end
    x0 = x1;    % forget the oldest guess
    x1 = x2;    % keep the two newest
end

fprintf('\nRadius r = %.6f cm after %d iterations\n', x2, n);
fprintf('Head circumference = %.2f cm\n', 2*pi*x2);

r = linspace(5, 15, 100);
plot(r, f(r), 'b'); hold on; grid on;
plot(x2, f(x2), 'ro');
xlabel('r (cm)'); ylabel('f(r)');
title('Secant');
