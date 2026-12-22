% Gauss-Seidel - The Mosaic
% x = triangle area, y = square area, z = circle area
clc; clear; close all;

A = [4 1 1;     % panel 1: 4 triangles, 1 square,  1 circle
     1 5 2;     % panel 2: 1 triangle,  5 squares, 2 circles
     1 1 3];    % panel 3: 1 triangle,  1 square,  3 circles
b = [101.27; 193.55; 121.82];   % total area of each panel

x = 0; y = 0; z = 0;    % first guess
tol = 1e-6;

for k = 1:100
    x_old = x; y_old = y; z_old = z;
    x = (101.27 - y - z) / 4;
    y = (193.55 - x - 2*z) / 5;     % uses the NEW x
    z = (121.82 - x - y) / 3;       % uses the NEW x and y
    X(k,:) = [x y z];
    fprintf('%d   x=%.6f   y=%.6f   z=%.6f\n', k, x, y, z);
    if max(abs([x-x_old, y-y_old, z-z_old])) < tol
        break
    end
end

exact = A \ b;      % MATLAB's own answer, to check the result

fprintf('\nGauss-Seidel: triangle=%.2f  square=%.2f  circle=%.2f  (%d iterations)\n', x, y, z, k);
fprintf('Exact (A\\b): triangle=%.2f  square=%.2f  circle=%.2f\n', exact);
fprintf('Square side   = %.2f cm\n', sqrt(y));
fprintf('Circle radius = %.2f cm\n', sqrt(z/pi));

plot(X, '-o'); grid on;
xlabel('Iteration'); ylabel('Area (cm^2)');
legend('Triangle', 'Square', 'Circle');
title('Gauss-Seidel');
