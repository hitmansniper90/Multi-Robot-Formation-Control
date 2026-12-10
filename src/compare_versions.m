function compare_versions(out, Lab, Lbc, names)
%% 19. Automatic comparison with V1 and V2

versions = {'V1','V2','Final'};

files = {
    'v1_data.mat';
    'v2_data.mat';
    'final_data.mat'
};

comparison_rmse = nan(3,3);
comparison_steady = nan(3,3);
comparison_formation = nan(3,2);

for i = 1:3

    filepath = fullfile(out,files{i});

    if exist(filepath,'file')

        data = load(filepath);

        comparison_rmse(i,:) = ...
            sqrt(mean(data.E.^2,2)).';

        id = data.T>=20;

        if any(id)

            comparison_steady(i,:) = ...
                sqrt(mean(data.E(:,id).^2,2)).';

        end

        comparison_formation(i,:) = [
            sqrt(mean((data.D(1,:)-Lab).^2)), ...
            sqrt(mean((data.D(2,:)-Lbc).^2))
        ];

    end

end

fig5 = figure( ...
    'Name','Version Performance Comparison', ...
    'Color','w', ...
    'Position',[100 100 1200 500]);

subplot(1,3,1);

bar(comparison_rmse);
grid on;

set(gca,'XTick',1:3,'XTickLabel',versions);

title('Global position RMSE');
legend(names);

subplot(1,3,2);

bar(comparison_steady);
grid on;

set(gca,'XTick',1:3,'XTickLabel',versions);

title('Steady-state RMSE');
legend(names);

subplot(1,3,3);

bar(comparison_formation);
grid on;

set(gca,'XTick',1:3,'XTickLabel',versions);

title('Formation distance RMSE');
legend('AB','BC');

print(fig5, ...
    fullfile(out,'performance_comparison.png'), ...
    '-dpng','-r200');

comparison_table = table( ...
    versions.', ...
    comparison_rmse(:,1), ...
    comparison_rmse(:,2), ...
    comparison_rmse(:,3), ...
    comparison_steady(:,1), ...
    comparison_steady(:,2), ...
    comparison_steady(:,3), ...
    comparison_formation(:,1), ...
    comparison_formation(:,2), ...
    'VariableNames',{ ...
        'Version', ...
        'RMSE_A','RMSE_B','RMSE_C', ...
        'Steady_A','Steady_B','Steady_C', ...
        'Formation_AB','Formation_BC'});

writetable(comparison_table, ...
    fullfile(out,'performance_comparison.csv'));

disp(comparison_table);

end
