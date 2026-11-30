clear;
close all;
clc;

% Define matrix A and vector b
A = [0, 0, -1, 3, -1, 0;
     0, 1/2, 0, -1, 3, -1;
     1/2, 0, 0, 0, -1, 3;
     3, -1, 0, 0, 0, 1/2;
     -1, 3, -1, 0, 1/2, 0;
     0, -1, 3, -1, 0, 0];
b = [1; 3/2; 5/2; 5/2; 3/2; 1];

% Preprocess matrix A to be diagonally dominant
n = length(A);
P = (1:n)'; % Permutation vector for reordering rows
for i = 1:n
    [max_val, max_idx] = max(abs(A(i:n,i)));
    max_idx = max_idx + i - 1; % Adjust the index
    if max_idx ~= i
        % Swap rows in A
        A([i, max_idx],:) = A([max_idx, i],:);
        % Swap rows in P
        P([i, max_idx]) = P([max_idx, i]);
    end
end
% Apply permutation to vector b
b = b(P);

x = zeros(n, 1); % Initialize the solution vector x as a zero vector
tolerance = 1e-3; % Define the tolerance value
iterations = 0; % Initialize the iteration count to zero
error = Inf; % To ensure the loop will run until the error condition is met

% Solve linear system using Gauss-Seidel with tolerance of 1e-3
while error > tolerance 
    x_new = x; % Save the current solution vector x
    for i = 1:n
        % Update the i-th component of x_new
        x_new(i) = (b(i) - A(i,1:i-1)*x_new(1:i-1) - A(i,i+1:n)*x(i+1:n)) / A(i,i);
    end
    error = norm(x_new - x, Inf) / norm(x_new, Inf); % Compute the error
    x = x_new; % Update the solution vector x
    iterations = iterations + 1;  
end

% Display results
disp("Value:")
disp(x)
disp("Number of iterations:")
disp(iterations)
