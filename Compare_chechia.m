% Regula Falsi vs Secant: which one is faster?
clc; clear; close all;

f = @(r) pi*r.^2 + 24*pi*r - 933;
exact = (-24*pi + sqrt((24*pi)^2 + 4*pi*933)) / (2*pi);   % quadratic formula
tol = 1e-6;

% ----- Regula Falsi -----
a = 5; b = 15;
for n1 = 1:50
    p = (a*f(b) - b*f(a)) / (f(b) - f(a));
    e1(n1) = abs(p - exact);          % distance from the exact answer
    if abs(f(p)) < tol, break, end
    if f(a)*f(p) < 0, b = p; else, a = p; end
end

% ----- Secant -----
x0 = 5; x1 = 15;
for n2 = 1:50
    x2 = x1 - f(x1)*(x1 - x0) / (f(x1) - f(x0));
    e2(n2) = abs(x2 - exact);
    if abs(f(x2)) < tol, break, end
    x0 = x1; x1 = x2;
end

% ----- Result -----
fprintf('Exact answer = %.8f cm\n\n', exact);
fprintf('Method          Iterations    Answer        Error\n');
fprintf('Regula Falsi    %d            %.8f    %.2e\n', n1, p, e1(end));
fprintf('Secant          %d             %.8f    %.2e\n', n2, x2, e2(end));

semilogy(e1, 'r-o'); hold on; grid on;
semilogy(e2, 'b-s');
xlabel('Iteration'); ylabel('Error');
legend('Regula Falsi', 'Secant');
title('Comparison: Regula Falsi vs Secant');
