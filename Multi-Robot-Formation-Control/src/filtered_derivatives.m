function [v,a] = filtered_derivatives( ...
    r,r_prev,v_prev,a_prev, ...
    dt,alpha_v,alpha_a,k)

if k == 1

    v = v_prev;
    a = a_prev;

else

    v_raw = (r-r_prev)/dt;

    v = (1-alpha_v)*v_prev ...
        + alpha_v*v_raw;

    a_raw = (v-v_prev)/dt;

    a = (1-alpha_a)*a_prev ...
        + alpha_a*a_raw;

end

end
