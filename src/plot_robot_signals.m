function plot_robot_signals(T,Y,colors)

hold on;
grid on;

for j = 1:3

    plot(T,Y(j,:), ...
        'Color',colors(j,:), ...
        'LineWidth',1.3);

end

end
