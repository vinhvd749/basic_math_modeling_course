% Task 3
clearvars
close all
clc

% input
dt = 0.01; % timestep [s]
v = 8; % initial velocity [m/s], (It shouldn't be 0 since the model doesn't 
% have friction coefficient for stationary object)
m = 1;  % mass [kg]
a_degree = 15; % ramp angle [deg]
simulation_max_time = 20; % [s]

% constants
mu0 = 0.3;
g = 9.81; % [m/s^2] 
s = 0; % initial position [m]
a_rad = a_degree*pi/180; % switch angle to radians
N = cos(a_rad)*m*g; % surface support force [N]
G_x = sin(a_rad)*m*g; % downslope force [N]

% storage
storageslots = 1:dt:simulation_max_time;
S = zeros(size(storageslots)); 
V = zeros(size(storageslots));
T = zeros(size(storageslots));
A = zeros(size(storageslots));
F = zeros(size(storageslots));

time = 0; % initialize clock
for i = 1:length(storageslots)
    if s < 10
        mu = mu0;
    elseif s < 15
        coeff = 0.2*s - 1;
        mu = mu0*coeff;
    else
        mu = 2*mu0;
    end
    % Force calculation
    F_mu = mu*N; % friction [N]
    F_total = G_x - F_mu; % [N]

    % update values
    a = F_total/m;
    v = v + a*dt;
    if v < 0
        v = 0;
        a = 0;
    end
    s = s + v*dt;
    time = time + dt;

    % store results
    S(i) = s;
    V(i) = v;
    A(i) = a;
    F(i) = F_mu;
    T(i) = time;
end

% plot results
figure
subplot(2,2,1)
plot(T,A, 'LineWidth', 3.0, 'Color', 'r')
xlabel('time [s]')
ylabel('acceleration [m/s^2]')
title('Acceleration')

subplot(2,2,2)
plot(T,F, 'LineWidth', 3.0, 'Color', 'r')
xlabel('time [s]')
ylabel('Friction [N]')
title('Friction')

subplot(2,2,3)
plot(T,S, 'LineWidth', 3.0, 'Color', 'r')
xlabel('time [s]')
ylabel('position [m]')
title('Position')

subplot(2,2,4)
plot(T,V, 'LineWidth', 3.0, 'Color', 'r')
xlabel('time [s]')
ylabel('velocity [m/s]')
title('Velocity')