% PyramidPSO.m
% Implementation of Pyramid Particle Swarm Optimization (PSO) with
% hierarchical migration and variance-adaptive weights.

function [best_solution, best_value] = PyramidPSO(func, max_iter, num_particles)
    % Define parameters
    wmin = 0.3;      % Minimum weight
    wmax = 0.9;      % Maximum weight
    num_layers = [100, 30, 10];  % Particle structure: bottom, middle, top
    global_best = inf;  % Initialize global best
    best_fitness_history = zeros(max_iter, 1);

    % Initialize particles
    particles = initialize_particles(num_particles, num_layers);
    
    for iter = 1:max_iter
        % Update each particle's velocity and position
        for i = 1:num_particles
            % Calculate local best and update velocities
            [particles(i), fitness] = update_particle(particles(i), global_best, wmin, wmax);
            % Update global best if needed
            if fitness < global_best
                global_best = fitness;
                best_solution = particles(i).position;
                best_value = fitness;
            end
        end
        
        % Record best fitness for convergence curve
        best_fitness_history(iter) = global_best;

        % Hierarchical migration every 10 iterations
        if mod(iter, 10) == 0
            particles = hierarchical_migration(particles);
        end
        
        % Output convergence curve
        if mod(iter, 100) == 0
            plot_convergence_curve(best_fitness_history(1:iter), iter);
        end
    end
end

function particles = initialize_particles(num_particles, num_layers)
    % Initialize particles with random positions and velocities
    for i = 1:num_particles
        particles(i).position = rand(sum(num_layers), 1); % Adjust according to layers
        particles(i).velocity = zeros(sum(num_layers), 1); % Initialize velocity
        particles(i).best_position = particles(i).position;
        particles(i).best_value = inf; % Initial best value
        particles(i).fitness_history = zeros(5, 1); % For variance checking
    end
end

function [particle, fitness] = update_particle(particle, global_best, wmin, wmax)
    % Update velocity based on personal best and global best
    inertia_weight = calculate_inertia_weight(particle);
    particle.velocity = inertia_weight * particle.velocity + ...
                        rand() * (particle.best_position - particle.position) + ...
                        rand() * (global_best - particle.position);
    
    % Update position
    particle.position = particle.position + particle.velocity;
    
    % Evaluate fitness (should define specific fitness function)
    fitness = evaluate_fitness(particle.position);
    
    % Update personal best if new fitness is better
    if fitness < particle.best_value
        particle.best_value = fitness;
        particle.best_position = particle.position;
    end
    
    % Update fitness history for variance calculation
    particle.fitness_history = [particle.fitness_history(2:end); fitness];
end

function inertia_weight = calculate_inertia_weight(particle)
    % Variance-adaptive weight adjustment
    current_var = var(particle.fitness_history);
    init_var = var(particle.best_value); % Should be determined at initialization
    inertia_weight = min(max(wmin + (wmax - wmin) * (current_var / init_var), wmin), wmax);
end

function particles = hierarchical_migration(particles)
    % Implement migration logic between particle layers (bottom, middle, top)
    % This will require logic defining how particles migrate between layers
    % based on their fitness and variation metrics.
    
    % For simplicity, this is a placeholder for actual migration logic.
end

function plot_convergence_curve(fitness_history, iter)
    % Plotting the convergence curve
    figure;
    plot(1:iter, fitness_history(1:iter), 'r-');
    xlabel('Iterations');
    ylabel('Best Fitness Value');
    title('Convergence Curve of Pyramid PSO');
    drawnow;
end

function fitness = evaluate_fitness(position)
    % Evaluate fitness function (replace with appropriate CEC2017 function)
    fitness = sum(position.^2);  % Example: Simple sphere function
end
