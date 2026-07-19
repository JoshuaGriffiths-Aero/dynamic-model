%% This top level MATLAB file initializes the dynamic model
clear;

%% Initial Rough Timeseries Gen for bus setup
actuatorThrottleInputs = struct();
actuatorThrottleInputs.aileron = timeseries;
actuatorThrottleInputs.elevator = timeseries;
actuatorThrottleInputs.rudder = timeseries;
actuatorThrottleInputs.throttleSetting = timeseries;