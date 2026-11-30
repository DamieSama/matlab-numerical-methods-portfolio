clear;
close all;
clc;

% Define the function to be integrated
f = @(x) 1./((1+x.^2).*(2+x.^2./2));

% Set the order of the Gauss quadrature
n = 5;

% Set the integration limits
a = 0;
b = 2;

% Gaussian quadrature, the method is the same as in Q5(a), without comment
[nodes,weights] = gauss(n);
x = 0.5 * ((b-a)*nodes + a + b);
approximate_gauss = ((b-a)/2) * sum(weights'.*f(x));

% Define the actual value of the integral
actual = 0.4762997573969109;

% Calculate the error from Gauss quadrature
error_gauss = abs(approximate_gauss - actual);

% Initialize number of trapezoids
n_trapz = 1;
% Calculate the approximate value of the integral using Trapezoidal rule
approximate_trapz = trapz(linspace(a, b, n_trapz+1), f(linspace(a, b, n_trapz+1)));

% Calculate the error from trapezoidal rule
error_trapz = abs(approximate_trapz - actual);

% Increase the number of trapezoids until the trapezoidal rule gives a better accuracy than Gauss quadrature
while error_trapz > error_gauss
    n_trapz = n_trapz + 1;
    approximate_trapz = trapz(linspace(a, b, n_trapz+1), f(linspace(a, b, n_trapz+1)));
    error_trapz = abs(approximate_trapz - actual);
end

% Print out the number of trapezoids for which the trapezoidal rule gives a better accuracy than Gauss quadrature
fprintf('Number of trapezoids for which trapezoidal rule gives a better accuracy than Gauss quadrature: %d\nApproximation: %.5f\n', n_trapz, approximate_trapz);

% Define the function to compute Gauss points and weights, the method is the same as in Q5(a), without comment
function [nodes,weights] = gauss(n)
beta = .5 ./ sqrt(1-(2*(1:n-1)).^(-2));
T = diag(beta,1) + diag(beta,-1);
[V,D] = eig(T);
nodes = diag(D);
[nodes,i] = sort(nodes);
weights = 2 * V(1,i).^2;
end