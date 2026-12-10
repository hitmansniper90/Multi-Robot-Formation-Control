function [u,condition_number] = ...
    nonlinear_controller(x,r,rd,rdd,Kp,Kd,Ka)

theta = x(3);
v = x(4);

A = [
    -v*sin(theta), cos(theta);
     v*cos(theta), sin(theta)
];

position = x(1:2);

velocity = v*[
    cos(theta);
    sin(theta)
];

e = r-position;
ed = rd-velocity;

virtual_control = Kp*e + Kd*ed + Ka*rdd;

u = A\virtual_control;

condition_number = cond(A);

end
