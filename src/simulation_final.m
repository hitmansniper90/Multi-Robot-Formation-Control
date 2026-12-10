function simulation_final

% =========================================================
% MULTI-ROBOT FORMATION CONTROL
% Optimized Nonlinear Leader-Follower Controller
% Authors: Hail Amine & Kourta Hamza
% =========================================================

clc;
close all;

[dt, T, N, Linf, w, Lab, Lbc, vmin, vmax, omega_max, acc_max, Kp, Kd, Ka, tau_v, tau_a, alpha_v, alpha_a, animate, animation_step] = config();
[xa, xb, xc, states] = initialize_robots();
[trajectory, names, colors] = visual_config(Linf);
%% 6. Output directory

out = fullfile( ...
    fileparts(mfilename('fullpath')), ...
    '..','results');

if ~exist(out,'dir')
    mkdir(out);
end

[T, X, R, RD, RDD, U, U_raw, SAT, E, D, C, V, W, ACC, W_raw, ACC_raw] = run_simulation(dt, T, N, Linf, w, Lab, Lbc, vmin, vmax, omega_max, acc_max, Kp, Kd, Ka, tau_v, tau_a, alpha_v, alpha_a, animate, animation_step, xa, xb, xc, states, trajectory, names, colors);
[RMSE, reverse_pct, omega_sat_pct, acc_sat_pct, formation_rmse, RMSE_steady, formation_rmse_steady, min_distance_AB, min_distance_BC, distance_AC, min_distance_AC] = compute_metrics(E, V, SAT, D, Lab, Lbc, T, X);
[fig1, fig2, fig3, fig4] = plot_results(T, E, V, W, ACC, D, C, X, R, W_raw, ACC_raw, colors, names, vmin, vmax, omega_max, acc_max, Lbc, Lab);
report_results(T, names, RMSE, RMSE_steady, V, reverse_pct, W_raw, W, ACC_raw, ACC, omega_sat_pct, acc_sat_pct, C, formation_rmse, formation_rmse_steady, min_distance_AB, min_distance_BC, min_distance_AC);
save_results(out, T, X, R, RD, RDD, U, U_raw, SAT, E, D, C, V, W, ACC, W_raw, ACC_raw, RMSE, reverse_pct, omega_sat_pct, acc_sat_pct, formation_rmse, RMSE_steady, formation_rmse_steady, min_distance_AB, min_distance_BC, distance_AC, min_distance_AC, Kp, Kd, Ka, tau_v, tau_a, alpha_v, alpha_a, vmin, vmax, omega_max, acc_max, Lab, Lbc, dt, Linf, w, names, fig1, fig2, fig3, fig4);
compare_versions(out, Lab, Lbc, names);
fprintf('\n============================================\n');
fprintf('SIMULATION COMPLETED\n');
fprintf('Results saved in:\n%s\n',out);
fprintf('============================================\n');

end
