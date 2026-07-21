%% This top level MATLAB file initializes the dynamic model
clear;

%% Initial Rough Timeseries Gen for bus setup
actuatorThrottleInputs = struct();
actuatorThrottleInputs.aileron = timeseries;
actuatorThrottleInputs.elevator = timeseries;
actuatorThrottleInputs.rudder = timeseries;
actuatorThrottleInputs.throttleSetting = timeseries;

%% Aircraft information
% I may make this a class in future, feels pointless however if just used
% for saab

% Initialize top level structure and major substructures
aircraft = struct();

% Mass properties
aircraft.mass = 10886; % kg, average of empty and MTOW
aircraft.inertia = zeros(3,3);
aircraft.inertiaRate = 0;

%% Initial condition information 
initialCondition = struct();
initialCondition.hRef = 100;