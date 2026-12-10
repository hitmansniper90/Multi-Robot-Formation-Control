function report_results(T, names, RMSE, RMSE_steady, V, reverse_pct, W_raw, W, ACC_raw, ACC, omega_sat_pct, acc_sat_pct, C, formation_rmse, formation_rmse_steady, min_distance_AB, min_distance_BC, min_distance_AC)
%% 15. Console report

fprintf('\n');
fprintf('============================================\n');
fprintf(' FINAL MULTI-ROBOT FORMATION CONTROL\n');
fprintf('============================================\n');

fprintf('Simulation duration: %.2f s\n',T(end));
fprintf('Number of samples  : %d\n',numel(T));

for j = 1:3

    fprintf('\nRobot %s\n',names{j});
    fprintf('--------------------------------------------\n');

    fprintf('Position RMSE        : %.6f\n',RMSE(j));

    fprintf('Steady-state RMSE    : %.6f\n', ...
        RMSE_steady(j));

    fprintf('Minimum velocity     : %.4f\n', ...
        min(V(j,:)));

    fprintf('Maximum velocity     : %.4f\n', ...
        max(V(j,:)));

    fprintf('Reverse motion       : %.2f %%\n', ...
        reverse_pct(j));

    fprintf('Max raw omega        : %.4f rad/s\n', ...
        max(abs(W_raw(j,:))));

    fprintf('Max applied omega    : %.4f rad/s\n', ...
        max(abs(W(j,:))));

    fprintf('Max raw acceleration : %.4f\n', ...
        max(abs(ACC_raw(j,:))));

    fprintf('Max applied accel.   : %.4f\n', ...
        max(abs(ACC(j,:))));

    fprintf('Omega saturation     : %.2f %%\n', ...
        omega_sat_pct(j));

    fprintf('Accel. saturation    : %.2f %%\n', ...
        acc_sat_pct(j));

    fprintf('Max condition number : %.4f\n', ...
        max(C(j,:)));

end

fprintf('\nFORMATION PERFORMANCE\n');

fprintf('AB distance RMSE: %.6f\n', ...
    formation_rmse(1));

fprintf('BC distance RMSE: %.6f\n', ...
    formation_rmse(2));

fprintf('AB steady RMSE  : %.6f\n', ...
    formation_rmse_steady(1));

fprintf('BC steady RMSE  : %.6f\n', ...
    formation_rmse_steady(2));

fprintf('Minimum AB distance: %.4f\n', ...
    min_distance_AB);

fprintf('Minimum BC distance: %.4f\n', ...
    min_distance_BC);

fprintf('Minimum AC distance: %.4f\n', ...
    min_distance_AC);


end
