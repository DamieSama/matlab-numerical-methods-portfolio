clear;
close all;
clc;

% Define the function
f = @(x) x^5 - 14.3*x^4 + 76.15*x^3 - 185.525*x^2 + 202.3*x - 79.625;

% Define the initial guesses
x1 = 1;
x2 = 2;

% Define the tolerance for the absolute error
absoluteError = 0.01;

% Initialize counter for iterations
iterations = 0;

% Start the bisection method
while abs(x2 - x1) >= absoluteError
    % Initialize the midpoint
    midPoint = (x1 + x2) / 2;
    if sign(f(midPoint)) == sign(f(x1))
        x1 = midPoint;
    else
        x2 = midPoint;
    end
    iterations = iterations + 1; % Increase the counter of iterations
end

disp(['The approximate root is: ', num2str(midPoint, '%.4f')]) % Round off to 4 decimal places
disp(['Number of iterations required: ', num2str(iterations)])