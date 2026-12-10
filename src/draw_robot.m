function draw_robot(x,color)

M = [
    1 -1 0 0 -1 -1 0 0 -1 1 0 0 3 3 0;
   -2 -2 -2 -1 -1 1 1 2 2 2 2 1 0.5 -0.5 -1
];

rotation = [
    cos(x(3)) -sin(x(3));
    sin(x(3))  cos(x(3))
];

M = rotation*M;

M = M + repmat(x(1:2),1,size(M,2));

plot(M(1,:),M(2,:), ...
    'Color',color, ...
    'LineWidth',2);

end
