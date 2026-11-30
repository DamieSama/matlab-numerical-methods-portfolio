clear;
close all;
clc;

% Define parameters
A = [2 -3 1; -2 5 -2; 3 -2 -5];
x = [1; 1; 1]; % Initial vector
tolerance = 0.01; % Stopping criterion
lambda = 0; % Initial eigenvalue

% Calculate the inverse matrix 
A_inv = inv(A);

% Print the table header
disp('Iteration        Estimated Eigenvector        Estimated Highest Eigenvalue     Relative Error (%)');

% Apply the power iteration method to find the highest eigenvalue and eigenvector of the inverse matrix
for i = 1:100 % Maximum of 100 iterations to avoid infinite loop
    y = A_inv * x; % 
    [~, index] = max(abs(y));
    lambda_old = lambda;
    lambda = y(index);
    x = y/lambda; % Normalize the eigenvector
    if i == 1
        fprintf('\t1\t\t\t[%0.4f; %0.4f; %0.4f]\t\t\t\t%0.4f\t\t\t\t\t\t N/A\n', x, lambda); % Print data for the first iteration
    elseif i == 2
        relative_error = abs((lambda - lambda_old) / lambda) * 100;
        fprintf('\t2\t\t\t[%0.4f; %0.4f; %0.4f]\t\t\t\t%0.4f\t\t\t\t\t\t%.2f\n', x, lambda, relative_error); % Print data for the second iteration
    end

    % The question asks that "the stop criterion is set at 1%", 
    % but it is not clearly stated whether it is the relative error of the eigenvalue or the relative error of the eigenvector. 
    % In the power method, it is more common to use the relative error of the eigenvalue as the stopping criterion, because the power method is mainly used to find the principal eigenvalue of the matrix
    if abs(lambda - lambda_old) < tolerance*abs(lambda) % Check the stopping criterion
        break;
    end
end

% Calculate the minimum eigenvalue
eigenvalues = eig(A);
min_eigenvalue = min(eigenvalues);

% Print the final results
disp(' ');
disp('Final Result:');
fprintf('Estimated Eigenvector: [%0.4f; %0.4f; %0.4f]\n', x);
disp(['Estimated Highest Eigenvalue: ', num2str(lambda)]);
disp(['Number of iterations: ', num2str(i)]);
disp(['The reciprocal of the final eigenvalue estimates: ', num2str(1 / lambda)]);
disp(['Minimum Eigenvalue (from eig() function): ', num2str(min_eigenvalue)]);