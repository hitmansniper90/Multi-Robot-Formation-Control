function [ra, va, aa] = reference_trajectory(Linf, w, t)
    ra = [
        2*Linf*sin(w*t);
        Linf*sin(w*t)*cos(w*t)
    ];

    va = [
        2*Linf*w*cos(w*t);
        Linf*w*cos(2*w*t)
    ];

    aa = [
        -2*Linf*w^2*sin(w*t);
        -2*Linf*w^2*sin(2*w*t)
    ];

end
