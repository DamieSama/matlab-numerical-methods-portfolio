clear;
close all;
clc;

% Define the integrand function g(x)
g = @(x) 1.2 / ((x - 0.2)^2 + 0.01) + 1.3 / ((x - 0.8)^2 + 0.02) - 10;

% Array of different step sizes
steps = [0.5, 0.2, 0.1, 0.05, 0.01, 0.001];

% Compute the integral of function g over the interval 0 to 1 for each step size
for i = 1:length(steps)
    % Get the current step size
    h = steps(i);
    % Initial condition: function value is 0 at x=0
    x = 0;
    y = 0;
    % Perform the integration calculation for the current step size
    while x < 1
        % Use the fourth-order Runge-Kutta method to compute the next value of the dependent variable
        k1 = h * g(x);
        k2 = h * g(x + h / 2);
        k3 = h * g(x + h / 2);
        k4 = h * g(x + h);
        y = y + k1 / 6 + k2 / 3 + k3 / 3 + k4 / 6;
        x = x + h; % Update the independent variable

        % If it goes out of the interval, it corrects
        if x + h > 1
            h = 1 - x;
        end
    end
    
    % Display the final integral results
    fprintf('Step size: %.3f, Integral estimation: %.4f\n', steps(i), y);
end