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

% Call the gauss function to compute the Gauss points (nodes) and corresponding weights
[nodes,weights] = gauss(n);

% Map the Gauss points from the reference interval (-1,1) to the actual integration interval (a,b)
x = 0.5 * ((b-a)*nodes + a + b);

% Compute the approximate value of the integral using Gauss quadrature
% This is done by multiplying the weights with the function values at each Gauss point and then summing them up
approximate = ((b-a)/2) * sum(weights'.*f(x));

% Display the approximate value of the integral, rounded to 5 decimal places
fprintf('The approximated integral is: %.5f\n', approximate);

% Define the function to compute Gauss points and weights
function [nodes,weights] = gauss(n)
    % Initialize the Jacobi matrix
    beta = .5 ./ sqrt(1-(2*(1:n-1)).^(-2));
    T = diag(beta,1) + diag(beta,-1);
    
    % Perform eigenvalue decomposition on the Jacobi matrix, the eigenvalues are the Gauss points
    % The square of the first component of the corresponding eigenvectors gives the weights
    [V,D] = eig(T);
    
    % Extract the Gauss points (eigenvalues)
    nodes = diag(D);
    
    % Sort the Gauss points in ascending order
    [nodes,i] = sort(nodes);
    
    % Compute the corresponding weights, taking the square of the first component of the eigenvectors
    weights = 2 * V(1,i).^2;
end
