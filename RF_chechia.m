% Regula Falsi - The Chechia
% Find the radius r that uses exactly 933 cm^2 of wool (height = 12 cm)
clc; clear; close all;

f = @(r) pi*r.^2 + 24*pi*r - 933;   % top + side - available wool

a = 5;          % f(5)  < 0, wool left over
b = 15;         % f(15) > 0, not enough wool
tol = 1e-6;     % stop when f(p) is almost zero

for n = 1:50
    p = (a*f(b) - b*f(a)) / (f(b) - f(a));   % new guess between a and b
    fprintf('%d   a=%.6f   b=%.6f   p=%.6f   f(p)=%.2e\n', n, a, b, p, f(p));
    if abs(f(p)) < tol
        break
    end
    if f(a)*f(p) < 0    % is the root between a and p?
        b = p;
    else
        a = p;
    end
end

fprintf('\nRadius r = %.6f cm after %d iterations\n', p, n);
fprintf('Head circumference = %.2f cm\n', 2*pi*p);

r = linspace(5, 15, 100);
plot(r, f(r), 'b'); hold on; grid on;
plot(p, f(p), 'ro');
xlabel('r (cm)'); ylabel('f(r)');
title('Regula Falsi');
