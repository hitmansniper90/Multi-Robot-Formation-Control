function [xa, xb, xc, states] = initialize_robots()
%% 2. Initial conditions

xa = [10; 0; 1; 1];
xb = [20; 20; 3; 1];
xc = [25; 20; 3; 1];

states = [xa, xb, xc];


end
