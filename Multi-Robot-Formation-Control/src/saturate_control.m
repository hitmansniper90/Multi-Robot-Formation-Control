function u = saturate_control(u_raw,omega_max,acc_max)

u = [
    max(-omega_max,min(omega_max,u_raw(1)));
    max(-acc_max,min(acc_max,u_raw(2)))
];

end
