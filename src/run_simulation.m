function [T, X, R, RD, RDD, U, U_raw, SAT, E, D, C, V, W, ACC, W_raw, ACC_raw] = run_simulation(dt, T, N, Linf, w, Lab, Lbc, vmin, vmax, omega_max, acc_max, Kp, Kd, Ka, tau_v, tau_a, alpha_v, alpha_a, animate, animation_step, xa, xb, xc, states, trajectory, names, colors)
%% 3. Data storage

X = nan(4,3,N);
R = nan(2,3,N);

RD = nan(2,3,N);
RDD = nan(2,3,N);

U = nan(2,3,N);
U_raw = nan(2,3,N);

SAT = false(2,3,N);

E = nan(3,N);
D = nan(2,N);
C = nan(3,N);

last = 0;

%% 4. Initialize follower references

rb_prev = follower_reference(xa,Lab);
rc_prev = follower_reference(xb,Lbc);

vb_prev = xa(4)*[cos(xa(3)); sin(xa(3))];
vc_prev = xb(4)*[cos(xb(3)); sin(xb(3))];

ab_prev = zeros(2,1);
ac_prev = zeros(2,1);

%% 7. Animation initialization

if animate

    figAnim = figure( ...
        'Name','Final - Multi-Robot Formation', ...
        'Color','w', ...
        'Position',[100 100 900 800]);

end

%% 8. Main simulation loop

for k = 1:N

    t = T(k);

    xa = states(:,1);
    xb = states(:,2);
    xc = states(:,3);

    %% Robot A - Analytical reference

    [ra,va,aa] = reference_trajectory(Linf,w,t);

    %% Robot B - Filtered reference

    rb = follower_reference(xa,Lab);

    [vb,ab] = filtered_derivatives( ...
        rb,rb_prev,vb_prev,ab_prev, ...
        dt,alpha_v,alpha_a,k);

    %% Robot C - Filtered reference

    rc = follower_reference(xb,Lbc);

    [vc,ac] = filtered_derivatives( ...
        rc,rc_prev,vc_prev,ac_prev, ...
        dt,alpha_v,alpha_a,k);

    %% Reference matrices

    references = [ra,rb,rc];

    reference_velocities = [va,vb,vc];

    reference_accelerations = [aa,ab,ac];

    commands = zeros(2,3);
    raw_commands = zeros(2,3);
    condition_numbers = zeros(3,1);

    %% Nonlinear control

    for j = 1:3

        x = states(:,j);

        [u_raw,condition_numbers(j)] = ...
            nonlinear_controller( ...
                x, ...
                references(:,j), ...
                reference_velocities(:,j), ...
                reference_accelerations(:,j), ...
                Kp(j),Kd(j),Ka(j));

        raw_commands(:,j) = u_raw;

        commands(:,j) = saturate_control( ...
            u_raw,omega_max,acc_max);

    end

    %% Numerical safety check

    if any(~isfinite(states(:))) || ...
       any(~isfinite(raw_commands(:)))

        warning('Numerical instability at t = %.3f s',t);
        break;

    end

    %% Record simulation data

    X(:,:,k) = states;

    R(:,:,k) = references;

    RD(:,:,k) = reference_velocities;

    RDD(:,:,k) = reference_accelerations;

    U(:,:,k) = commands;

    U_raw(:,:,k) = raw_commands;

    SAT(:,:,k) = ...
        abs(raw_commands-commands)>1e-10;

    E(:,k) = sqrt(sum( ...
        (references-states(1:2,:)).^2,1)).';

    D(:,k) = [
        norm(xa(1:2)-xb(1:2));
        norm(xb(1:2)-xc(1:2))
    ];

    C(:,k) = condition_numbers;

    last = k;

    %% Update reference history

    rb_prev = rb;
    rc_prev = rc;

    vb_prev = vb;
    vc_prev = vc;

    ab_prev = ab;
    ac_prev = ac;

    %% Animation

    if animate && mod(k-1,animation_step)==0

        animate_robots(figAnim,trajectory,X,k,colors,states,references,names,xa,xb,xc,t);

    end

    %% Euler integration

    if k < N

        for j = 1:3

            states(:,j) = states(:,j) + ...
                dt*robot_dynamics( ...
                    states(:,j),commands(:,j));

            % Linear velocity saturation

            states(4,j) = max(vmin, ...
                min(vmax,states(4,j)));

            % Angle normalization

            states(3,j) = atan2( ...
                sin(states(3,j)), ...
                cos(states(3,j)));

        end

    end

end

%% 9. Resize simulation data

if last == 0
    error('No valid simulation data recorded.');
end

T = T(1:last);

X = X(:,:,1:last);
R = R(:,:,1:last);

RD = RD(:,:,1:last);
RDD = RDD(:,:,1:last);

U = U(:,:,1:last);
U_raw = U_raw(:,:,1:last);

SAT = SAT(:,:,1:last);

E = E(:,1:last);
D = D(:,1:last);
C = C(:,1:last);

V = reshape(X(4,:,:),3,[]);
W = reshape(U(1,:,:),3,[]);
ACC = reshape(U(2,:,:),3,[]);

W_raw = reshape(U_raw(1,:,:),3,[]);
ACC_raw = reshape(U_raw(2,:,:),3,[]);


end
