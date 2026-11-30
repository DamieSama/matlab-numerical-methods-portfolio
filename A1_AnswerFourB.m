clear;
close all;
clc;

% Define the function
g = @(x) 1.2 / ((x - 0.2)^2 + 0.01) + 1.3 / ((x - 0.8)^2 + 0.02) - 10;

% Set the integration interval and initial step size
a = 0;
b = 1;
h = 0.01;  % Initial step size
y = 0;

% Set error tolerance and safety factor
tolerance = 0.0001;
SAFE = 0.05;

% Define a function to compute the Runge-Kutta coefficients
rk_coef = @(h, x) h * g(x);

% Start from x = a
x = a;
while x < b
    % Check whether the next step will exceed the range
    if x + h > b
        h = b - x;
    end
    
    % Compute Runge-Kutta coefficients for h
    k1 = rk_coef(h, x);
    k2 = rk_coef(h, x + h / 2);
    k3 = rk_coef(h, x + h / 2);
    k4 = rk_coef(h, x + h);
    y_new = y + k1 / 6 + k2 / 3 + k3 / 3 + k4 / 6;

    % Compute Runge-Kutta coefficients for h/2
    h = h / 2;
    k1 = rk_coef(h, x);
    k2 = rk_coef(h, x + h / 2);
    k3 = rk_coef(h, x + h / 2);
    k4 = rk_coef(h, x + h);
    y_half = y + k1 / 6 + k2 / 3 + k3 / 3 + k4 / 6;

    % Compute Runge-Kutta coefficients for the next h/2
    x_half = x + h;
    k1 = rk_coef(h, x_half);
    k2 = rk_coef(h, x_half + h / 2);
    k3 = rk_coef(h, x_half + h / 2);
    k4 = rk_coef(h, x_half + h);
    y_half = y_half + k1 / 6 + k2 / 3 + k3 / 3 + k4 / 6;

    % Estimate the error
    err = abs(y_half - y_new);

    % Adjust the step size
    if err <= tolerance  % If the error is small enough, accept the step and try to increase the step size to improve efficiency
        y = y_new;
        x = x + 2*h;
        h = h * (tolerance / err) ^ (1 / 4) * SAFE;
    else  % Otherwise, decrease the step size and retry
        h = h / 2;
    end

    % Print the current x, y and h
    fprintf('x = %.6f, y = %.6f, h = %.6f\n', x, y, h);
end