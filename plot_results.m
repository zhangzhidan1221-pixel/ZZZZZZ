function plot_results()
    % Load the results of PyramidPSO optimization
    load('pso_results.mat');  % Assuming results are saved in this file

    % Define the number of test functions
    numFunctions = length(results);

    % Create a figure for convergence curves
    figure;
    hold on;

    for i = 1:numFunctions
        % Plot convergence curve for each function
        plot(results{i}.iterations, results{i}.convergence, 'DisplayName', results{i}.functionName);
    end

    xlabel('Iterations');
    ylabel('Best Fitness');
    title('Convergence Curves for PyramidPSO');
    legend('show');
    hold off;

    % Create a new figure for performance comparison
    figure;
    bar([results{:}.bestFitness]);
    set(gca, 'XTickLabel', {results.functionName});
    xlabel('Test Functions');
    ylabel('Best Fitness Obtained');
    title('Performance Comparison across CEC2017 Test Functions');
end