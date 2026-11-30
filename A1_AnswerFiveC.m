clear;
close all;
clc;

% Define the function to be integrated
% The common substitution for ∫f(x) dx from 0 to ∞ is to use x = tan(θ)
% dx = sec^2(θ) dθ and change the limits of the integral from 0 to π/2.
f = @(theta) 1./((1+tan(theta).^2).*(2+(tan(theta).^2)./2)) .* sec(theta).^2;

% Set the order of the Gauss quadrature
n = 5;

% Set the integration limits
a = 0;
b = pi/2;

% Gaussian quadrature, the method is the same as in Q5(a), without comment
[nodes,weights] = gauss(n);
x = 0.5 * ((b-a)*nodes + a + b);
approximate = ((b-a)/2) * sum(weights'.*f(x));

% Display the approximate value of the integral, rounded to 5 decimal places
fprintf('The approximated integral is: %.5f\n', approximate);

% Define the function to compute Gauss points and weights, the method is the same as in Q5(a), without comment
function [nodes,weights] = gauss(n)
beta = .5 ./ sqrt(1-(2*(1:n-1)).^(-2));
T = diag(beta,1) + diag(beta,-1);
[V,D] = eig(T);
nodes = diag(D);
[nodes,i] = sort(nodes);
weights = 2 * V(1,i).^2;
end