function xdot = robot_dynamics(x,u)

xdot = [
    x(4)*cos(x(3));
    x(4)*sin(x(3));
    u(1);
    u(2)
];

end
