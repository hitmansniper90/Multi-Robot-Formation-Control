function [trajectory, names, colors] = visual_config(Linf)
%% 5. Reference trajectory

s = linspace(0,2*pi,1000);

trajectory = [
    2*Linf*sin(s);
    Linf*sin(s).*cos(s)
];

names = {'A','B','C'};

colors = [
    0.85 0.15 0.15;
    0.10 0.35 0.85;
    0.10 0.65 0.25
];


end
