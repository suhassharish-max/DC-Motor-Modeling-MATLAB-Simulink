%% Build a simple DC motor Simulink model
% Creates: Step -> Transfer Fcn -> Scope
% Run this script in MATLAB with Simulink installed.

clc;
model = 'dc_motor_simulink_model';

% Close an existing open copy without saving
if bdIsLoaded(model)
    close_system(model, 0);
end

new_system(model);
open_system(model);

% Model parameters from the project report
num = '[0.01]';
den = '[0.005 0.051 0.1001]';

add_block('simulink/Sources/Step', [model '/Armature Voltage Step'], ...
    'Position', [50 100 80 130], ...
    'Time', '0', 'Before', '0', 'After', '12');

add_block('simulink/Continuous/Transfer Fcn', [model '/DC Motor Transfer Function'], ...
    'Position', [170 95 330 135], ...
    'Numerator', num, 'Denominator', den);

add_block('simulink/Sinks/Scope', [model '/Speed Scope'], ...
    'Position', [420 95 450 125]);

add_line(model, 'Armature Voltage Step/1', 'DC Motor Transfer Function/1');
add_line(model, 'DC Motor Transfer Function/1', 'Speed Scope/1');

set_param(model, 'StopTime', '10');
save_system(model);
fprintf('Created and saved %s.slx in the current folder.\\n', model);
