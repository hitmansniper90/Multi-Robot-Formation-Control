function [fig1, fig2, fig3, fig4] = plot_results(T, E, V, W, ACC, D, C, X, R, W_raw, ACC_raw, colors, names, vmin, vmax, omega_max, acc_max, Lbc, Lab)
%% 11. Diagnostic figures

fig1 = figure( ...
    'Name','Final - Diagnostics', ...
    'Color','w', ...
    'Position',[100 100 1200 800]);

subplot(3,2,1);

plot_robot_signals(T,E,colors);
title('Position tracking error');
xlabel('Time (s)');
ylabel('Position error');
legend(names);

subplot(3,2,2);

plot_robot_signals(T,V,colors);

plot_limits(T,vmin,vmax);

title('Linear velocity');
xlabel('Time (s)');
ylabel('Velocity');
legend(names);

subplot(3,2,3);

plot_robot_signals(T,W,colors);

plot_limits(T,-omega_max,omega_max);

title('Angular velocity');
xlabel('Time (s)');
ylabel('rad/s');
legend(names);

subplot(3,2,4);

plot_robot_signals(T,ACC,colors);

plot_limits(T,-acc_max,acc_max);

title('Acceleration command');
xlabel('Time (s)');
ylabel('Acceleration');
legend(names);

subplot(3,2,5);

hold on;
grid on;

plot(T,D(1,:),'b','LineWidth',1.3);
plot(T,D(2,:),'r','LineWidth',1.3);

plot_limits(T,Lbc,Lab);

title('Inter-robot distances');
xlabel('Time (s)');
ylabel('Distance');
legend('AB','BC');

subplot(3,2,6);

hold on;
grid on;

for j = 1:3

    semilogy(T,C(j,:), ...
        'Color',colors(j,:), ...
        'LineWidth',1.3);

end

set(gca,'YScale','log');

title('Matrix condition number');
xlabel('Time (s)');
ylabel('Condition number');
legend(names);

%% 12. Trajectory comparison

fig2 = figure( ...
    'Name','Final - Trajectories', ...
    'Color','w', ...
    'Position',[100 100 1000 800]);

hold on;
grid on;
axis equal;

for j = 1:3

    plot( ...
        reshape(X(1,j,:),1,[]), ...
        reshape(X(2,j,:),1,[]), ...
        'Color',colors(j,:), ...
        'LineWidth',1.5, ...
        'DisplayName',[names{j},' actual']);

    plot( ...
        reshape(R(1,j,:),1,[]), ...
        reshape(R(2,j,:),1,[]), ...
        '--', ...
        'Color',colors(j,:), ...
        'LineWidth',1.2, ...
        'DisplayName',[names{j},' reference']);

end

title('Actual and reference trajectories');

xlabel('x');
ylabel('y');

legend('Location','best');

%% 13. Raw versus applied commands

fig3 = figure( ...
    'Name','Final - Control Comparison', ...
    'Color','w', ...
    'Position',[100 100 1200 800]);

for j = 1:3

    subplot(3,2,2*j-1);

    hold on;
    grid on;

    plot(T,W_raw(j,:),'r--','LineWidth',1);
    plot(T,W(j,:),'b','LineWidth',1.3);

    title(['Robot ',names{j},' - Angular velocity']);

    xlabel('Time (s)');
    ylabel('rad/s');

    legend('Raw','Applied');

    subplot(3,2,2*j);

    hold on;
    grid on;

    plot(T,ACC_raw(j,:),'r--','LineWidth',1);
    plot(T,ACC(j,:),'b','LineWidth',1.3);

    title(['Robot ',names{j},' - Acceleration']);

    xlabel('Time (s)');
    ylabel('Acceleration');

    legend('Raw','Applied');

end

%% 14. Transient performance

fig4 = figure( ...
    'Name','Final - Transient Performance', ...
    'Color','w', ...
    'Position',[100 100 1200 800]);

idx_transient = T<=20;

subplot(2,2,1);

plot_robot_signals( ...
    T(idx_transient), ...
    E(:,idx_transient),colors);

title('Transient tracking error');
xlabel('Time (s)');
legend(names);

subplot(2,2,2);

plot_robot_signals( ...
    T(idx_transient), ...
    V(:,idx_transient),colors);

title('Transient linear velocity');
xlabel('Time (s)');
legend(names);

subplot(2,2,3);

plot_robot_signals( ...
    T(idx_transient), ...
    W(:,idx_transient),colors);

title('Transient angular velocity');
xlabel('Time (s)');
legend(names);

subplot(2,2,4);

plot_robot_signals( ...
    T(idx_transient), ...
    ACC(:,idx_transient),colors);

title('Transient acceleration');
xlabel('Time (s)');
legend(names);


end
