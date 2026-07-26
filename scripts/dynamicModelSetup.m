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

% general properties
aircraft.S = 41.81; % m^2
aircraft.b = 21.44; % m
aircraft.MAC = 2.45; % m

%% aeroData
aeroData = struct();
% CL
aeroData.CL0 = 1;
aeroData.CLalpha = 1;
aeroData.CLq = 1;
aeroData.CLdeltaEle = 1;

% CD
aeroData.CD0 = 1;
aeroData.k = 1;

% CS
aeroData.CYbeta = 1;
aeroData.CYp = 1;
aeroData.CYr = 1;
aeroData.CYdeltaRud = 1;

% Cl 
aeroData.Clbeta = 1;
aeroData.Clp = 1;
aeroData.Clr = 1;
aeroData.CldeltaAil = 1;

% Cm
aeroData.Cm0 = 1;
aeroData.Cmalpha = 1;
aeroData.Cmq = 1;
aeroData.CmdeltaEle = 1;

% Cn
aeroData.Cnbeta = 1;
aeroData.Cnp = 1;
aeroData.Cnr = 1;
aeroData.CndeltaRud = 1;



%% Initial condition information 
initialCondition = struct();
initialCondition.hRef = 100;