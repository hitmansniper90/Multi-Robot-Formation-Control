function [RMSE, reverse_pct, omega_sat_pct, acc_sat_pct, formation_rmse, RMSE_steady, formation_rmse_steady, min_distance_AB, min_distance_BC, distance_AC, min_distance_AC] = compute_metrics(E, V, SAT, D, Lab, Lbc, T, X)
%% 10. Performance metrics

RMSE = sqrt(mean(E.^2,2));

reverse_pct = 100*mean(V<0,2);

omega_sat_pct = 100*reshape( ...
    mean(SAT(1,:,:),3),3,1);

acc_sat_pct = 100*reshape( ...
    mean(SAT(2,:,:),3),3,1);

formation_rmse = [
    sqrt(mean((D(1,:)-Lab).^2));
    sqrt(mean((D(2,:)-Lbc).^2))
];

idx = T>=20;

if any(idx)

    RMSE_steady = sqrt(mean(E(:,idx).^2,2));

    formation_rmse_steady = [
        sqrt(mean((D(1,idx)-Lab).^2));
        sqrt(mean((D(2,idx)-Lbc).^2))
    ];

else

    RMSE_steady = nan(3,1);
    formation_rmse_steady = nan(2,1);

end

% Minimum distances

min_distance_AB = min(D(1,:));
min_distance_BC = min(D(2,:));

distance_AC = reshape(sqrt(sum( ...
    (X(1:2,1,:)-X(1:2,3,:)).^2,1)),1,[]);

min_distance_AC = min(distance_AC);


end
