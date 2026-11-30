clear;
close all;
clc;

% Define the function and its derivative
f = @(x) x^5 - 14.3*x^4 + 76.15*x^3 - 185.525*x^2 + 202.3*x - 79.625;
df = @(x) 5*x^4 - 57.2*x^3 + 228.45*x^2 - 371.05*x + 202.3;

% Set the initial guess and absolute error
x0 = 1;
absoluteError = 0.01;

% Calculate the approximate root and iterations for y = 10
[x1, iterations1] = newton_raphson(f, df, x0, 10, absoluteError);

% Calculate the approximate root and iterations for y = 13
[x2, iterations2] = newton_raphson(f, df, x0, 13, absoluteError);

% Display the results
disp(['For y = 10, ', 'the approximate root is: ' num2str(x1, '%.4f')]); % Round off to 4 decimal places
disp(['For y = 13, ', 'the approximate root is: ' num2str(x2, '%.4f')]);

% Define the Newton-Raphson method
function [x, iterations] = newton_raphson(f, df, x0, y_target, abs_error)
    x = x0;
    iterations = 0;
    % Adjust the function to fit the target value
    while abs(f(x) - y_target) > abs_error
        x = x - (f(x) - y_target) / df(x);
        iterations = iterations + 1;
    end
end