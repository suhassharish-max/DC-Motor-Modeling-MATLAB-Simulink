%% DC Motor Modeling Using MATLAB
% Internship Project - 2
% Based on the equations and representative parameters in the project report.
% Input: 12 V armature-voltage step
% Output: angular speed in rad/s

clc; clear; close all;

%% DC motor parameters (from project report)
R  = 1;       % Armature resistance (ohm)
L  = 0.5;     % Armature inductance (H)
Kt = 0.01;    % Torque constant (N.m/A)
Ke = 0.01;    % Back-EMF constant (V.s/rad)
J  = 0.01;    % Rotor inertia (kg.m^2)
B  = 0.1;     % Viscous friction coefficient (N.m.s/rad)

%% Transfer function: Omega(s)/Va(s)
num = Kt;
den = [L*J, L*B + R*J, R*B + Kt*Ke];
G = tf(num, den);

disp('DC Motor Transfer Function:');
G

%% Step response for 12 V armature input
Va = 12;
t = 0:0.01:10;
[y, t] = step(Va*G, t);

figure('Color','w','Name','DC Motor Speed Response');
plot(t, y, 'LineWidth', 2);
grid on;
title('DC Motor Speed Response for 12 V Step Input');
xlabel('Time (seconds)');
ylabel('Angular Speed (rad/s)');

% Save figure in the current working folder
exportgraphics(gcf, 'dc_motor_speed_response.png', 'Resolution', 200);

%% Display steady-state value from the DC gain
steady_state_speed = dcgain(Va*G);
fprintf('Steady-state angular speed for %.1f V = %.6f rad/s\\n', ...
        Va, steady_state_speed);
